package com.fashionsearch.dto;

// EnrichRequest.java — DTO for the incoming request from Python's catalog_client.py
//
// Python POSTs this payload to POST /api/catalog/enrich
// Contains the product IDs identified by ChromaDB vector search
// and optional business filters to apply at SQL level.
//
// DTO (Data Transfer Object) is separate from the JPA Entity (Product)
// to decouple the API contract from the database model.

import lombok.Getter;
import lombok.Setter;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
public class EnrichRequest {

    // Product codes from ChromaDB results — these match product.product_code in MySQL
    // Python sends up to 20 of these (configurable via max_results)
    private List<String> productIds;

    // Optional filters — null means "no filter applied"
    private Filters filters;

    @Getter
    @Setter
    @NoArgsConstructor
    public static class Filters {
        // Minimum price threshold (e.g. 50.00) — null = no minimum
        private BigDecimal minPrice;

        // Maximum price threshold (e.g. 500.00) — null = no maximum
        private BigDecimal maxPrice;

        // Brand name filter (e.g. "Rolex") — null = all brands
        private String brand;

        // If true, only return products currently in stock
        private boolean inStockOnly = true;
    }
}
