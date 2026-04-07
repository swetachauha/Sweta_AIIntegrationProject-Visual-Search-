package com.fashionsearch.repository;

// CategoryRepository.java — JPA Repository for Category entity
//
// Provides queries for navigating and searching the category tree.
//
// ── HOW THE CATEGORY TREE QUERIES WORK ──────────────────────────────────────
//
// FLAT queries (JPQL — works at any tree depth):
//   findByParentIsNull()     → all root categories (Men, Women, Kids, Clothing...)
//   findByParent(parent)     → direct children of a category (e.g. children of Accessories)
//   findByLevel(0)           → same as findByParentIsNull() but by level column (faster)
//
// RECURSIVE query (native SQL — finds ENTIRE subtree):
//   findSubtreeIds(rootId)   → uses MySQL recursive CTE to get ALL descendants
//   Used in: ProductRepository.findByCategorySubtreeIds() to search all products
//   under a category regardless of depth
//
//   Example: findSubtreeIds(accessories.id) returns [accessories, watches,
//            luxury-watches, smartwatches, belts, bags, sunglasses]

import com.fashionsearch.entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CategoryRepository extends JpaRepository<Category, Long> {

    // ── Basic tree navigation ─────────────────────────────────────────────────

    // Get all root categories (top-level navigation: Men, Women, Kids, Clothing...)
    // Used by UI to populate the main navigation menu
    List<Category> findByParentIsNullOrderBySortOrderAsc();

    // Get direct children of a category (e.g. sub-categories of Accessories)
    // Used by UI to expand a category node in the navigation tree
    List<Category> findByParentOrderBySortOrderAsc(Category parent);

    // Get all categories at a specific depth level
    // level=0 → roots, level=1 → sub-categories, level=2 → sub-sub-categories
    List<Category> findByLevelOrderBySortOrderAsc(int level);

    // Find a category by its lowercase name (used when Python sends "accessories" or "footwear")
    Optional<Category> findByName(String name);

    // ── Recursive tree query (MySQL CTE) ──────────────────────────────────────
    //
    // WHY @NativeQuery instead of JPQL?
    //   JPQL (regular JPA) cannot express recursive queries.
    //   MySQL 8+ supports recursive CTEs (WITH RECURSIVE) which can walk
    //   a tree of arbitrary depth in a single SQL query.
    //   This is much better than loading the whole tree into Java memory and filtering.
    //
    // WHAT IT DOES:
    //   Starting from :rootCategoryId, it finds ALL descendants at any depth.
    //   Returns just the IDs (used to then fetch products in those categories).
    //
    // EXAMPLE:
    //   Input:  rootCategoryId = accessories.id
    //   Output: [accessories.id, watches.id, luxury-watches.id, smartwatches.id,
    //            belts.id, bags.id, sunglasses.id]
    //
    // HOW TO USE IN FUTURE (when sub-categories are added):
    //   List<Long> subtreeIds = categoryRepository.findSubtreeIds(accessoriesId);
    //   List<Product> products = productRepository.findByCategoryIdIn(subtreeIds);
    //   → Returns ALL products under Accessories (watches, belts, bags etc.)

    @Query(value = """
        WITH RECURSIVE category_tree AS (
            -- Anchor: start with the root category itself
            SELECT id
            FROM   category
            WHERE  id = :rootCategoryId

            UNION ALL

            -- Recursive: keep adding children of already-found nodes
            SELECT c.id
            FROM   category c
            INNER JOIN category_tree ct ON c.parent_id = ct.id
        )
        SELECT id FROM category_tree
        """, nativeQuery = true)
    List<Long> findSubtreeIds(@Param("rootCategoryId") Long rootCategoryId);

    // ── Path / breadcrumb query ───────────────────────────────────────────────
    //
    // Returns the full ancestor chain from a leaf category up to the root.
    // Used to build breadcrumb navigation in UI:
    //   e.g. product in "Luxury Watches" → shows "Accessories > Watches > Luxury Watches"
    //
    // HOW TO USE IN FUTURE:
    //   List<Long> ancestorIds = categoryRepository.findAncestorIds(luxuryWatchesId);
    //   → Returns [luxuryWatches.id, watches.id, accessories.id]  (leaf → root order)

    @Query(value = """
        WITH RECURSIVE ancestor_path AS (
            -- Anchor: start with the leaf category
            SELECT id, parent_id, 0 AS depth
            FROM   category
            WHERE  id = :leafCategoryId

            UNION ALL

            -- Recursive: walk up to the parent
            SELECT c.id, c.parent_id, ap.depth + 1
            FROM   category c
            INNER JOIN ancestor_path ap ON c.id = ap.parent_id
        )
        SELECT id FROM ancestor_path ORDER BY depth DESC
        """, nativeQuery = true)
    List<Long> findAncestorIds(@Param("leafCategoryId") Long leafCategoryId);
}
