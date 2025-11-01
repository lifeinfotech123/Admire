import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/Utils/utils.dart';
import 'package:olx_india/view/edit_user_profile/edit_user_profile_screen.dart';
import 'package:olx_india/view/plan/plan_screen.dart';
import 'package:provider/provider.dart';

import '../../notification/notification_screen.dart';
import '../../provider/api_provider.dart';
import '../../provider/splash_screen_provider.dart';
import '../../resources/Theme/theme_changer_provider.dart';
import '../about_us_Screen.dart';
import '../contactUsScreen.dart';
import '../facs_screen.dart';
import '../my_review_screen.dart';
import '../refund_policy.dart';
import '../term_and_condition_screen.dart';
import '../trasition_history_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}


class _ProfileScreenState extends State<ProfileScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final apiProvider = Provider.of<ApiProvider>(context, listen: false);
      apiProvider.userDetails(); // ✅ Proper async call
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeChangerProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Consumer<ApiProvider>(
          builder: (context, apiProvider, _) {
            final user = apiProvider.userDetailsModel?.user;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'My Profile',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.power_settings_new),
                        onPressed: () {
                          Utils.showAlertDialog(
                            context: context,
                            title: "Log Out",
                            message: "Are you sure you want to Logout",
                            onConfirm: () {
                              Provider.of<SplashScreenProvider>(context, listen: false).logout(context);
                            },
                            cancelText: "Cancel",
                            cancelColor: Colors.grey,
                            onCancel: () {
                              Get.back();
                            },
                          );
                        },
                      ),

                    ],
                  ),
                ),
                const Divider(height: 1),

                // Profile header
                Consumer<ApiProvider>(
                  builder: (context, provider, child) {
                    final user = provider.userDetailsModel?.user;

                    if (user == null) {
                      return const Center(child: CircularProgressIndicator(
                        color: Color(0xFF0097A7),
                        strokeWidth: 3.0,
                      ),);
                    }

                    return Container(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.cyan.shade100,
                                backgroundImage: NetworkImage("https://admire.net.in/"+user.userImage.toString()),
                                child: Text(
                                  user.name?.substring(0, 1).toUpperCase() ?? '',
                                  style: const TextStyle(
                                    fontSize: 30,
                                    color: Colors.cyan,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.cyan,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 2),
                                  ),
                                  child: const Icon(Icons.edit, color: Colors.white, size: 16),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.name ?? 'No Name',
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  user.email ?? 'No Email',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              Get.to(EditUserProfileScreen());
                            },
                            icon: const Icon(Icons.edit),
                          ),
                        ],
                      ),
                    );

                  },
                ),



                // Rest of the menu items
                Expanded(
                  child: ListView(
                    children: [
                      InkWell(
                          onTap: () {
                            Get.to(PlanScreen());
                          },
                          child: _buildMenuItem(context, Icons.video_library, 'My Plans')),
                      InkWell(
                          onTap: () {
                            Get.to(TransactionHistoryScreen());
                          },
                          child: _buildMenuItem(context, Icons.receipt_long, 'Transaction History')),
                      InkWell(
                          onTap: () {
                            Get.to(MyReviewScreen());
                          },
                          child: _buildMenuItem(context, Icons.people, 'My Reviews')),

                      _buildToggleItem(
                        context,
                        Icons.dark_mode,
                        'Dark Theme',
                        value: themeProvider.isDarkMode,
                        onChanged: (value) => themeProvider.toggleTheme(),
                      ),
                      InkWell(
                          onTap: (){
                            Get.to(NotificationScreen());
                          },
                          child: _buildMenuItem(context, Icons.notifications, 'Notifications')),
                      InkWell(
                          onTap: () {
                            Get.to(FAQsScreen());
                          },
                          child: _buildMenuItem(context, Icons.help, 'FAQs')),

                      InkWell(
                        onTap: (){
                          Get.to(ContactUsScreen());
                        },
                          child: _buildMenuItem(context, Icons.support_agent, 'Contact us')),
                      InkWell(
                          onTap: () {
                            Get.to(RefundPolicyScreen());
                          },
                          child: _buildMenuItem(context, Icons.info, 'Refund Policy')),
                      InkWell(
                          onTap: () {
                            Get.to(AboutUsScreen());
                          },
                          child: _buildMenuItem(context, Icons.info, 'Privacy Policy')),
                      InkWell(
                          onTap: () {
                            Get.to(TermsAndConditionsScreen());
                          },
                          child: _buildMenuItem(context, Icons.info, 'Terms and Conditions')),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.cyan.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.cyan,
          ),
        ),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        minLeadingWidth: 20,
      ),
    );
  }

  Widget _buildToggleItem(BuildContext context, IconData icon, String title,
      {required bool value, required Function(bool) onChanged}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.cyan.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.cyan,
          ),
        ),
        title: Text(title),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.cyan,
        ),
        minLeadingWidth: 20,
      ),
    );
  }
}
