import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../data/models/product_model.dart';

part 'product_state.dart';

class ProductsCubit extends Cubit<ProductState> {
  ProductsCubit() : super(ProductInitial());

  List<ProductModel> allProducts = [
    ProductModel(
      id: "1",
      titleEn: "Dell XPS 15 Laptop",
      titleAr: "لابتوب ديل XPS 15",
      brand: "Dell",
      manufacturer: "Dell Technologies",
      modelNumber: "XPS-9520",
      skuNumber: "DELL-XPS-001",
      barcode: "1234567890123",
      category: "Laptops",
      condition: "New",
      costPrice: 1000,
      sellingPrice: 1299,
      discount: 10,
      stockQuantity: 5,
      lowStockWarning: 2,
      descriptionEn: "Detailed product description...",
      descriptionAr: "وصف تفصيلي للمنتج...",
      image: "https://images.unsplash.com/photo-1593642632823-8f785ba67e45",
      processor: "Intel Core i7 12th Gen",
      ram: "16GB DDR5",
      storage: "512GB SSD",
      screenSize: "15.6\" FHD IPS",
      graphicsCard: "NVIDIA RTX 3050",
      battery: "86Wh",
      operatingSystem: "Windows 11 Pro",
      weight: 2.5,
      length: 35,
      width: 25,
      height: 2,
      boxType: "Medium",
    ),
  ];

  void getProducts() {
    emit(ProductsLoading());
    Future.delayed(const Duration(milliseconds: 500), () {
      emit(ProductsSuccess(allProducts));
    });
  }

  void addProduct(ProductModel product) {
    allProducts.add(product);
    emit(ProductsSuccess(List.from(allProducts)));
  }

  void updateProduct(ProductModel product) {
    final index = allProducts.indexWhere((e) => e.id == product.id);
    if (index != -1) {
      allProducts[index] = product;
    }
    emit(ProductsSuccess(List.from(allProducts)));
  }

  void deleteProduct(String id) {
    allProducts.removeWhere((e) => e.id == id);
    emit(ProductsSuccess(List.from(allProducts)));
  }

  void toggleVisibility(String id) {
    final index = allProducts.indexWhere((e) => e.id == id);
    if (index != -1) {
      allProducts[index].isHidden = !allProducts[index].isHidden;
    }
    emit(ProductsSuccess(List.from(allProducts)));
  }

  List<ProductModel> get activeProducts =>
      allProducts.where((e) => !e.isHidden && e.stockQuantity > 0).toList();

  List<ProductModel> get hiddenProducts =>
      allProducts.where((e) => e.isHidden).toList();

  List<ProductModel> get outOfStockProducts =>
      allProducts.where((e) => e.stockQuantity == 0).toList();
}
