package com.fashionsearch.service;

// CatalogService.java — Business logic for catalog enrichment
//
// This is the core service layer. It:
//   1. Receives product codes + filters from the controller
//   2. Delegates to ProductRepository for the SQL query (via JPA)
//   3. Maps JPA Product entities to EnrichResponse DTOs
//   4. Returns the response to the controller
//
// Keeping business logic here (not in the controller) makes it:
//   - Testable independently of HTTP layer
//   - Reusable if we add more endpoints later

import com.fashionsearch.dto.EnrichRequest;
import com.fashionsearch.dto.EnrichResponse;
import com.fashionsearch.dto.ImageResponse;
import com.fashionsearch.entity.Product;
import com.fashionsearch.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.Base64;
import java.util.List;

@Service
@RequiredArgsConstructor  // Lombok generates constructor for final fields (used for DI)
public class CatalogService {

    // JPA repository injected by Spring — handles all MySQL queries
    private final ProductRepository productRepository;

    @Value("${catalog.images.upload-dir:images/products}")
    private String uploadDir;

    /**
     * Enriches a list of product codes (from Python's vector search) with full MySQL product data.
     * Applies optional business filters at SQL level (price, brand, in-stock).
     *
     * Called by CatalogController on POST /api/catalog/enrich
     *
     * @param request Contains product codes from ChromaDB + optional filters
     * @return Full product metadata for matching products
     */
    @Transactional(readOnly = true)  // readOnly = true tells JPA to skip dirty checking — faster
    public EnrichResponse enrichProducts(EnrichRequest request) {

        // Extract filters — use null-safe defaults
        EnrichRequest.Filters filters = request.getFilters();
        BigDecimal minPrice   = filters != null ? filters.getMinPrice() : null;
        BigDecimal maxPrice   = filters != null ? filters.getMaxPrice() : null;
        String brandName      = filters != null ? filters.getBrand() : null;
        boolean inStockOnly   = filters == null || filters.isInStockOnly();

        // Single optimized JPA query — fetches only the matching products with all filters
        // JPA generates: SELECT p.* FROM product p JOIN category c JOIN brand b
        //                WHERE p.product_code IN (?) AND price BETWEEN ? AND ? ...
        List<Product> products = productRepository.findByCodesWithFilters(
            request.getProductIds(),
            minPrice,
            maxPrice,
            brandName,
            inStockOnly
        );

        // Map JPA entities → response DTOs (never expose raw entities over API)
        List<EnrichResponse.ProductDto> productDtos = products.stream()
            .map(this::toDto)
            .toList();

        return EnrichResponse.builder()
            .products(productDtos)
            .build();
    }

    /**
     * Reads an image from static/images/products/ and returns it as base64.
     * Called by CatalogController on GET /api/catalog/image/{filename}
     */
    public ImageResponse getImageAsBase64(String filename) throws IOException {
        ClassPathResource resource = new ClassPathResource("static/images/products/" + filename);
        byte[] bytes = resource.getInputStream().readAllBytes();
        String base64 = Base64.getEncoder().encodeToString(bytes);
        String mimeType = filename.endsWith(".png") ? "image/png" : "image/jpeg";
        return new ImageResponse(base64, mimeType);
    }

    /**
     * Reads uploaded  image and returns it as base64.
     * Called by CatalogController on POST /api/catalog/image/
     */
    public ImageResponse convertImageToBase64( MultipartFile file) throws IOException {
        /*Path dir = Paths.get(uploadDir);
        Files.createDirectories(dir);
        file.transferTo(dir.resolve(filename).toFile());*/
        byte[] bytes = file.getBytes();
        String base64 = Base64.getEncoder().encodeToString(bytes);
        String mimeType = file.getContentType();
        return new ImageResponse(base64, mimeType);
    }

    /**
     * Returns all products from the product table.
     * Called by CatalogController on GET /api/catalog/all
     */
    @Transactional(readOnly = true)
    public List<EnrichResponse.ProductDto> getAllProducts() {
        return productRepository.findAll().stream()
            .map(this::toDto)
            .toList();
    }

    /**
     * Maps a Product JPA entity to an EnrichResponse.ProductDto.
     * Only exposes fields that Python/UI needs — not internal DB fields like created_at.
     */
    private EnrichResponse.ProductDto toDto(Product product) {
        return EnrichResponse.ProductDto.builder()
            .productId(product.getProductCode())    // Python identifies products by productCode
            .name(product.getName())
            .description(product.getDescription())
            .category(product.getCategory() != null ? product.getCategory().getName() : null)
            .brand(product.getBrand() != null ? product.getBrand().getName() : null)
            .price(product.getPrice())
            .currency(product.getCurrency())
            .imageUrl(product.getImageUrl())
            .inStock(product.getInStock())
            .color(product.getColor())
            .sizeInfo(product.getSizeInfo())
            .build();
    }
}
