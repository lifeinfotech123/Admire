import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:olx_india/Utils/utils.dart';
import 'package:olx_india/model/get_all_product_model.dart';
import 'package:olx_india/model/product_by_category_Id.dart';
import 'package:olx_india/model/product_detail_model.dart';
import 'package:olx_india/view/category/add_product_screen.dart';
import 'package:olx_india/view/category/sub_category_fields_screen.dart';
import 'package:olx_india/view/dashboard/bottom_navigation_bar.dart';
import 'package:olx_india/view/dashboard/my_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart'as http;
import '../../model/category_model/category_model.dart';
import '../../model/category_model/get_custom_field_subcategory.dart';
import '../../model/category_model/sub_category_model.dart';


class CategoryProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Categories> _categories = [];
  List<Categories> get categories => _categories;

  List<SubCategories> _subCategories = [];
  List<SubCategories> get subCategories => _subCategories;

  final Map<String, String> headers = {
    'Authorization': 'LIFE9090#',
    'Content-Type': 'application/json',
  };

  Future<String?> _getBaseUrl() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('base_url');
  }

  /// Fetch Main Categories
  Future<void> fetchCategories() async {
    _isLoading = true;
    notifyListeners();

    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final url = '$baseUrl/api/get-category';

    try {
      var response = await http.get(Uri.parse(url), headers: headers);
      if (response.statusCode == 200) {
        // print(""+response.body.toString());
        var jsonData = json.decode(response.body);

        if (jsonData['categories'] != null) {
          _categories = (jsonData['categories'] as List)
              .map((item) => Categories.fromJson(item))
              .toList();
        }
      } else {
        print("Error fetching categories: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Fetch Subcategories
  Future<void> fetchSubCategories(String categoryId) async {
    _isLoading = true;
    notifyListeners();

    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final url = '$baseUrl/api/get-subcategory?category_id=$categoryId';

    try {
      var response = await http.get(Uri.parse(url), headers: headers);
      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        if (jsonData['sub_categories'] != null) {
          _subCategories = (jsonData['sub_categories'] as List)
              .map((item) => SubCategories.fromJson(item))
              .toList();
        }
      } else {
        print("Error fetching subcategories: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  GetAllProduct? _getAllProduct;
  GetAllProduct? get getAllProduct => _getAllProduct;
  Future<void> fetchAllProduct() async {
    _isLoading = true;
    notifyListeners();

    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final url = '$baseUrl/api/get-products';
    var response = await http.get(Uri.parse(url), headers: headers);

    if (response.statusCode == 200) {
      print("new porduct"+response.body.toString());
      var jsonData = json.decode(response.body);
      _getAllProduct = GetAllProduct.fromJson(jsonData);
    } else {
      print("Error fetching products: ${response.body}");
    }

    _isLoading = false;
    notifyListeners();
  }


  ProductDetailsModel? _productDetailsModel;
  ProductDetailsModel? get productDetailsModel => _productDetailsModel;
  Future<void> fetchProductDetails(String productId) async {
    _isLoading = true;
    notifyListeners();
    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final url = '$baseUrl/api/get-product-detail?product_id=$productId';
    var response = await http.get(Uri.parse(url), headers: headers);

    if (response.statusCode == 200) {
      print("new porduct"+response.body.toString());
      var jsonData = json.decode(response.body);
      _productDetailsModel = ProductDetailsModel.fromJson(jsonData);
    } else {
      print("Error fetching products: ${response.body}");
    }

    _isLoading = false;
    notifyListeners();

  }

  ProductByCategoryIDModel? _productByCategoryIDModel;
  ProductByCategoryIDModel? get productByCategoryIDModel => _productByCategoryIDModel;
  Future<void> fetchProductByCategoryId(String categoryId) async {
    _isLoading = true;
    notifyListeners();

    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final url = '$baseUrl/api/get-products-on-category?category_id=$categoryId';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);

      if (response.statusCode == 200) {
        print("new product::" + response.body.toString());
        final jsonData = json.decode(response.body);
        _productByCategoryIDModel = ProductByCategoryIDModel.fromJson(jsonData);
      } else {
        print("Error: ${response.statusCode}");
        _productByCategoryIDModel = null; // clear if error
      }
    } catch (e) {
      print("Exception occurred: $e");
      _productByCategoryIDModel = null;
    }

    _isLoading = false;
    notifyListeners();
  }



  String _selectedDropdownValue = '';
  Map<String, bool> _checkboxValues = {};
  String _selectedRadioValue = '';

  // Getters
  String get selectedDropdownValue => _selectedDropdownValue;
  Map<String, bool> get checkboxValues => _checkboxValues;
  String get selectedRadioValue => _selectedRadioValue;

  // Setters
  void setDropdownValue(String value) {
    _selectedDropdownValue = value;
    notifyListeners();
  }

  void toggleCheckbox(String key) {
    _checkboxValues[key] = !_checkboxValues[key]!;
    notifyListeners();
  }

  void setRadioValue(String value) {
    _selectedRadioValue = value;
    notifyListeners();
  }

  File? _thumbnailImage;
  List<File> _otherImages = [];

  File? get thumbnailImage => _thumbnailImage;
  List<File> get otherImages => _otherImages;

  Future<void> pickThumbnailImage() async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      _thumbnailImage = File(pickedFile.path);
      notifyListeners();
    }
  }

  Future<void> pickOtherImages() async {
    final pickedFiles =
    await ImagePicker().pickMultiImage(); // Pick multiple images
    if (pickedFiles.isNotEmpty) {
      _otherImages = pickedFiles.map((e) => File(e.path)).toList();
      notifyListeners();
    }
  }

  Future<void> addProduct(
      BuildContext context,
      String name,
      String amount,
      String number,
      String category,
      String subCategoryID,
      String description,
      String? stateId,
      String? cityId,
      String? youTubeLink,
      ) async {
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? userId = prefs.getInt('user_id');

    String baseUrl = "https://admire.net.in";
    final url = Uri.parse('$baseUrl/api/add-product');

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({'Authorization': 'LIFE9090#'});

    request.fields['product_title'] = name;
    request.fields['product_price'] = amount;
    request.fields['phone_number'] = number;
    request.fields['user_id'] = userId.toString();
    request.fields['category_id'] = category;
    request.fields['sub_category_id'] = subCategoryID;
    request.fields['product_description'] = description;
    request.fields['you_tube_link'] = youTubeLink!;

    if (stateId != null) request.fields['state_id'] = stateId;
    if (cityId != null) request.fields['city_id'] = cityId;

    if (_thumbnailImage != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'thumbnail_image',
        _thumbnailImage!.path,
      ));
    }

    for (int i = 0; i < _otherImages.length; i++) {
      request.files.add(await http.MultipartFile.fromPath(
        'other_images[$i]',
        _otherImages[i].path,
      ));
    }

    try {
      var response = await request.send();
      String responseBody = await response.stream.bytesToString();

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: $responseBody");

      final data = json.decode(responseBody);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data["status"] == "success") {
          String productId = data["product_id"];
          String categoryId = data["sub_category_id"];
          await prefs.setString('product_id', productId);

          Utils.showSuccessSnackBar(
            context: context,
            message: data["message"] ?? "Product added successfully",
          );

          Get.to(SubCategoryFieldsScreen(
            categoryId: categoryId,
            subCategoryId: productId,
          ));
        } else {
          Utils.showErrorSnackBar(
            context: context,
            message: data["message"] ?? "Failed to add product",
          );
        }
      } else {
        Utils.showErrorSnackBar(
          context: context,
          message: data["message"] ?? "Error: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Exception occurred: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Network error: ${e.toString()}"),
            backgroundColor: Colors.red
        ),
      );
    }

    _isLoading = false;
    notifyListeners();
  }





  GetCustomFieldSubCategory? _customFieldSubCategory;
  GetCustomFieldSubCategory? get customFieldSubCategory => _customFieldSubCategory;
  Future<void> fetchCustomFieldSubCategory(String subCategoryId) async {
    print("Fetching custom field sub category");
    _isLoading = true;
    notifyListeners();

    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final url = '$baseUrl/api/get-custom-field?sub_category_id=$subCategoryId';
    print("API URL: $url");

    try {
      var res = await http.get(Uri.parse(url), headers: headers);
      if (res.statusCode == 200) {
        print("API Response: ${res.body}");
        var jsonData = json.decode(res.body);
        _customFieldSubCategory = GetCustomFieldSubCategory.fromJson(jsonData);

        // Initialize checkbox values
        _checkboxValues.clear();
        _customFieldSubCategory?.customFields?.forEach((field) {
          if (field.customFieldType == 'checkbox') {
            for (var value in field.customFieldValues ?? []) {
              _checkboxValues[value] = false;
            }
          }
        });

      } else {
        print("Error fetching custom field: ${res.body}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addCustomFieldPostData(BuildContext context, List<Map<String, dynamic>> customFields, String productId) async {
    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    _isLoading = true;
    notifyListeners();

    Uri url = Uri.parse('$baseUrl/api/add-custom-fileds');

    SharedPreferences prefs = await SharedPreferences.getInstance();
    var storedProductId = prefs.getString("product_id") ?? productId;

    var allFields = _customFieldSubCategory?.customFields ?? [];

    // Mapping field_id to custom_field_id
    Map<int, String> fieldIdToCustomFieldId = {
      for (var field in allFields)
        if (field.id != null && field.customFieldId != null)
          field.id!: field.customFieldId!
    };

    // Convert to requested format - CHANGED FROM LIST TO MAP
    Map<String, String> customFieldsMap = {};
    for (var field in customFields) {
      if (fieldIdToCustomFieldId.containsKey(field['field_id'])) {
        String customFieldId = fieldIdToCustomFieldId[field['field_id']]!;
        customFieldsMap["$customFieldId"] = field['field_value'].toString();
      }
    }

    // Final request body
    Map<String, dynamic> requestBody = {
      "product_id": storedProductId,
      "custom_fields": customFieldsMap // Now a Map instead of List
    };

    print("Request URL: $url");
    print("Request Body: ${jsonEncode(requestBody)}");

    try {
      final response = await http.post(
        url,
        body: jsonEncode(requestBody),
        headers: {
          'Authorization': 'LIFE9090#',
          'Content-Type': 'application/json',
        },
      );

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Success: ${response.body}");
        Utils.showSuccessSnackBar(context: context, message: "Custom fields added successfully!");
      } else {
        print("Error: ${response.statusCode} - ${response.body}");
        Utils.showErrorSnackBar(context: context, message: "Failed to add custom fields");
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print("Request failed: $e");
      Utils.showErrorSnackBar(context: context, message: "Something went wrong.");
    }
  }











  Future<bool> deleteProduct(BuildContext context, String productId) async {
    _isLoading = true;
    notifyListeners();

    try {
      String? baseUrl = await _getBaseUrl();
      if (baseUrl == null) throw Exception("Base URL not found");

      final response = await http.get(
        Uri.parse('$baseUrl/api/delete-product?product_id=$productId'),
        headers: headers,
      );

      _isLoading = false;
      notifyListeners();

      final data = json.decode(response.body);
      if (response.statusCode == 200 && data['status'] == 'success') {
        Utils.showSuccessSnackBar(context:context, message: "Product deleted successfully",);
        print(response.body.toString());
        return true;
      } else {
        print(response.body.toString());
        throw Exception(data['message']);
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Update User Product Basic Details
  Future<bool> updateProductDetails({
    required String productId,
    required double productPrice,
    required String phoneNumber,
    required String categoryId,
    required String subCategoryId,
    required String productTitle,
    required String productDescription,
    required int stateId,
    required int cityId,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String userId = prefs.getInt('user_id')?.toString() ?? '';
      String? baseUrl = await _getBaseUrl();
      if (baseUrl == null) throw Exception("Base URL not found");

      var url = Uri.parse('$baseUrl/api/save-edit-item-basic-detail');
      var request = http.MultipartRequest('POST', url);

      request.headers['Authorization'] = 'LIFE9090#';

      request.fields.addAll({
        "product_price": productPrice.toString(),
        "phone_number": phoneNumber,
        "user_id": userId,
        "category_id": categoryId,
        "sub_category_id": subCategoryId,
        "product_title": productTitle,
        "product_description": productDescription,
        "state_id": stateId.toString(),
        "city_id": cityId.toString(),
        "product_id": productId,
      });

      // Thumbnail image
      if (_thumbnailImage != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'thumbnail_image',
          _thumbnailImage!.path,
        ));
      }

      // Other images
      for (int i = 0; i < _otherImages.length; i++) {
        request.files.add(await http.MultipartFile.fromPath(
          'other_images[$i]',
          _otherImages[i].path,
        ));
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Upload Success: ${response.body}");
        return true;
      } else {
        print("Upload Failed: ${response.body}");
        return false;
      }
    } catch (e) {
      print("Upload Error: $e");
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }


  Future<void> updateCustomFieldPostData(BuildContext context, List<Map<String, dynamic>> customFields, String productId) async {
    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    _isLoading = true;
    notifyListeners();

    Uri url = Uri.parse('$baseUrl/api/add-custom-fileds');

    SharedPreferences prefs = await SharedPreferences.getInstance();
    var storedProductId = prefs.getString("product_id") ?? productId;

    var allFields = _customFieldSubCategory?.customFields ?? [];

    // Mapping field_id to custom_field_id
    Map<int, String> fieldIdToCustomFieldId = {
      for (var field in allFields)
        if (field.id != null && field.customFieldId != null)
          field.id!: field.customFieldId!
    };

    // Convert to requested format - CHANGED FROM LIST TO MAP
    Map<String, String> customFieldsMap = {};
    for (var field in customFields) {
      if (fieldIdToCustomFieldId.containsKey(field['field_id'])) {
        String customFieldId = fieldIdToCustomFieldId[field['field_id']]!;
        customFieldsMap["$customFieldId"] = field['field_value'].toString();
      }
    }

    // Final request body
    Map<String, dynamic> requestBody = {
      "product_id": storedProductId,
      "custom_fields": customFieldsMap // Now a Map instead of List
    };

    print("Request URL: $url");
    print("Request Body: ${jsonEncode(requestBody)}");

    try {
      final response = await http.post(
        url,
        body: jsonEncode(requestBody),
        headers: {
          'Authorization': 'LIFE9090#',
          'Content-Type': 'application/json',
        },
      );

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Success: ${response.body}");
        Utils.showSuccessSnackBar(context: context, message: "Custom fields added successfully!");
        Get.off(AppBottomNavigationBar());
      } else {
        print("Error: ${response.statusCode} - ${response.body}");
        Utils.showErrorSnackBar(context: context, message: "Failed to add custom fields");
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print("Request failed: $e");
      Utils.showErrorSnackBar(context: context, message: "Something went wrong.");
    }
  }


}








