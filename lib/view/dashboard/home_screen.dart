import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:olx_india/components/carousalImagesWidget.dart';
import 'package:olx_india/components/category_circle.dart';
import 'package:get/get.dart';
import 'package:olx_india/view/Item_details/Item_details_screen.dart';
import 'package:provider/provider.dart';
import '../../components/ItemCardWidget.dart';
import '../../components/custom_appbar.dart';
import '../../notification/notification.dart';
import '../../notification/notification_screen.dart';
import '../../provider/api_provider.dart';
import '../../provider/category_provider/category_provider.dart';
import '../category/get_product_OnCat_screen.dart';
import '../filter/filetered_product_screen.dart';
import '../location/location_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  NotificationServices notificationServices = NotificationServices();

  Future<void> _onRefresh() async {
    await Provider.of<CategoryProvider>(context, listen: false).fetchCategories();
    await Provider.of<CategoryProvider>(context, listen: false).fetchAllProduct();
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CategoryProvider>(context, listen: false).fetchCategories();
      Provider.of<CategoryProvider>(context, listen: false).fetchAllProduct();
      Provider.of<ApiProvider>(context, listen: false).getCarousalImages();
    });

    notificationServices.firebaseInit();
    notificationServices.requestNotificationPermission();
    notificationServices.getDeviceToken().then((value) {
      print("device token");
      print(value);
    });
  }
  final TextEditingController searchController = TextEditingController();

  void _handleSearch() async {
    final keyword = searchController.text.trim();
    final apiProvider = Provider.of<ApiProvider>(context, listen: false);

    await apiProvider.filterProduct(
      minPrice: 0,
      maxPrice: 50000,
      keyword: keyword,
      categoryId: 1,
      stateId: 1,
      cityId: 1,
    );

    final products = apiProvider.filterProductData!.products;
    if (products!.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FilteredProductScreen(products: products),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No matching products found")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          searchController: searchController,
          onSearchSubmitted: _handleSearch,
        onLocationTap: () {
          Get.to(LocationScreen());
        },
        onNotificationTap: (){
          Get.to(NotificationScreen());
      }
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: CarousalImageWidget(),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),


            Consumer<CategoryProvider>(
              builder: (context, categoryProvider, child) {
                if (categoryProvider.isLoading) {
                  return const SliverToBoxAdapter(
                    child: Center(
                      child:CircularProgressIndicator(
                        color: Color(0xFF0097A7),
                        strokeWidth: 3.0,
                      ),

                    ),
                  );
                }

                if (categoryProvider.categories == null ||
                    categoryProvider.categories.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Text("No categories found")),
                  );
                }

                return SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      var category = categoryProvider.categories[index];
                      return InkWell(
                        onTap: () {
                          Get.to(GetProductOnCatScreen(categoryId: category.id.toString()));
                          print(category.id);
                        },
                        child: CategoryCircle(
                          imageUrl: "https://admire.net.in/${category.categoryImage}",
                          title: category.categoryName ?? 'Unknown',
                        ),
                      );
                    },
                    childCount: categoryProvider.categories.length,
                  ),
                );
              },
            ),



            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "Products",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Consumer<CategoryProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const SliverToBoxAdapter(
                    child: Center(child:CircularProgressIndicator(
                      color: Color(0xFF0097A7),
                      strokeWidth: 3.0,
                    ),),
                  );
                }

                final products = provider.getAllProduct?.products ?? [];

                if (products.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Text("No products available")),
                  );
                }

                return SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.70,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final product = products[index];
                        return ItemCardWidget(
                          backgroundImage: product.thumbnailImage != null
                              ? "https://admire.net.in/${product.thumbnailImage}"
                              : '',
                          price: product.productPrice?.toString() ?? 'N/A',
                          smallDescription: product.productDescription ?? '',
                          location: product.cityName ?? '',
                          isLike: false,
                          onLikeTap: () {
                            // Handle like action
                          },
                          onCardTap: () {
                            print('productID' + product.id.toString());
                            Get.to(ItemDetailsScreen(
                              productId: product.id.toString(),
                              mainProductId: product.productId.toString(),
                            ));
                            print(product.productId);
                          },
                        );
                      },
                      childCount: products.length,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
