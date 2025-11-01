import 'dart:io';
import 'package:flutter/material.dart';
import 'package:olx_india/components/custom_texfield.dart';
import '../../components/main_app_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/api_provider.dart';
import '../../provider/category_provider/category_provider.dart';


class AddProductScreen extends StatefulWidget {
  final String categoryId;
  final String subCategoryId;

  const AddProductScreen({super.key, required this.categoryId, required this.subCategoryId});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final phoneController = TextEditingController();
  final amountController = TextEditingController();
  final youTubeLinkController = TextEditingController();

  // final emailController = TextEditingController();

  String? selectedStateId;
  String? selectedCityId;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).getStates();
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    phoneController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);
    final apiProvider = Provider.of<ApiProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Product",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.cyan,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section title
                _buildSectionTitle("Product Information"),
                const SizedBox(height: 16),

                // Text fields with validation
                CustomTextField(
                  hintText: 'Product Name',
                  prefixIcon: Icons.near_me,
                  controller: titleController,
                  validator: (value) =>
                  value!.isEmpty
                      ? 'Please enter product name'
                      : null,
                ),
                const SizedBox(height: 12),

                const SizedBox(height: 12),
                CustomTextField(
                  hintText: "Product Description",
                  prefixIcon: Icons.description,
                  controller: descriptionController,
                  validator: (value) =>
                  value!.isEmpty
                      ? 'Please enter description'
                      : null,
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        hintText: "Price",
                        prefixIcon: Icons.attach_money,
                        controller: amountController,
                        // keyboardType: TextInputType.number,
                        validator: (value) =>
                        value!.isEmpty
                            ? 'Required'
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        hintText: "Phone",
                        prefixIcon: Icons.phone,
                        controller: phoneController,
                        // keyboardType: TextInputType.phone,
                        validator: (value) =>
                        value!.isEmpty
                            ? 'Required'
                            : null,
                      ),
                    ),
                  ],
                ),
                CustomTextField(hintText: 'Video Link', prefixIcon: Icons.play_circle_outline_outlined,
                controller: youTubeLinkController,

                ),

                const SizedBox(height: 24),
                _buildSectionTitle("Product Images"),
                const SizedBox(height: 16),

                // Thumbnail image selector
                _buildImageSelector(
                  title: "Thumbnail Image",
                  icon: Icons.image_outlined,
                  onPressed: categoryProvider.pickThumbnailImage,
                  image: categoryProvider.thumbnailImage,
                ),

                const SizedBox(height: 16),

                // Other images selector
                _buildImageSelector(
                  title: "Other Images",
                  icon: Icons.collections_outlined,
                  onPressed: categoryProvider.pickOtherImages,
                  imageList: categoryProvider.otherImages,
                ),

                const SizedBox(height: 24),
                _buildSectionTitle("Location"),
                const SizedBox(height: 16),

                // Location dropdown fields
                _buildDropdownField(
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
                    print(value);
                  },
                  hintText: "Select City",
                ),

                const SizedBox(height: 36),

                // Submit button
                MainAppButton(
                  title: "Add Product",
                  // icon: Icons.add_circle_outline,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (selectedStateId == null || selectedCityId == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please select state and city"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      if (categoryProvider.thumbnailImage == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please add a thumbnail image"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      categoryProvider.addProduct(
                        context,
                        titleController.text,
                        amountController.text,
                        phoneController.text,
                        widget.categoryId,
                        widget.subCategoryId,
                        descriptionController.text,
                        selectedStateId,
                        selectedCityId,
                        youTubeLinkController.text
                      );
                    }
                  },
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme
              .of(context)
              .textTheme
              .headlineSmall,
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: 3,
          decoration: BoxDecoration(
            color: Theme
                .of(context)
                .primaryColor,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }

  Widget _buildImageSelector({
    required String title,
    required IconData icon,
    required VoidCallback onPressed,
    File? image,
    List<File>? imageList,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme
            .of(context)
            .cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme
              .of(context)
              .textTheme
              .titleMedium),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: Text("Select ${imageList != null ? 'Images' : 'Image'}"),
            style: ElevatedButton.styleFrom(
              backgroundColor:  Colors.cyan,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (image != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                image,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            )
          else
            if (imageList != null && imageList.isNotEmpty)
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: imageList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          imageList[index],
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
        ],
      ),
    );
  }


  Widget _buildDropdownField({
    required String title,
    required IconData icon,
    required String? value,
    required List<DropdownMenuItem<String>>? items,
    required Function(String?) onChanged,
    required String hintText,
    required bool isLoading,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme
            .of(context)
            .cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: Theme
                  .of(context)
                  .primaryColor),
              const SizedBox(width: 8),
              Text(title, style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium),
            ],
          ),
          const SizedBox(height: 12),
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Theme
                    .of(context)
                    .scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  hint: Text(hintText, style: Theme
                      .of(context)
                      .textTheme
                      .bodyMedium),
                  value: value,
                  items: items,
                  onChanged: onChanged,
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down),
                ),
              ),
            ),
        ],
      ),
    );
  }

}