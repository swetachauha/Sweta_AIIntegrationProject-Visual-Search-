package com.fashionsearch.controller;

// CatalogController.java — REST controller exposing the catalog enrichment endpoint
//
// This is the HTTP entry point for the Java service.
// Python's catalog_client.py calls POST /api/catalog/enrich with product IDs + filters.
// The controller delegates to CatalogService for business logic.
//
// Controller is kept thin: only handles HTTP concerns (parsing request, returning response).
// All logic lives in CatalogService.

import com.fashionsearch.dto.EnrichRequest;
import com.fashionsearch.dto.EnrichResponse;
import com.fashionsearch.dto.ImageResponse;
import java.io.IOException;
import java.util.List;
import com.fashionsearch.service.CatalogService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/catalog")    // Base path for all catalog endpoints
@RequiredArgsConstructor
public class CatalogController {

    private final CatalogService catalogService;

    /**
     * POST /api/catalog/enrich
     *
     * Called by Python's catalog_client.py after vector search returns product IDs.
     * Accepts a list of product codes + optional filters.
     * Returns full product metadata fetched from MySQL via JPA.
     *
     * Request body (from Python):
     * {
     *   "productIds": ["P001", "P002", "P045"],
     *   "filters": {
     *     "minPrice": 100.00,
     *     "maxPrice": 500.00,
     *     "brand": "Rolex",
     *     "inStockOnly": true
     *   }
     * }
     *
     * Response (to Python):
     * {
     *   "products": [
     *     { "productId": "P001", "name": "Rolex Submariner", "price": 450.00, ... }
     *   ]
     * }
     */
    @PostMapping("/enrich")
    public ResponseEntity<EnrichResponse> enrichProducts(@RequestBody EnrichRequest request) {
        // Delegate to service — controller has no business logic
        EnrichResponse response = catalogService.enrichProducts(request);
        return ResponseEntity.ok(response);
    }

    /**
     * GET /api/catalog/image/{filename}
     * Returns the image as base64 encoded string with mime type
     * Example: GET /api/catalog/image/adidas-tiro23-pants.jpg
     */
    @GetMapping("/image/{filename}")
    public ResponseEntity<ImageResponse> getImage(@PathVariable String filename) throws IOException {
        return ResponseEntity.ok(catalogService.getImageAsBase64(filename));
    }

    /**
     * POST /api/catalog/image/{filename}
     * Accepts a multipart image file and Returns the image as base64 encoded string with mime type
     * Example: POST /api/catalog/image/new-product.jpg  (with file in form field "file")
     */
    @PostMapping("/image")
    public ResponseEntity<ImageResponse> uploadImage(
            @RequestParam("file") MultipartFile file) throws IOException {
        return ResponseEntity.ok(catalogService.convertImageToBase64(file));
    }

    /**
     * GET /api/catalog/all
     * Returns all products from the product table
     */
    @GetMapping("/all")
    public ResponseEntity<List<EnrichResponse.ProductDto>> getAllProducts() {
        return ResponseEntity.ok(catalogService.getAllProducts());
    }

    /**
     * GET /api/catalog/health
     * Simple health check — used by Python service to verify Java service is up
     */
    @GetMapping("/health")
    public ResponseEntity<String> health() {
        return ResponseEntity.ok("Catalog service is running");
    }
}
