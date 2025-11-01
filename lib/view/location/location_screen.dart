import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/view/dashboard/bottom_navigation_bar.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../provider/api_provider.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  String? selectedStateId;
  bool stateSelected = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).getStates();
    });
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = Provider.of<ApiProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Select Location"),backgroundColor: Colors.cyan,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // State selection section
              if (!stateSelected) ...[
                const Text(
                  "Select State",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
          
                if (apiProvider.isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (apiProvider.selectStateModel?.states == null ||
                    apiProvider.selectStateModel!.states!.isEmpty)
                  const Center(child: Text("No states available"))
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: apiProvider.selectStateModel!.states!.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final state = apiProvider.selectStateModel!.states![index];
                      return ListTile(
                        title: Text(state.stateName ?? "Unknown"),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          setState(() {
                            selectedStateId = state.id.toString();
                            stateSelected = true;
                          });
                          // Fetch cities based on selected state
                          apiProvider.getCity(selectedStateId!);
                          print(selectedStateId);
                        },
                      );
                    },

                  ),
              ],
          
              // City selection section
              if (stateSelected) ...[
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        setState(() {
                          stateSelected = false;
                          selectedStateId = null;
                        });
                      },
                    ),
                    const Text(
                      "Select City",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
          
                if (apiProvider.isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (apiProvider.cityLocationModel?.cities == null ||
                    apiProvider.cityLocationModel!.cities!.isEmpty)
                  const Center(child: Text("No cities available"))
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: apiProvider.cityLocationModel!.cities!.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final city = apiProvider.cityLocationModel!.cities![index];
                      return ListTile(
                        title: Text(city.cityName ?? "Unknown"),
                          onTap: () async {
                            final prefs = await SharedPreferences.getInstance();
          
                            final selectedState = apiProvider.selectStateModel?.states
                                ?.firstWhere((state) => state.stateId == selectedStateId,);
          
                            final stateName = selectedState?.stateName;
          
                            await prefs.setString('stateName', stateName ?? '');
                            await prefs.setString('cityName', city.cityName ?? '');
          
                            Navigator.pop(context, {
                              'stateId': selectedStateId,
                              'cityId': city.cityId,
                              'stateName': stateName,
                              'cityName': city.cityName,
                            });
          
                            Get.to(AppBottomNavigationBar());
                          }
          
                      );
                    },
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}