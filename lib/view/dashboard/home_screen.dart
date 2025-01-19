import 'package:flutter/material.dart';
import 'package:olx_india/components/category_circle.dart';
import 'package:get/get.dart';
import 'package:olx_india/view/Item_details/Item_details_screen.dart';
import '../../components/ItemCardWidget.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});


  final List<CategoryItem> categories = [
    CategoryItem(icon: Icons.phone_android, title: 'Mobiles', isNew: false),
    CategoryItem(icon: Icons.work, title: 'Jobs', isNew: false),
    CategoryItem(icon: Icons.flight, title: 'Travel', isNew: true),
    CategoryItem(icon: Icons.pets, title: 'Pets', isNew: false),
    CategoryItem(icon: Icons.notifications, title: 'Services', isNew: false),
    CategoryItem(icon: Icons.business, title: 'Commercial\nNotes & Spar...', isNew: false),
    CategoryItem(icon: Icons.chair, title: 'Furniture', isNew: false),
    CategoryItem(icon: Icons.shopping_bag, title: 'Fashion', isNew: false),
    CategoryItem(icon: Icons.book, title: 'Books, Sports &\nHobbies', isNew: false),
    CategoryItem(icon: Icons.arrow_forward, title: 'See all', isNew: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  childAspectRatio: 0.5,
                  crossAxisSpacing: 30,
                  mainAxisSpacing: 5,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CategoryCircle(
                    icon: categories[index].icon,
                    title: categories[index].title,
                    isNew: categories[index].isNew,
                  );
                },
              ),
            ),
            ItemCardWidget(
              backgroundImage: 'https://cdn.bikedekho.com/processedimages/ktm/2023-200-duke/source/2023-200-duke66fea6b410ee9.jpg',
              price: '1,60,000',
              smallDescription: 'KTM DUKE 200 BIKE CONDITION',
              location: 'Mumbai',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                Get.to(ItemDetailsScreen(
                    imge: 'https://cdn.bikedekho.com/processedimages/ktm/2023-200-duke/source/2023-200-duke66fea6b410ee9.jpg',
                    price: '1,60,000', decription: "KTM DUKE 200 BIKE CONDITION", location: "Mumbai"));
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://shotkit.com/wp-content/uploads/2023/09/cycle-cameras5.jpg',
              price: '60,000',
              smallDescription: 'Camera In good Quality',
              location: 'Lucnow',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                Get.to(ItemDetailsScreen(imge: 'https://shotkit.com/wp-content/uploads/2023/09/cycle-cameras5.jpg',
                    price: '60,000', decription: 'Camera In good Quality', location: 'Lucnow'));
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://upload.wikimedia.org/wikipedia/commons/a/a4/2019_Toyota_Corolla_Icon_Tech_VVT-i_Hybrid_1.8.jpg',
              price: '5,60,000',
              smallDescription: 'Good 200 BIKE CONDITION',
              location: 'Chennai',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),

            ItemCardWidget(
              backgroundImage: 'https://www.designinfo.in/wp-content/uploads/2023/01/Apple-iPhone-14-Pro-Mobile-Phone-493177786-i-1-1200Wx1200H-485x485-optimized.jpeg',
              price: '90,000',
              smallDescription: 'I Phone 15 Pro Max',
              location: 'Mumbai',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),


            ItemCardWidget(
              backgroundImage: 'https://theapplewiki.com/images/applewiki/thumb/6/60/MacBook_Pro_16-inch_2021.png/1200px-MacBook_Pro_16-inch_2021.png',
              price: '1,00,000',
              smallDescription: 'MacBook Pro 16-inch 2021',
              location: 'Bangalore',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://luxuryliners.com/wp-content/uploads/Marina-del-Rey-Yacht-Rentals.webp',
              price: '3,00,000',
              smallDescription: 'Luxury Yacht Rental',
              location: 'Goa',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://apollo.olx.in/v1/files/r8nt9ahjgcym2-IN/image;s=360x0',
              price: '25,00,000',
              smallDescription: 'Audi A6 2022 Model',
              location: 'Delhi',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://pcoutlet.com/wp-content/uploads/image-229.png',
              price: '50,000',
              smallDescription: 'Gaming Laptop - GTX 3060',
              location: 'Hyderabad',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://r2srealtors.com/wp-content/uploads/2024/07/4bhk-web.png',
              price: '2,50,00,000',
              smallDescription: 'Luxurious 4 BHK Villa',
              location: 'Pune',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://img.freepik.com/free-photo/view-skateboard-with-retro-memorabilia_23-2150583915.jpg',
              price: '5,000',
              smallDescription: 'Skateboard with Accessories',
              location: 'Kolkata',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://media.trekbikes.com/image/upload/w_1200/marquee_16x9_Roscoe_FP_2019-2',
              price: '1,20,000',
              smallDescription: 'Trek Mountain Bike - Brand New',
              location: 'Shimla',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://nexuspage.in/uploads/products/2022100316469043286229c408d3193.jpg',
              price: '30,000',
              smallDescription: 'Samsung Galaxy Tab S7',
              location: 'Chandigarh',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://t3.ftcdn.net/jpg/00/79/36/04/360_F_79360425_13tH0FGR7nYTNlXWKOWtLmzk7BAikO1b.jpg',
              price: '1,50,000',
              smallDescription: 'Canon EOS R5 Mirrorless Camera',
              location: 'Jaipur',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),
            ItemCardWidget(
              backgroundImage: 'https://images.pexels.com/photos/1407322/pexels-photo-1407322.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
              price: '10,000',
              smallDescription: 'Acoustic Guitar with Case',
              location: 'Ahmedabad',
              isLike: false,
              onLikeTap: () {
                // Handle like button tap
              },
              onCardTap: () {
                // Handle card tap
              },
            ),


          ],
        ),
      ),
    );
  }
}












class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onLocationTap;
  final VoidCallback? onSearchSubmitted;
  final VoidCallback? onNotificationTap;

  const CustomAppBar({
    Key? key,
    this.onLocationTap,
    this.onSearchSubmitted,
    this.onNotificationTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  // Logo with container for better spacing
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://thumbs.dreamstime.com/b/olx-letter-technology-logo-design-white-background-creative-initials-concept-252399574.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Location section with enhanced styling
                  Expanded(
                    child: InkWell(
                      onTap: onLocationTap,
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.location_on, color: Colors.blue.shade600, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'Lucknow, India',
                              style: TextStyle(
                                color: Colors.grey.shade800,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Spacer(),
                            Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Notification button with badge
                  Stack(
                    children: [
                      IconButton(
                        onPressed: onNotificationTap,
                        icon: Icon(Icons.notifications_none, color: Colors.grey.shade800),
                        splashRadius: 24,
                      ),
                      Positioned(
                        right: 12,
                        top: 12,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '2',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Enhanced search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: TextField(
                  onSubmitted: (_) => onSearchSubmitted?.call(),
                  decoration: InputDecoration(
                    hintText: "What are you looking for?",
                    hintStyle: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey.shade600,
                      size: 20,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        Icons.tune,
                        color: Colors.grey.shade600,
                        size: 20,
                      ),
                      onPressed: () {},
                      splashRadius: 20,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(130);
}