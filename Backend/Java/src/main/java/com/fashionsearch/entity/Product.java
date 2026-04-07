package com.fashionsearch.entity;

// Product.java — JPA Entity mapping to the `product` MySQL table
//
// @Entity tells JPA/Hibernate this class maps to a database table.
// Each field maps to a column. JPA handles SQL generation automatically.
// This is the central object that catalog search results are built from.

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import lombok.NoArgsConstructor;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "product")    // Maps to the `product` table created by Liquibase changeset 001
@Getter
@Setter
@NoArgsConstructor
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // Public-facing product code — matches the ID Python stores in ChromaDB
    // Python sends this in the enrich request; Java uses it to look up the full record
    @Column(name = "product_code", nullable = false, unique = true)
    private String productCode;

    @Column(nullable = false)
    private String name;

    @Column(columnDefinition = "TEXT")
    private String description;

    // Many products belong to one category (e.g. many watches in category "watch")
    // FetchType.LAZY — category is only loaded from DB when accessed (performance)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id", nullable = false)
    private Category category;

    // Many products can belong to one brand
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "brand_id")
    private Brand brand;

    // Price stored as BigDecimal for exact decimal arithmetic (no floating point errors)
    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal price;

    @Column(length = 10)
    private String currency = "USD";

    // URL to the product image — returned to UI for display in search results
    @Column(name = "image_url", length = 500)
    private String imageUrl;

    // Whether product is currently available — Python can filter out-of-stock items
    @Column(name = "in_stock", nullable = false)
    private Boolean inStock = true;

    @Column(name = "stock_quantity")
    private Integer stockQuantity;

    private String color;

    // Available sizes stored as JSON string — parsed by the UI
    @Column(name = "size_info")
    private String sizeInfo;

    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
}
