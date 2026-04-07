package com.fashionsearch.repository;

// ProductRepository.java — JPA Repository for the Product entity
//
// Spring Data JPA auto-generates SQL queries from method names and @Query annotations.
// No boilerplate SQL needed — JPA translates method signatures to optimized SQL.
//
// ── CATEGORY TREE SUPPORT ────────────────────────────────────────────────────
// Products point to a LEAF category (most specific).
// Example: A watch product points to category "watches" (not its parent "accessories").
//
// Two query approaches are provided:
//   1. findByCategoryNameAndInStock() → EXACT match (current: Men/Women/Kids/Clothing...)
//   2. findByCategorySubtreeIds()     → matches category + ALL descendants (use after
//                                       sub-categories are added via Liquibase changeset 004+)
//
// HOW TO SWITCH TO TREE QUERIES (future):
//   Long accessoriesId = categoryRepository.findByName("accessories").get().getId();
//   List<Long> subtreeIds = categoryRepository.findSubtreeIds(accessoriesId);
//   List<Product> products = productRepository.findByCategorySubtreeIds(subtreeIds, ...);

import com.fashionsearch.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {

    // Find products by their public product code
    // Used to look up products after Python sends product_codes from ChromaDB results
    List<Product> findByProductCodeIn(List<String> productCodes);

    // Find all in-stock products in a given category by category name
    // Called when Python sends selected_item = "watch" — returns all watch catalog entries
    List<Product> findByCategoryNameAndInStock(String categoryName, boolean inStock);

    // Main enrichment query — used in CatalogService.enrichProducts()
    // Accepts product codes from Python + optional business filters
    // All filtering done in one SQL query for efficiency
    @Query("""
        SELECT p FROM Product p
        JOIN FETCH p.category c
        LEFT JOIN FETCH p.brand b
        WHERE p.productCode IN :productCodes
          AND (:minPrice IS NULL OR p.price >= :minPrice)
          AND (:maxPrice IS NULL OR p.price <= :maxPrice)
          AND (:brandName IS NULL OR b.name = :brandName)
          AND (:inStockOnly = false OR p.inStock = true)
        """)
    List<Product> findByCodesWithFilters(
        @Param("productCodes") List<String> productCodes,
        @Param("minPrice")     BigDecimal minPrice,
        @Param("maxPrice")     BigDecimal maxPrice,
        @Param("brandName")    String brandName,
        @Param("inStockOnly")  boolean inStockOnly
    );

    // ── Category tree queries (activate after sub-categories added via changeset 004+) ──

    // Find products by a LIST of category IDs — use with CategoryRepository.findSubtreeIds()
    // e.g. accessories subtreeIds → finds products in watches, belts, bags, sunglasses etc.
    @Query("""
        SELECT p FROM Product p
        JOIN FETCH p.category c
        LEFT JOIN FETCH p.brand b
        WHERE c.id IN :categoryIds
          AND (:minPrice IS NULL OR p.price >= :minPrice)
          AND (:maxPrice IS NULL OR p.price <= :maxPrice)
          AND (:brandName IS NULL OR b.name = :brandName)
          AND (:inStockOnly = false OR p.inStock = true)
        ORDER BY p.price ASC
        """)
    List<Product> findByCategorySubtreeIds(
        @Param("categoryIds")  List<Long> categoryIds,
        @Param("minPrice")     BigDecimal minPrice,
        @Param("maxPrice")     BigDecimal maxPrice,
        @Param("brandName")    String brandName,
        @Param("inStockOnly")  boolean inStockOnly
    );

    // Find all products directly under one category (exact, no tree walk)
    // Useful for browsing: "show Clothing products" without drilling into sub-types
    List<Product> findByCategoryIdAndInStock(Long categoryId, boolean inStock);

    // Count products per category — used for badge numbers in UI sidebar
    // e.g. "Accessories (42)" in the left nav filter
    @Query("SELECT p.category.id, COUNT(p) FROM Product p WHERE p.inStock = true GROUP BY p.category.id")
    List<Object[]> countProductsPerCategory();
}
