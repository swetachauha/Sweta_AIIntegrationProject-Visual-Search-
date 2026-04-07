import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';
import { ProductService } from '../../services/product.service';

@Component({
  selector: 'app-product-detail',
  imports: [CommonModule],
  templateUrl: './product-detail.html',
  styleUrl: './product-detail.css'
})
export class ProductDetailComponent {
  product = {
    name: 'Tailored Jeans',
    subtitle: 'Slim-fit stretch denim with premium finish',
    category: "Men's Fashion / Bottoms",
    price: '19.99',
    originalPrice: '$99',
    discount: '43% OFF',
    rating: 4,
    reviewCount: 128,
    image: 'eg/images/prod1.jpg',
    isNew: true,
    inStock: true,
    brand: "Zara"
  };

  sizes = ['XS', 'S', 'M', 'L', 'XL'];
  selectedSize = 'M';

  colors = [
    { hex: '#1a1a2e', name: 'Navy' },
    { hex: '#3d2b1f', name: 'Brown' },
    { hex: '#4a4a4a', name: 'Charcoal' },
    { hex: '#c8b89a', name: 'Beige' },
  ];
  selectedColor = 'Navy';

  isWishlisted = false;
  SelectedProduct : any = {};

  constructor(private router: Router, private productService: ProductService) {}

  ngOnInit(): void {
    this.SelectedProduct = this.productService.getSelectedProduct() ? this.productService.getSelectedProduct() : {};
    if (this.SelectedProduct && this.SelectedProduct.image_url) {
      this.product.image = this.SelectedProduct.image_url;
    }
    if (this.SelectedProduct && this.SelectedProduct.name) {
      this.product.name = this.SelectedProduct.name;
    }
    if (this.SelectedProduct && this.SelectedProduct.price) {
      this.product.price = this.SelectedProduct.price;
    }
    if(this.SelectedProduct && this.SelectedProduct.brand) {
      this.product.brand = this.SelectedProduct.brand;
    }
  }

  goBack() {
    this.router.navigate(['/list']);
  }

  selectSize(size: string) {
    this.selectedSize = size;
  }

  selectColor(name: string) {
    this.selectedColor = name;
  }

  toggleWishlist() {
    this.isWishlisted = !this.isWishlisted;
  }

  getStars(rating: number): string[] {
    return Array.from({ length: 5 }, (_, i) => i < rating ? '★' : '☆');
  }
}
