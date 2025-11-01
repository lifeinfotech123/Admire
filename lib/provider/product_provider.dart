import 'package:flutter/cupertino.dart';
import 'package:http/http.dart'as http;
import 'package:shared_preferences/shared_preferences.dart';
class ProductProvider with ChangeNotifier{
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  Future<String?> _getBaseUrl() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('base_url');
  }



  Future<void> addProduct(String productprice, String phone, String user_id, String categoryId, String subcategoryId,String title,String description,)async{

    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }
    _isLoading = true;
    notifyListeners();
    var body = {
      "product_price":  productprice,
      "phone_number": phone,
      "user_d`": user_id,
      "category_id": categoryId,
      "subcategory_id": subcategoryId,
      "product_title": title,
      "product_description": description,
    };
    var response = await http.post(Uri.parse(baseUrl+"api/add-product"),body: body);
    if(response.statusCode == 200){
      print(response.body);
    }else{
      print(response.body);

    }
  }
}