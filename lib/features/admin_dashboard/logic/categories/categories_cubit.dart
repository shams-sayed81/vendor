
import 'package:bloc/bloc.dart';
import 'package:ebook/features/admin_dashboard/data/models/category_model.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesInitial());

  List<CategoryModel> _allCategories = [];

  void fetchCategories() async {
    emit(CategoriesLoading());
    try {
      // Simulation: Fetching from backend
      await Future.delayed(const Duration(seconds: 1));
      
      _allCategories = [
        CategoryModel(
          id: '1',
          nameEn: 'Computers',
          nameAr: 'أجهزة الكمبيوتر',
          descriptionEn: 'Desktop and laptop computers',
          descriptionAr: 'أجهزة الكمبيوتر المكتبية والمحمولة',
          icon: 'Laptop',
          isVisible: false,
          isShared: false,
          ownerId: 'admin1',
        ),
        CategoryModel(
          id: '2',
          nameEn: 'Laptops',
          nameAr: 'لابتوب',
          descriptionEn: 'New and used laptops',
          descriptionAr: 'لابتوبات جديدة ومستعملة',
          icon: 'Laptop',
          isVisible: true,
          isShared: false,
          ownerId: 'admin1',
        ),
        CategoryModel(
          id: '3',
          nameEn: 'Desktops',
          nameAr: 'كمبيوتر مكتبي',
          descriptionEn: 'Desktop computers',
          descriptionAr: 'أجهزة كمبيوتر مكتبية',
          icon: 'Monitor',
          isVisible: true,
          isShared: false,
          ownerId: 'admin1',
        ),
        CategoryModel(
          id: '4',
          nameEn: 'Accessories',
          nameAr: 'إكسسوارات',
          descriptionEn: 'Computer and phone accessories',
          descriptionAr: 'إكسسوارات الكمبيوتر والهاتف',
          icon: 'Headphones',
          isVisible: true,
          isShared: true,
          ownerId: 'admin2',
        ),
        CategoryModel(
          id: '5',
          nameEn: 'Keyboards & Mice',
          nameAr: 'لوحات المفاتيح والماوس',
          descriptionEn: 'Input devices',
          descriptionAr: 'أجهزة الإدخال',
          icon: 'Keyboard',
          isVisible: true,
          isShared: true,
          ownerId: 'admin2',
        ),
         CategoryModel(
          id: '6',
          nameEn: 'Tools',
          nameAr: 'أدوات',
          descriptionEn: 'Hardware tools',
          descriptionAr: 'أدوات الأجهزة',
          icon: 'Wrench',
          isVisible: true,
          isShared: true,
          ownerId: 'admin2',
        ),
         CategoryModel(
          id: '7',
          nameEn: 'Power Tools',
          nameAr: 'أدوات كهربائية',
          descriptionEn: 'Electric power tools',
          descriptionAr: 'أدوات الطاقة الكهربائية',
          icon: 'Drill',
          isVisible: true,
          isShared: true,
          ownerId: 'admin2',
        ),
      ];
      
      emit(CategoriesLoaded(List.from(_allCategories)));
    } catch (e) {
      emit(CategoriesError('Failed to fetch categories: ${e.toString()}'));
    }
  }

  void addCategory(CategoryModel category) async {
    // Current state must be CategoriesLoaded
    if (state is CategoriesLoaded) {
      final currentCategories = (state as CategoriesLoaded).categories;
      emit(CategoryActionLoading());
      
      try {
        await Future.delayed(const Duration(milliseconds: 500));
        _allCategories.add(category);
        emit(CategoriesLoaded(List.from(_allCategories)));
      } catch (e) {
        emit(CategoriesError('Failed to add category'));
        emit(CategoriesLoaded(currentCategories));
      }
    }
  }

  void toggleVisibility(String id) async {
    if (state is CategoriesLoaded) {
      final currentCategories = (state as CategoriesLoaded).categories;
      
      final index = _allCategories.indexWhere((cat) => cat.id == id);
      if (index != -1) {
        // Shared categories shouldn't be toggled in this view usually, 
        // but requirement says "Toggle visibility (local + backend simulation)"
        // My Categories section has Show/Hide button.
        
        final updatedCategory = _allCategories[index].copyWith(
          isVisible: !_allCategories[index].isVisible,
        );
        
        _allCategories[index] = updatedCategory;
        emit(CategoriesLoaded(List.from(_allCategories)));
      }
    }
  }
}
