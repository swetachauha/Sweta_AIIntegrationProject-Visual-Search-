package com.fashionsearch.entity;

// Category.java — JPA Entity for the `category` table
//
// Supports a SELF-REFERENCING TREE structure via parent_id.
// A category with parent = null is a ROOT (top-level) category.
// A category with a parent is a SUB-CATEGORY (child node in the tree).
//
// ── CURRENT TREE (seeded by 003-add-category-parent-reseed.xml) ──────────────
//
//   Men          (level=0, parent=null)  ← root
//   Women        (level=0, parent=null)  ← root
//   Kids         (level=0, parent=null)  ← root
//   Clothing     (level=0, parent=null)  ← root
//   Footwear     (level=0, parent=null)  ← root
//   Accessories  (level=0, parent=null)  ← root
//
// ── FUTURE TREE (added via new Liquibase changeset) ──────────────────────────
//
//   Clothing     (level=0)
//     └── T-Shirts  (level=1, parent=Clothing)
//     └── Jeans     (level=1, parent=Clothing)
//   Accessories  (level=0)
//     └── Watches   (level=1, parent=Accessories)
//         └── Luxury Watches  (level=2, parent=Watches)
//         └── Smartwatches    (level=2, parent=Watches)
//     └── Belts     (level=1, parent=Accessories)
//   Footwear     (level=0)
//     └── Sneakers  (level=1, parent=Footwear)
//     └── Boots     (level=1, parent=Footwear)
//
// HOW TO QUERY THE TREE:
//   - Get all roots:         categoryRepository.findByParentIsNull()
//   - Get direct children:   categoryRepository.findByParent(parentCategory)
//   - Get full subtree:      ProductRepository.findByCategorySubtree(rootId)
//                            (uses recursive MySQL CTE — see ProductRepository)

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import lombok.NoArgsConstructor;

import java.util.List;

@Entity
@Table(name = "category")
@Getter
@Setter
@NoArgsConstructor
public class Category {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // Lowercase name used internally and in API filters
    // Must match labels that Claude Vision / fashion-clip detect
    // e.g. "clothing", "footwear", "accessories", "men", "women", "kids"
    // Future sub-categories: "watches", "tshirts", "sneakers"
    @Column(nullable = false, unique = true)
    private String name;

    // Human-readable label shown in UI navigation menus and product cards
    // e.g. name="accessories" → displayName="Accessories"
    //      name="tshirts"     → displayName="T-Shirts"
    @Column(name = "display_name")
    private String displayName;

    // ── Tree structure fields ──────────────────────────────────────────────────

    // Parent category — NULL means this is a root/top-level category.
    // FetchType.LAZY: parent is loaded from DB only when accessed (avoids N+1 queries).
    // Example: watches.getParent() → Accessories
    //          accessories.getParent() → null (it's a root)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_id",
                foreignKey = @ForeignKey(name = "fk_category_parent"))
    private Category parent;

    // All direct children of this category.
    // Example: accessories.getChildren() → [Watches, Belts, Bags, Sunglasses]
    // mappedBy="parent" tells JPA this is the inverse side of the parent relationship.
    // FetchType.LAZY: children list is only loaded when getChildren() is called.
    @OneToMany(mappedBy = "parent", fetch = FetchType.LAZY)
    @OrderBy("sortOrder ASC")  // Children are sorted by sort_order in the DB
    private List<Category> children;

    // Depth in the tree — 0 = root, 1 = sub-category, 2 = sub-sub-category
    // Useful for:
    //   - UI: only show level-0 in top nav, show level-1 in sidebar filters
    //   - Queries: WHERE level = 0 (get all top-level categories fast, no JOIN needed)
    @Column(nullable = false)
    private Integer level = 0;

    // Display order within siblings (children of the same parent)
    // Lower number = shown first in UI navigation
    // e.g. Men(1), Women(2), Kids(3), Clothing(4), Footwear(5), Accessories(6)
    @Column(name = "sort_order")
    private Integer sortOrder = 0;

    // ── Convenience methods ────────────────────────────────────────────────────

    /**
     * Returns true if this category is a root (no parent).
     * Usage: if (category.isRoot()) { show in top nav }
     */
    public boolean isRoot() {
        return this.parent == null;
    }

    /**
     * Returns true if this category has sub-categories under it.
     * Usage: if (category.hasChildren()) { show expand arrow in UI }
     */
    public boolean hasChildren() {
        return this.children != null && !this.children.isEmpty();
    }

    /**
     * Returns the root ancestor of this category by walking up the tree.
     * Example: Luxury Watches → Watches → Accessories (returns Accessories)
     * Stops when parent is null.
     */
    public Category getRootAncestor() {
        Category current = this;
        // Walk up until we reach a node with no parent
        while (current.getParent() != null) {
            current = current.getParent();
        }
        return current;
    }
}
