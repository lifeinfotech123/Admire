import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:olx_india/components/main_app_button.dart';
import 'package:olx_india/view/authentication/login_screen.dart';
import '../../components/custom_texfield.dart';
import 'package:provider/provider.dart';
import '../../model/state_city/city_model.dart';
import '../../model/state_city/select_state_model.dart';
import '../../notification/notification.dart';
import '../../provider/api_provider.dart';
import '../../resources/ImageAssets/ImageAssets.dart';
import '../../resources/color.dart';
import 'authenticcation_provider/authentication_provider.dart';
class SignUp extends StatefulWidget {
  SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  States? selectedState;
  Cities? selectedCity;
  String? fcmToken;

  NotificationServices notificationServices = NotificationServices();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).getStates();
    });

    notificationServices.getDeviceToken().then((value) {
      print("device token: $value");
      setState(() {
        fcmToken = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthenticationProvider>(context);
    final apiProvider = Provider.of<ApiProvider>(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App logo centered at the top
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 30),
                  child: Image.asset(
                    ImageAssets.applogo,
                    height: 100, // Adjust height as needed
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              Text(
                'Create Account',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? AppColors.darkText : AppColors.lightText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign up to get started',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              const SizedBox(height: 30),

              // Form fields with improved spacing
              CustomTextField(
                controller: nameController,
                hintText: 'Full Name',
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: emailController,
                hintText: 'Email',
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: mobileController,
                hintText: 'Mobile',
                prefixIcon: Icons.phone,
              ),
              const SizedBox(height: 10),

              // State Dropdown with improved styling
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: isDarkMode ? [] : [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: DropdownButtonFormField<States>(
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.location_on_outlined,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  ),
                  hint: Text(
                    'Select State',
                    style: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  isExpanded: true,
                  value: selectedState,
                  items: apiProvider.selectStateModel?.states?.map((state) {
                    return DropdownMenuItem<States>(
                      value: state,
                      child: Text(state.stateName ?? 'Unknown'),
                    );
                  }).toList() ?? [],
                  onChanged: (States? newValue) {
                    setState(() {
                      if (newValue != null) {
                        print("Selected State ID: ${newValue.id}");
                        selectedState = newValue;
                        selectedCity = null;
                      }
                    });

                    if (newValue?.id != null) {
                      String stateIdString = newValue!.id.toString();
                      apiProvider.getCity(stateIdString).then((_) {
                        if (apiProvider.cityLocationModel?.cities?.isEmpty ?? true) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('No cities found for the selected state'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        }
                      });
                    }
                  },
                  dropdownColor: isDarkMode ? Colors.grey[800] : Colors.white,
                ),
              ),

              // City Dropdown with improved styling
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: isDarkMode ? [] : [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: DropdownButtonFormField<Cities>(
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.location_city_outlined,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  ),
                  hint: Text(
                    'Select City',
                    style: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  isExpanded: true,
                  value: selectedCity,
                  items: (apiProvider.cityLocationModel?.cities?.isEmpty ?? true)
                      ? [
                    DropdownMenuItem<Cities>(
                      value: null,
                      enabled: false,
                      child: Text('No cities available'),
                    )
                  ]
                      : apiProvider.cityLocationModel?.cities?.map((city) {
                    return DropdownMenuItem<Cities>(
                      value: city,
                      child: Text(city.cityName ?? 'Unknown'),
                    );
                  }).toList() ?? [],
                  onChanged: (Cities? newValue) {
                    setState(() {
                      selectedCity = newValue;
                    });
                  },
                  dropdownColor: isDarkMode ? Colors.grey[800] : Colors.white,
                ),
              ),

              CustomTextField(
                controller: passwordController,
                hintText: 'Password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 30),

              // Loading indicator
              if (apiProvider.isLoading)
                Center(
                  child: CircularProgressIndicator(
                    color: isDarkMode ? AppColors.darkPrimary : AppColors.lightPrimary,
                  ),
                ),

              // Enhanced signup button
              Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: isDarkMode ? [] : [
                    BoxShadow(
                      color: AppColors.lightPrimary.withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: MainAppButton(
                  onPressed: (authProvider.isLoading || selectedState == null || selectedCity == null || fcmToken == null)
                      ? () {} // Disable by doing nothing
                      : () {
                    authProvider.signup(
                      nameController.text.trim(),
                      emailController.text.trim(),
                      mobileController.text.trim(),
                      passwordController.text.trim(),
                      selectedState!.id.toString(),
                      selectedCity!.id.toString(),
                      fcmToken!,
                      context,
                    );
                  },
                  isLoading: authProvider.isLoading,
                  title: "Sign Up",
                  backgroundColor: isDarkMode ? AppColors.darkPrimary : AppColors.lightPrimary,
                  height: 50,
                ),
              ),
              const SizedBox(height: 20),

              // Login prompt with improved styling
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.to(LoginScreen());
                    },
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: isDarkMode ? Colors.cyan : AppColors.lightPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              // Add a subtle branding element at the bottom
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "© 2025 Your App Name",
                  style: TextStyle(
                    color: isDarkMode ? Colors.grey[600] : Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}