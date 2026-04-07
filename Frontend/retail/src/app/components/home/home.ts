import { Component, ChangeDetectorRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, RouterLink } from '@angular/router';
import { HttpClient} from '@angular/common/http';
import { ProductService } from '../../services/product.service';

@Component({
  selector: 'app-home',
  imports: [CommonModule, RouterLink],
  templateUrl: './home.html',
  styleUrl: './home.css'
})
export class HomeComponent {
  selectedFile: File | null = null;
  previewUrl: string = "";
  base64String: string = "";
  detectedProducts : any = {};
  isLoading: boolean = false;

  constructor(private router: Router, private cdr: ChangeDetectorRef, private http: HttpClient, private productService: ProductService) {}

  ngOnInit(): void {
    this.selectedFile = this.productService.getSelectedFile() ? this.productService.getSelectedFile() : null;
    this.previewUrl = this.productService.getPreviewUrl() ? this.productService.getPreviewUrl() : "";
    this.base64String = this.productService.getBase64String() ? this.productService.getBase64String() : "";
    this.detectedProducts = this.productService.getDetectedProducts() ? this.productService.getDetectedProducts() : {};
  }

  onFileSelected(event: any): void {
    const file: File = event.target.files[0];
    if (file) {
      this.selectedFile = file;
      this.productService.setSelectedFile(this.selectedFile);
      const reader = new FileReader();
      reader.onload = (e: any) => {
        this.previewUrl = e.target.result;
        this.productService.setPreviewUrl(this.previewUrl);
        this.cdr.markForCheck();
        this.cdr.detectChanges();
      }
      reader.onerror = () => {
        alert('Error reading file');
      };
      reader.readAsDataURL(file);
    }
  }


  onUpload(): void {
    
    if (!this.selectedFile) {
      alert('Please select a file first!');
      return;
    }

    // Convert file to base64
    const reader = new FileReader();
    
    reader.onload = () => {
      // Extract base64 string (remove the data:image/...;base64, prefix)
      this.base64String = (reader.result as string).split(',')[1];
      this.productService.setBase64String(this.base64String);

      // Create JSON payload with base64
      const payload = {
        image_base64 : this.base64String,
        mime_type : "image/jpeg"
      };

      const apiUrl = 'http://localhost:8000/detect/';

      this.isLoading = true;
      this.cdr.markForCheck();
      this.cdr.detectChanges();

      this.http.post(apiUrl, payload).subscribe({
      // this.http.get("assets/detect_api.json").subscribe({
        next: (response: any) => {
          this.isLoading = false;
          if (response) {
            this.detectedProducts = response;
            this.productService.setDetectedProducts(this.detectedProducts);
          }
          this.cdr.markForCheck();
          this.cdr.detectChanges();
        },
        error: (error: any) => {
          this.isLoading = false;
          this.cdr.markForCheck();
          this.cdr.detectChanges();
          const errorMsg = error.error?.message || error.message || 'Unknown error';
          alert('❌ Upload failed: ' + errorMsg);
        }
      });
    };

    reader.onerror = () => {
      alert('Error reading file');
    };

    // Read file as data URL to convert to base64
    reader.readAsDataURL(this.selectedFile);
  }

goToProductsList(item: string) {
  this.productService.setSelectedItem(item);
  this.productService.setSearchedProducts({});
  this.router.navigate(['/list']);
}

}
