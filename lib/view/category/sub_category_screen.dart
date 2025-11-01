import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/view/category/add_product_screen.dart';
import 'package:olx_india/view/category/sub_category_fields_screen.dart';
import 'package:provider/provider.dart';
import '../../components/category_circle.dart';
import '../../provider/category_provider/category_provider.dart';


class SubCategoryScreen extends StatefulWidget {
  final String categoryId;

  const SubCategoryScreen(this.categoryId, {super.key});

  @override
  _SubCategoryScreenState createState() => _SubCategoryScreenState();
}

class _SubCategoryScreenState extends State<SubCategoryScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<CategoryProvider>(context, listen: false).fetchSubCategories(widget.categoryId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Subcategories",style: TextStyle(color: Colors.white),),backgroundColor: Colors.cyan,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Consumer<CategoryProvider>(
        builder: (context, categoryProvider, child) {
          if (categoryProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (categoryProvider.subCategories.isEmpty) {
            return const Center(child: Text("No subcategories found"));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.8,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: categoryProvider.subCategories.length,
              itemBuilder: (context, index) {
                var subCategory = categoryProvider.subCategories[index];
                return InkWell(
                  onTap: (){
                    Get.to(AddProductScreen(categoryId: widget.categoryId, subCategoryId: subCategory.id.toString(),));


                  },
                  child: CategoryCircle(
                    imageUrl: "https://admire.net.in/"+subCategory.subCategoryImage.toString(),
                    title: subCategory.subCategoryName ?? 'Unknown',
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
