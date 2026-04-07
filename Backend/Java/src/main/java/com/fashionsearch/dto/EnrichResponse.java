package com.fashionsearch.dto;

// EnrichResponse.java — DTO returned to Python's catalog_client.py
//
// Java fetches Product entities from MySQL, maps them to this DTO,
// and returns the JSON response. Python then merges this with similarity scores.
//
// Only exposing the fields Python/UI actually needs — not the full JPA entity.
// This protects internal DB structure and keeps the API contract stable.

import lombok.Builder;
import lombok.Getter;
import java.math.BigDecimal;
import java.util.List;

@Getter
@Builder
public class EnrichResponse {

    // List of enriched products — same order as input productIds where possible
    private List<ProductDto> products;

    @Getter
    @Builder
    public static class ProductDto {

        // Matches product.product_code — Python uses this to join back to similarity scores
        private String productId;

        // Product display name
        private String name;

        // Short description for product card in UI
        private String description;

        // Category name (e.g. "watch") — for display/filtering in UI
        private String category;

        // Brand name (e.g. "Rolex")
        private String brand;

        // Price — used for display and sorting in UI
        private BigDecimal price;

        private String currency;

        // Product image URL — displayed in search result card
        private String imageUrl;

        // Stock status — UI can show "Out of Stock" badge
        private Boolean inStock;

        // Primary color — useful for color-based UI filters in future
        private String color;

        // JSON string of available sizes — UI parses this
        private String sizeInfo;
    }
}
