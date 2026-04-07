package com.fashionsearch;

// FashionSearchApplication.java — Spring Boot entry point for the Java Catalog Service
//
// What this service does:
//   - Exposes REST endpoint: POST /api/catalog/enrich
//   - Receives product IDs + filters from the Python service
//   - Queries MySQL via JPA (ProductRepository) to fetch full product metadata
//   - Applies business filters (price range, brand, in-stock) at SQL level
//   - Returns enriched product data back to Python's catalog_client.py
//
// On startup, Spring Boot also runs Liquibase migrations automatically
// to ensure the MySQL schema is up-to-date before accepting traffic.

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class FashionSearchApplication {

    public static void main(String[] args) {
        // Boots the Spring context, runs Liquibase, starts embedded Tomcat on port 8080
        SpringApplication.run(FashionSearchApplication.class, args);
    }
}
