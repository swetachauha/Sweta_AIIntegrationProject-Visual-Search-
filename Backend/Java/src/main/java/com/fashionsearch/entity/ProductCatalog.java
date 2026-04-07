package com.fashionsearch.entity;

// ProductCatalog.java — JPA entity for the product_catalog mapping table
//
// Maps each product to its category and brand in a dedicated lookup table.
// This decouples product identity (product table) from its classification
// (category, brand), making cross-category and cross-brand queries simpler.

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "product_catalog")
@Getter
@Setter
@NoArgsConstructor
public class ProductCatalog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // One-to-one with product — each product has exactly one catalog mapping row
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id", nullable = false, unique = true)
    private Product product;

    // The leaf category this product belongs to (e.g. men_shirt, women_pumps)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id", nullable = false)
    private Category category;

    // The brand of this product — nullable when brand is unknown
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "brand_id")
    private Brand brand;
}