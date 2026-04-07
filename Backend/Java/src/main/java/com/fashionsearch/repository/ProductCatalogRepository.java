package com.fashionsearch.repository;

import com.fashionsearch.entity.ProductCatalog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProductCatalogRepository extends JpaRepository<ProductCatalog, Long> {

    // Look up the mapping row for a single product
    Optional<ProductCatalog> findByProductId(Long productId);

    // Look up the mapping row by product code (used after vector search returns product codes)
    @Query("SELECT pc FROM ProductCatalog pc JOIN pc.product p WHERE p.productCode = :productCode")
    Optional<ProductCatalog> findByProductCode(@Param("productCode") String productCode);

    // Find all products in a given category (by category name)
    @Query("SELECT pc FROM ProductCatalog pc JOIN pc.category c WHERE c.name = :categoryName")
    List<ProductCatalog> findByCategoryName(@Param("categoryName") String categoryName);

    // Find all products for a given brand (by brand name)
    @Query("SELECT pc FROM ProductCatalog pc JOIN pc.brand b WHERE b.name = :brandName")
    List<ProductCatalog> findByBrandName(@Param("brandName") String brandName);

    // Find all products in a category AND brand
    @Query("""
        SELECT pc FROM ProductCatalog pc
        JOIN pc.category c
        JOIN pc.brand b
        WHERE c.name = :categoryName
          AND b.name = :brandName
        """)
    List<ProductCatalog> findByCategoryNameAndBrandName(
        @Param("categoryName") String categoryName,
        @Param("brandName")    String brandName
    );
}