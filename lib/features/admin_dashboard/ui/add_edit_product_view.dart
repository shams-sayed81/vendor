import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/helpers/spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_feild.dart';
import '../../../generated/l10n.dart';
import '../data/models/product_model.dart';
import '../logic/product_cubit.dart';
import 'admin_layout.dart';

class AddEditProductView extends StatefulWidget {
  final ProductModel? product;

  const AddEditProductView({super.key, this.product});

  static const String routeName = '/admin_add_edit_product';

  @override
  State<AddEditProductView> createState() => _AddEditProductViewState();
}

class _AddEditProductViewState extends State<AddEditProductView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _formKey = GlobalKey<FormState>();

  // Controllers for Basic Info
  final _nameEnController = TextEditingController();
  final _nameArController = TextEditingController();
  final _brandController = TextEditingController();
  final _manufacturerController = TextEditingController();
  final _modelNumberController = TextEditingController();
  final _skuNumberController = TextEditingController();
  final _barcodeController = TextEditingController();
  final _costPriceController = TextEditingController();
  final _sellingPriceController = TextEditingController();
  final _discountController = TextEditingController();
  final _stockQuantityController = TextEditingController();
  final _lowStockWarningController = TextEditingController();
  final _descriptionEnController = TextEditingController();
  final _descriptionArController = TextEditingController();

  // Dynamic controllers for Features
  final List<TextEditingController> _featureControllers = [];
  final _processorController = TextEditingController();
  final _ramController = TextEditingController();
  final _storageController = TextEditingController();
  final _screenSizeController = TextEditingController();
  final _graphicsCardController = TextEditingController();
  final _batteryController = TextEditingController();
  final _osController = TextEditingController();

  // Controllers for Shipping
  final _weightController = TextEditingController();
  final _lengthController = TextEditingController();
  final _widthController = TextEditingController();
  final _heightController = TextEditingController();

  // State variables
  String? _selectedCategory;
  String? _selectedCondition = 'New';
  String? _selectedBoxType = 'Medium';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    if (widget.product != null) {
      _prefillData();
    }
  }

  void _prefillData() {
    final p = widget.product!;
    _nameEnController.text = p.titleEn;
    _nameArController.text = p.titleAr;
    _brandController.text = p.brand;
    _manufacturerController.text = p.manufacturer;
    _modelNumberController.text = p.modelNumber;
    _skuNumberController.text = p.skuNumber;
    _barcodeController.text = p.barcode;
    _costPriceController.text = p.costPrice.toString();
    _sellingPriceController.text = p.sellingPrice.toString();
    _discountController.text = p.discount.toString();
    _stockQuantityController.text = p.stockQuantity.toString();
    _lowStockWarningController.text = p.lowStockWarning.toString();
    _descriptionEnController.text = p.descriptionEn;
    _descriptionArController.text = p.descriptionAr;

    _processorController.text = p.processor ?? '';
    _ramController.text = p.ram ?? '';
    _storageController.text = p.storage ?? '';
    _screenSizeController.text = p.screenSize ?? '';
    _graphicsCardController.text = p.graphicsCard ?? '';
    _batteryController.text = p.battery ?? '';
    _osController.text = p.operatingSystem ?? '';

    _weightController.text = p.weight?.toString() ?? '';
    _lengthController.text = p.length?.toString() ?? '';
    _widthController.text = p.width?.toString() ?? '';
    _heightController.text = p.height?.toString() ?? '';

    _selectedCategory = p.category;
    _selectedCondition = p.condition;
    _selectedBoxType = p.boxType;

    // Fill features
    _featureControllers.clear();
    for (var feature in p.features) {
      _featureControllers.add(TextEditingController(text: feature));
    }
  }

  void _addNewFeature() {
    setState(() {
      _featureControllers.add(TextEditingController());
    });
  }

  void _removeFeature(int index) {
    setState(() {
      _featureControllers[index].dispose();
      _featureControllers.removeAt(index);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameEnController.dispose();
    _nameArController.dispose();
    _brandController.dispose();
    _manufacturerController.dispose();
    _modelNumberController.dispose();
    _skuNumberController.dispose();
    _barcodeController.dispose();
    _costPriceController.dispose();
    _sellingPriceController.dispose();
    _discountController.dispose();
    _stockQuantityController.dispose();
    _lowStockWarningController.dispose();
    _descriptionEnController.dispose();
    _descriptionArController.dispose();
    _processorController.dispose();
    _ramController.dispose();
    _storageController.dispose();
    _screenSizeController.dispose();
    _graphicsCardController.dispose();
    _batteryController.dispose();
    _osController.dispose();
    _weightController.dispose();
    _lengthController.dispose();
    _widthController.dispose();
    for (var controller in _featureControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      final product = ProductModel(
        id: widget.product?.id ?? DateTime.now().toString(),
        titleEn: _nameEnController.text,
        titleAr: _nameArController.text,
        brand: _brandController.text,
        manufacturer: _manufacturerController.text,
        modelNumber: _modelNumberController.text,
        skuNumber: _skuNumberController.text,
        barcode: _barcodeController.text,
        category: _selectedCategory ?? 'Laptops',
        condition: _selectedCondition ?? 'New',
        costPrice: double.tryParse(_costPriceController.text) ?? 0,
        sellingPrice: double.tryParse(_sellingPriceController.text) ?? 0,
        discount: double.tryParse(_discountController.text) ?? 0,
        stockQuantity: int.tryParse(_stockQuantityController.text) ?? 0,
        lowStockWarning: int.tryParse(_lowStockWarningController.text) ?? 0,
        descriptionEn: _descriptionEnController.text,
        descriptionAr: _descriptionArController.text,
        processor: _processorController.text,
        ram: _ramController.text,
        storage: _storageController.text,
        screenSize: _screenSizeController.text,
        graphicsCard: _graphicsCardController.text,
        battery: _batteryController.text,
        operatingSystem: _osController.text,
        weight: double.tryParse(_weightController.text),
        length: double.tryParse(_lengthController.text),
        width: double.tryParse(_widthController.text),
        height: double.tryParse(_heightController.text),
        boxType: _selectedBoxType,
        image: widget.product?.image, // Keep existing if editing
        features: _featureControllers.map((c) => c.text).where((t) => t.isNotEmpty).toList(),
      );

      if (widget.product == null) {
        context.read<ProductsCubit>().addProduct(product);
      } else {
        context.read<ProductsCubit>().updateProduct(product);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).productSavedSuccess)),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return AdminLayout(
      currentRoute: 'products',
      title: widget.product == null ? s.addProduct : s.editProduct,
      body: Column(
        children: [
          _buildTabBar(s),
          Expanded(
            child: Form(
              key: _formKey,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBasicInfo(s),
                  _buildSpecifications(s),
                  _buildShipping(s),
                  _buildAdditional(s),
                  _buildMedia(s),
                  _buildFeatures(s),
                ],
              ),
            ),
          ),
          _buildBottomActions(s),
        ],
      ),
    );
  }

  Widget _buildTabBar(S s) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: AppColors.teal,
        unselectedLabelColor: Colors.grey,
        indicatorColor: AppColors.teal,
        tabs: [
          Tab(text: s.basicInfo, icon: const Icon(Icons.info_outline)),
          Tab(text: s.specifications, icon: const Icon(Icons.settings_outlined)),
          Tab(text: s.shipping, icon: const Icon(Icons.local_shipping_outlined)),
          Tab(text: s.additional, icon: const Icon(Icons.add_circle_outline)),
          Tab(text: s.media, icon: const Icon(Icons.image_outlined)),
          Tab(text: s.features, icon: const Icon(Icons.star_outline)),
        ],
      ),
    );
  }

  Widget _buildBasicInfo(S s) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          _buildFormSection(s.basicInfo, [
            CustomTextFormField(
              labelText: s.productNameEn,
              controller: _nameEnController,
              textInputType: TextInputType.text,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.productNameAr,
              controller: _nameArController,
              textInputType: TextInputType.text,
            ),
            vGap(16),

            CustomTextFormField(
              labelText: s.brand,
              controller: _brandController,
              textInputType: TextInputType.text,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.manufacturer,
              controller: _manufacturerController,
              textInputType: TextInputType.text,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.modelNumber,
              controller: _modelNumberController,
              textInputType: TextInputType.text,
            ),
            vGap(16),

            CustomTextFormField(
              labelText: s.skuNumber,
              controller: _skuNumberController,
              textInputType: TextInputType.text,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.barcode,
              controller: _barcodeController,
              textInputType: TextInputType.text,
            ),
            vGap(16),

            _buildDropdown(
              s.category,
              ['Laptops', 'Tablets', 'Accessories'],
                  (v) => setState(() => _selectedCategory = v),
              _selectedCategory,
            ),
            vGap(16),

            _buildDropdown(
              s.condition,
              ['New', 'Refurbished', 'Used'],
                  (v) => setState(() => _selectedCondition = v),
              _selectedCondition,
            ),
            vGap(16),

            CustomTextFormField(
              labelText: s.costPrice,
              controller: _costPriceController,
              textInputType: TextInputType.number,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.sellingPrice,
              controller: _sellingPriceController,
              textInputType: TextInputType.number,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.discountPercent,
              controller: _discountController,
              textInputType: TextInputType.number,
            ),
            vGap(16),

            CustomTextFormField(
              labelText: s.stockQuantity,
              controller: _stockQuantityController,
              textInputType: TextInputType.number,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.lowStockWarning,
              controller: _lowStockWarningController,
              textInputType: TextInputType.number,
            ),
            vGap(16),

            CustomTextFormField(
              labelText: s.descriptionEn,
              controller: _descriptionEnController,
              textInputType: TextInputType.multiline,
              maxLines: 4,
            ),
            vGap(16),
            CustomTextFormField(
              labelText: s.descriptionAr,
              controller: _descriptionArController,
              textInputType: TextInputType.multiline,
              maxLines: 4,
            ),
          ]),
        ],
      ),
    );
  }
  Widget _buildSpecifications(S s) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: _buildFormSection(s.technicalSpecifications, [
        Row(
          children: [
            Expanded(child: CustomTextFormField(labelText: s.processor, controller: _processorController, textInputType: TextInputType.text)),
            hGap(16),
            Expanded(child: CustomTextFormField(labelText: s.ram, controller: _ramController, textInputType: TextInputType.text)),
          ],
        ),
        vGap(16),
        Row(
          children: [
            Expanded(child: CustomTextFormField(labelText: s.storage, controller: _storageController, textInputType: TextInputType.text)),
            hGap(16),
            Expanded(child: CustomTextFormField(labelText: s.screenSize, controller: _screenSizeController, textInputType: TextInputType.text)),
          ],
        ),
        vGap(16),
        Row(
          children: [
            Expanded(child: CustomTextFormField(labelText: s.graphicsCard, controller: _graphicsCardController, textInputType: TextInputType.text)),
            hGap(16),
            Expanded(child: CustomTextFormField(labelText: s.battery, controller: _batteryController, textInputType: TextInputType.text)),
          ],
        ),
        vGap(16),
        CustomTextFormField(labelText: s.operatingSystem, controller: _osController, textInputType: TextInputType.text),
      ]),
    );
  }

  Widget _buildShipping(S s) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: _buildFormSection(s.shippingPackagingInfo, [
        CustomTextFormField(labelText: s.weightKg, controller: _weightController, textInputType: TextInputType.number),
        vGap(16),
        Row(
          children: [
            Expanded(child: CustomTextFormField(labelText: s.lengthCm, controller: _lengthController, textInputType: TextInputType.number)),
            hGap(16),
            Expanded(child: CustomTextFormField(labelText: s.widthCm, controller: _widthController, textInputType: TextInputType.number)),
            hGap(16),
            Expanded(child: CustomTextFormField(labelText: s.heightCm, controller: _heightController, textInputType: TextInputType.number)),
          ],
        ),
        vGap(16),
        Text(s.packagingBoxType, style: AppTextStyles.font16BlackBold),
        vGap(8),
        Wrap(
          spacing: 12.w,
          children: ['Small', 'Medium', 'Large', 'Extra Large'].map((type) => ChoiceChip(
            label: Text(type),
            selected: _selectedBoxType == type,
            onSelected: (val) => setState(() => _selectedBoxType = type),
            selectedColor: AppColors.teal.withValues(alpha: 0.2),
          )).toList(),
        ),
      ]),
    );
  }

  Widget _buildAdditional(S s) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: _buildFormSection(s.additionalDetails, [
        Row(
          children: [
            Expanded(child: CustomTextFormField(labelText: s.warrantyPeriod, textInputType: TextInputType.text)),
            hGap(16),
            Expanded(child: CustomTextFormField(labelText: s.countryOfOrigin, textInputType: TextInputType.text)),
          ],
        ),
      ]),
    );
  }

  Widget _buildMedia(S s) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          _buildMediaCard(s.productImages, s.noImagesAdded, s.addFirstImage, Icons.image_outlined),
          vGap(20),
          _buildMediaCard(s.pdfAttachments, s.noPdfAdded, s.addPdfFile, Icons.picture_as_pdf_outlined),
        ],
      ),
    );
  }

  Widget _buildMediaCard(String title, String emptyMsg, String btnText, IconData icon) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          Row(children: [Icon(icon, color: AppColors.teal), hGap(8), Text(title, style: AppTextStyles.font16BlackBold)]),
          vGap(24),
          Icon(icon, size: 48, color: Colors.black.withValues(alpha: 0.1)),
          vGap(8),
          Text(emptyMsg, style: AppTextStyles.font14grayRegular),
          vGap(16),
          _buildOutlinedAction(btnText, icon),
        ],
      ),
    );
  }

  Widget _buildFeatures(S s) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: _buildFormSection(s.keyFeatures, [
        Text(s.featuresHint, style: AppTextStyles.font14grayRegular),
        vGap(20),
        ...List.generate(_featureControllers.length, (index) => Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  labelText: s.featurePlaceholder(index + 1),
                  controller: _featureControllers[index],
                  textInputType: TextInputType.text,
                ),
              ),
              hGap(12),
              IconButton(
                onPressed: () => _removeFeature(index),
                icon: const Icon(Icons.close, color: Colors.red),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.red.withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                ),
              ),
            ],
          ),
        )),
        vGap(10),
        GestureDetector(
          onTap: _addNewFeature,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.teal, style: BorderStyle.solid),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star_outline, color: AppColors.teal),
                hGap(8),
                Text(s.addNewFeature, style: AppTextStyles.font16BlackBold.copyWith(color: AppColors.teal)),
              ],
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildBottomActions(S s) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.black.withValues(alpha: 0.1)))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(S.of(context).cancel, style: const TextStyle(color: Colors.grey))),
          hGap(16),
          CustomButton(width: 150.w, text: s.saveProduct, onPressed: _saveProduct),
        ],
      ),
    );
  }

  Widget _buildFormSection(String title, List<Widget> children) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r), border: Border.all(color: Colors.black.withValues(alpha: 0.05))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 18.sp)),
        vGap(20),
        ...children,
      ]),
    );
  }

  Widget _buildDropdown(String label, List<String> items, Function(String?) onChanged, String? value) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.withValues(alpha: 0.1),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: BorderSide.none),
      ),
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildOutlinedAction(String text, IconData icon) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.teal,
        side: const BorderSide(color: AppColors.teal),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      ),
    );
  }
}
