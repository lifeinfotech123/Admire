import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/Utils/utils.dart';
import 'package:olx_india/components/custom_texfield.dart';
import 'package:olx_india/components/main_app_button.dart';
import 'package:olx_india/view/category/sub_category_fields_screen.dart';
import 'package:provider/provider.dart';
import '../../provider/api_provider.dart';
import '../../provider/category_provider/category_provider.dart';
import 'edit_custom_fields.dart';

class EditProductScreen extends StatefulWidget {
  final String productId;
  final String categoryId;
  final String subCategoryId;

  const EditProductScreen({
    super.key,
    required this.productId,
    required this.categoryId,
    required this.subCategoryId,
  });

  @override
  _EditProductScreenState createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String? thumbnailUrl;
  List<String> otherImageUrls = [];
  String? selectedStateId;
  String? selectedCityId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final apiProvider = Provider.of<ApiProvider>(context, listen: false);
      final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);

      await categoryProvider.fetchProductDetails(widget.productId);
      await apiProvider.getStates();

      final product = categoryProvider.productDetailsModel?.product;
      if (product != null) {
        setState(() {
          _titleController.text = product.productTitle ?? '';
          _descriptionController.text = product.productDescription ?? '';
          _priceController.text = product.productPrice?.toString() ?? '';
          _phoneController.text = product.phoneNumber ?? '';
          selectedStateId = product.stateId?.toString();
          selectedCityId = product.cityId?.toString();

          if (product.thumbnailImage != null && product.thumbnailImage!.isNotEmpty) {
            thumbnailUrl = "https://admire.net.in/${product.thumbnailImage}";
          }

          otherImageUrls = (product.otherImages ?? '')
              .replaceAll('[', '')
              .replaceAll(']', '')
              .replaceAll('"', '')
              .split(',')
              .map((url) => url.trim())
              .where((url) => url.isNotEmpty)
              .map((url) => "https://admire.net.in/$url")
              .toList();
        });

        if (selectedStateId != null) {
          await apiProvider.getCity(selectedStateId!);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<CategoryProvider>(context);
    final apiProvider = Provider.of<ApiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        iconTheme: theme.iconTheme,
        title: Text('Edit Product', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.cyan,
      ),
      body: provider.isLoading
          ? Center(
        child: CircularProgressIndicator(
          color: theme.primaryColor,
          strokeWidth: 3.0,
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                hintText: "Product Title",
                prefixIcon: Icons.title,
                controller: _titleController,
                validator: (value) => value!.isEmpty ? "Please enter product title" : null,
              ),
              CustomTextField(
                hintText: 'Description',
                prefixIcon: Icons.description,
                controller: _descriptionController,
                validator: (value) => value!.isEmpty ? "Please enter description" : null,
              ),
              CustomTextField(
                hintText: 'Price',
                prefixIcon: Icons.money,
                controller: _priceController,
                validator: (value) => value!.isEmpty ? "Please enter price" : null,
              ),
              CustomTextField(
                hintText: 'Phone Number',
                prefixIcon: Icons.phone,
                controller: _phoneController,
                validator: (value) => value!.isEmpty ? "Please enter phone number" : null,
              ),
              const SizedBox(height: 16),
              _buildImageSelector(
                context,
                title: "Thumbnail Image",
                icon: Icons.image_outlined,
                onPressed: provider.pickThumbnailImage,
                image: provider.thumbnailImage,
                imageUrl: thumbnailUrl,
              ),
              const SizedBox(height: 16),
              _buildImageSelector(
                context,
                title: "Other Images",
                icon: Icons.collections_outlined,
                onPressed: provider.pickOtherImages,
                imageList: provider.otherImages,
                imageUrlList: otherImageUrls,
              ),
              const SizedBox(height: 16),
              _buildDropdownField(
                context,
                title: "State",
                icon: Icons.location_on_outlined,
                value: selectedStateId,
                isLoading: apiProvider.isLoading,
                items: apiProvider.selectStateModel?.states?.map((state) {
                  return DropdownMenuItem(
                    value: state.id.toString(),
                    child: Text(state.stateName ?? "Unknown"),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedStateId = value;
                    selectedCityId = null;
                  });
                  apiProvider.getCity(value!);
                },
                hintText: "Select State",
              ),
              const SizedBox(height: 16),
              _buildDropdownField(
                context,
                title: "City",
                icon: Icons.location_city_outlined,
                value: selectedCityId,
                isLoading: apiProvider.isLoading,
                items: apiProvider.cityLocationModel?.cities?.map((city) {
                  return DropdownMenuItem(
                    value: city.id.toString(),
                    child: Text(city.cityName ?? "Unknown"),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCityId = value;
                  });
                },
                hintText: "Select City",
              ),
              const SizedBox(height: 20),
              MainAppButton(
                title: "Update",
                onPressed: () async {
                  final provider = Provider.of<CategoryProvider>(context, listen: false);
                  bool success = await provider.updateProductDetails(
                    productId: widget.productId,
                    productPrice: double.tryParse(_priceController.text) ?? 0.0,
                    phoneNumber: _phoneController.text,
                    categoryId: widget.categoryId,
                    subCategoryId: widget.subCategoryId,
                    productTitle: _titleController.text,
                    productDescription: _descriptionController.text,
                    stateId: int.tryParse(selectedStateId ?? '') ?? 0,
                    cityId: int.tryParse(selectedCityId ?? '') ?? 0,
                  );

                  if (success) {
                    Utils.showSuccessSnackBar(context: context, message: "Success");
                    Get.to(EditCustomFieldsScreen(
                      productId: widget.productId,
                      subCategoryId: widget.subCategoryId,
                    ));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Failed to update product")),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageSelector(
      BuildContext context, {
        required String title,
        required IconData icon,
        required VoidCallback onPressed,
        File? image,
        List<File>? imageList,
        String? imageUrl,
        List<String>? imageUrlList,
      }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, color: Colors.white),
            label: Text("Select ${imageList != null ? 'Images' : 'Image'}"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.cyan,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          if (image != null)
            Image.file(image, width: 120, height: 120, fit: BoxFit.cover)
          else if (imageUrl != null)
            Image.network(imageUrl, width: 120, height: 120, fit: BoxFit.cover)
          else if (imageList != null && imageList.isNotEmpty)
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: imageList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Image.file(imageList[index], width: 120, height: 120, fit: BoxFit.cover),
                    );
                  },
                ),
              )
            else if (imageUrlList != null && imageUrlList.isNotEmpty)
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: imageUrlList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Image.network(imageUrlList[index], width: 120, height: 120, fit: BoxFit.cover),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(
      BuildContext context, {
        required String title,
        required IconData icon,
        required String? value,
        required List<DropdownMenuItem<String>>? items,
        required Function(String?) onChanged,
        required String hintText,
        required bool isLoading,
      }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.cyan),
              const SizedBox(width: 8),
              Text(title, style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 12),
          isLoading
              ? Center(child: CircularProgressIndicator(color: theme.primaryColor))
              : DropdownButtonFormField<String>(
            value: value,
            items: items,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hintText,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }
}
