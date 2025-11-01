import 'package:flutter/material.dart';

import 'connectivity_services.dart';


class NoInternetScreen extends StatefulWidget {

  const NoInternetScreen({super.key, });
  @override
  State<NoInternetScreen> createState() => _NoInternetScreenState();
}

class _NoInternetScreenState extends State<NoInternetScreen> {
  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (val) {},
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 300, child: Image.asset('assets/no_internet.png')),
                const SizedBox(height: 15),
                const Text('No Internet Connection',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25)),
                const SizedBox(height: 15),
                Text(
                  textAlign: TextAlign.center,
                  'No internet connection found.\nPlease check your internet connection',
                  style:
                  TextStyle(fontSize: 18, color: Theme.of(context).hintColor),
                )
              ],
            )),
      ),
    );
  }
}