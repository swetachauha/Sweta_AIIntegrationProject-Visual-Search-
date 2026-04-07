package com.fashionsearch.entity;

// Brand.java — JPA Entity for the `brand` table
//
// Used for brand-based filtering in catalog search.
// Python's SearchRequest accepts an optional "brand" filter
// which is forwarded to Java, where it's applied at SQL level via JPA.

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "brand")
@Getter
@Setter
@NoArgsConstructor
public class Brand {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // Brand name used in JPA filter queries (e.g. "Rolex", "Nike")
    @Column(nullable = false, unique = true)
    private String name;

    @Column(name = "country_of_origin")
    private String countryOfOrigin;
}
