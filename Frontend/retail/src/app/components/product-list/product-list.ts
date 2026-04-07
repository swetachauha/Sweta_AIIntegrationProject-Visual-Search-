import { Component, ChangeDetectorRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, RouterLink } from '@angular/router';
import { ProductService } from '../../services/product.service';
import { HttpClient} from '@angular/common/http';

@Component({
  selector: 'app-product-list',
  imports: [CommonModule, RouterLink],
  templateUrl: './product-list.html',
  styleUrl: './product-list.css'
})
export class ProductListComponent {
  SearchedProducts : any = {};
  isLoading: boolean = false;
  constructor(private router: Router, private productService: ProductService, private http: HttpClient, private cdr: ChangeDetectorRef) {}

  ngOnInit(): void {
    this.SearchedProducts = this.productService.getSearchedProducts() ? this.productService.getSearchedProducts() : {};
    if (!(this.SearchedProducts && this.SearchedProducts.searched_item && this.SearchedProducts.matches && this.SearchedProducts.matches.length > 0)) {
      this.searchProducts();
    }
  }

  searchProducts(): void {
    const payload = {
      image_base64: this.productService.getBase64String() ? this.productService.getBase64String() : "",
      selected_item: this.productService.getSelectedItem() ? this.productService.getSelectedItem() : "",
      max_results: 20
    };

      const apiUrl = 'http://localhost:8000/search/';

      this.isLoading = true;
      this.cdr.markForCheck();
      this.cdr.detectChanges();

      this.http.post(apiUrl, payload).subscribe({
      // this.http.get("assets/search_api.json").subscribe({
        next: (response: any) => {
          this.isLoading = false;
          if (response) {
            this.SearchedProducts = response;
            if(this.SearchedProducts && this.SearchedProducts.matches && this.SearchedProducts.matches.length > 0) {

              this.SearchedProducts.matches.forEach((product: any) => {
                if (product.image_url) {
                  product.image_url = "http://localhost:8080" + product.image_url;
                }
              });

              this.SearchedProducts.matches.sort((a: { similarity_score: number; }, b: { similarity_score: number; }) => b.similarity_score - a.similarity_score);
            }
            this.productService.setSearchedProducts(this.SearchedProducts);
          }
          this.cdr.markForCheck();
          this.cdr.detectChanges();
        },
        error: (error: any) => {
          this.isLoading = false;
          this.cdr.markForCheck();
          this.cdr.detectChanges();
          const errorMsg = error.error?.message || error.message || 'Unknown error';
          alert('❌ No Products found: ' + errorMsg);
        }
      });
  }

  goToDetail(data: any) {
    this.productService.setSelectedProduct(data);
    this.router.navigate(['/product']);
  }

  goBack() {
    this.router.navigate(['/']);
  }
}
