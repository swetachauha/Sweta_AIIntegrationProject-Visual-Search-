import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class ProductService {
  selectedFile: File | null = null;
  previewUrl: string = "";
  base64String: string = "";
  detectedProducts : any = {};
  selectedItem : string = "";
  searchedProducts : any = {};
  selectedProduct : any = {};

  setSelectedFile(data: any) {
    this.selectedFile = data;
  }

  getSelectedFile() {
    return this.selectedFile;
  }

  setPreviewUrl(data: any) {
    this.previewUrl = data;
  }

  getPreviewUrl() {
    return this.previewUrl;
  }

  setBase64String(data: any) {
    this.base64String = data;
  }

  getBase64String() {
    return this.base64String;
  }


  setDetectedProducts(data: any) {
    this.detectedProducts = data;
  }

  getDetectedProducts() {
    return this.detectedProducts;
  }

  setSelectedItem(data: any) {
    this.selectedItem = data;
  }

  getSelectedItem() {
    return this.selectedItem;
  }

  setSearchedProducts(data: any) {
    this.searchedProducts = data;
  }

  getSearchedProducts() {
    return this.searchedProducts;
  }

  setSelectedProduct(data: any) {
    this.selectedProduct = data;
  }

  getSelectedProduct() {
    return this.selectedProduct;
  }

}
