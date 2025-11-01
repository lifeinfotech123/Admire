import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:olx_india/Utils/utils.dart';
import 'package:olx_india/components/carousalImagesWidget.dart';
import 'package:olx_india/model/carousal_images_model.dart';
import 'package:olx_india/model/filter/filter_product_data.dart';
import 'package:olx_india/model/get_notification_model.dart';
import 'package:olx_india/model/report_model.dart';
import 'package:olx_india/model/transiton_history_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import '../model/get_messages_model.dart';
import '../model/faqs_model.dart';
import '../model/get_my_ads_model.dart';
import '../model/get_plan_model.dart';
import '../model/my_reviews_model.dart';
import '../model/polici_model.dart';
import '../model/refund_policy_model.dart';
import '../model/review_model.dart';
import '../model/state_city/city_model.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import '../model/state_city/select_state_model.dart';
import '../model/user_detail_model.dart';
import '../view/dashboard/bottom_navigation_bar.dart';
import '../view/dashboard/chat_list_screen.dart';

class ApiProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final Map<String, String> headers = {
    'Authorization': 'LIFE9090#',
    'Content-Type': 'application/json',
  };

  Future<String?> _getBaseUrl() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('base_url');
  }

  SelectStateModel? _selectStateModel;
  SelectStateModel? get selectStateModel => _selectStateModel;

  Future<void> getStates() async {
    _isLoading = true;
    notifyListeners();

    final Map<String, String> headers = {
      'Authorization': 'LIFE9090#',
      'Content-Type': 'application/json',
    };

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    try {
      var response = await http.get(
        Uri.parse('$baseUrl/api/get-state'),
        headers: headers,
      );

      _isLoading = false;

      if (response.statusCode == 200) {
        print("Response: ${response.body}");
        _selectStateModel =
            SelectStateModel.fromJson(jsonDecode(response.body));
        notifyListeners(); // ✅ UI updates when data changes
        print(response.body.toString());
      } else {

        print("Error: ${response.body}");
        notifyListeners();
      }
    } catch (e) {
      _isLoading = false;
      print("Exception: $e");
      notifyListeners();
    }
  }

  CityLocationModel? _cityLocationModel;

  CityLocationModel? get cityLocationModel => _cityLocationModel;

  Future<void> getCity(String stateCityID) async {
    _isLoading = true;
    notifyListeners();

    final Map<String, String> headers = {
      'Authorization': 'LIFE9090#',
      'Content-Type': 'application/json',
    };

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    print("Fetching cities for state ID: $stateCityID");
    print("Request URL: $baseUrl/api/get-city?state_id=$stateCityID");

    try {
      var response = await http.get(
        Uri.parse('$baseUrl/api/get-city?state_id=$stateCityID'),
        headers: headers,
      );

      _isLoading = false;

      print("City API response status: ${response.statusCode}");
      print("City API response body: ${response.body}");

      if (response.statusCode == 200) {
        _cityLocationModel =
            CityLocationModel.fromJson(jsonDecode(response.body));
        print(
            "Parsed cities count: ${_cityLocationModel?.cities?.length ?? 0}");
      } else {
        print("Error fetching cities: ${response.body}");
      }
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      print("Exception in getCity: $e");
      notifyListeners();
    }
  }

  GetPlanModel? _getPlanModel;

  GetPlanModel? get getPlanModel => _getPlanModel;

  Future<void> getPlan() async {
    _isLoading = true;
    notifyListeners();

    final Map<String, String> headers = {
      'Authorization': 'LIFE9090#',
      'Content-Type': 'application/json',
    };

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');

    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      var response = await http.get(
        Uri.parse('$baseUrl/api/get-plan'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        _getPlanModel = GetPlanModel.fromJson(jsonDecode(response.body));
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  GetMyAdsModel? _getMyAdsModel;

  GetMyAdsModel? get getMyAdsModel => _getMyAdsModel;
  Future<void> getMyAds() async {
    print('is he getting hit');
    final Map<String, String> _headers = {
      'Authorization': 'LIFE9090#',
      'Content-Type': 'application/json',
    };

    _isLoading = true;
    notifyListeners(); // Notify UI to show loading indicator

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    var userId = prefs.get('user_id');
    var url = '$baseUrl/api/my-ads?user_id=$userId';
    print("Fetching Ads from: $url");
    print(url);

    try {
      var response = await http.get(Uri.parse(url), headers: _headers);

      if (response.statusCode == 200) {
        print("Response: ${response.body}");
        _getMyAdsModel = GetMyAdsModel.fromJson(jsonDecode(response.body));
      } else {
        print("Error Response: ${response.body}");
      }
    } catch (e) {
      print("Error: $e");
    }
    _isLoading = false;
    notifyListeners(); // Notify UI to update with new data
  }

  List<ChatProfile> _chatProfiles = [];

  List<ChatProfile> get chatProfiles => _chatProfiles;

  Future<void> fetchChatProfiles() async {
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    var userId = prefs.get('user_id');

    if (baseUrl == null || userId == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    String url = '$baseUrl/api/chat-profiles?user_id=$userId';
    print("Fetching Chat Profiles from: $url");

    try {
      final response = await http.get(Uri.parse(url), headers: {
        'Authorization': 'LIFE9090#',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _chatProfiles = (data['profiles'] as List)
            .map((json) => ChatProfile.fromJson(json))
            .toList();
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  List<Message> _messages = [];
  List<Message> get messages => _messages;
  // Fetch Messages API
  Future<void> fetchMessages(String receiverId) async {
    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userId = prefs.getInt('user_id')?.toString() ?? '';

    String url =
        "$baseUrl/api/get-messages?receiver_id=$receiverId&sender_id=$userId";
    print("Fetching Messages from: $url");
print("send message url"+url);
    try {
      final response = await http.get(Uri.parse(url), headers: {
        'Authorization': 'LIFE9090#',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['messages'] != null && data['messages'] is List) {
          _messages = (data['messages'] as List).map((json) => Message.fromJson(json)).toList();
        } else {
          _messages = [];
        }
      } else {
        print("Error: ${response.body}");
        _messages = [];
      }
    } catch (e) {
      print("Exception: $e");
      _messages = [];
    }

    print("Messages loaded: ${_messages.length}");
    _isLoading = false;
    notifyListeners();
  }
  Future<void> sendMessage(String senderId, String receiverId, String message) async {
    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }
    String url = "$baseUrl/api/send-message";
    print("Sending message: $message");

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userId = prefs.getInt('user_id')?.toString() ?? '';
    var body = {
      "receiver_id": receiverId,
      "sender_id": userId,
      "message": message,
    };
    print(body);
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'LIFE9090#',
        },

        body: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        print("Message Sent: ${responseData['message']}");

        // **Fetch updated messages to prevent index issues**
        await fetchMessages(receiverId);
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    }
  }


  GetReportModel? _getReportModel;
  GetReportModel? get getReportModel => _getReportModel;
  Future<void> fetchReportReasons() async {
    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }
    _isLoading = true;
    notifyListeners();

    var url = '$baseUrl/api/get-report-reasons';
    final Map<String, String> headers = {
      'Authorization': 'LIFE9090#',
      'Content-Type': 'application/json',
    };
    try {
      final response = await http.get(Uri.parse(url),
        headers: headers,
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _getReportModel = GetReportModel.fromJson(data);
        print("Report Reasons fetched successfully");
      } else {
        print("Failed to fetch report reasons: ${response.statusCode}");
      }
    } catch (error) {
      print("Error fetching report reasons: $error");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendReport(BuildContext context, String productId, String reportReasonId) async {
    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final Map<String, String> headers = {
      'Authorization': 'LIFE9090#',
      // 'Content-Type': 'application/json',
    };
    var url = '$baseUrl/api/send-report';
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var userId = prefs.get('user_id');
    var body = {
      'product_id': productId.toString(),
      'report_reason_id': reportReasonId.toString(),
      'user_id': userId.toString(),
    };
    print(body);
    try {
      final response = await http.post(
        Uri.parse(url),
        body: body,
        headers: headers,
      );

      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        print("Report sent successfully");
        Utils.showSuccessSnackBar(context: context, message: "Report Submited");
      } else {
        print("Report sending failed: ${data['message']}");
      }
    } catch (error) {
      print("Error sending report: $error");
    }
  }


  FilterProductData? _filterProductData;
  FilterProductData? get filterProductData => _filterProductData;

  Future<void> filterProduct({
    required int minPrice,
    required int maxPrice,
    required String keyword,
    required int categoryId,
    required int stateId,
    required int cityId,
  }) async {
    _isLoading = true;
    notifyListeners();

    final Map<String, String> headers = {
      'Authorization': 'LIFE9090#',
      'Content-Type': 'application/json',
    };

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }

    final url = Uri.parse('$baseUrl/api/filter-products?min_price=$minPrice&max_price=$maxPrice&keyword=$keyword&categories=$categoryId&states=$stateId&cities=$cityId');

    try {
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _filterProductData = FilterProductData.fromJson(data);
        print("Filter Product Data fetched successfully");
      } else {
        print("Failed to fetch filter product data: ${response.statusCode}");
      }
    } catch (error) {
      print("Error fetching filter product data: $error");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  // bool _isLoading = false;
  List<Review> _reviews = [];

  // bool get isLoading => _isLoading;
  List<Review> get reviews => _reviews;



  Future<void> sendReview({
    required int productId,
    required String review,
    required double rating,
  }) async {
    _isLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userId = prefs.getInt('user_id')?.toString() ?? '';
    final url = Uri.parse('https://admire.net.in/api/send-review');
    var body = jsonEncode({
      'product_id': productId.toString(),
      'user_id': userId.toString(),
      'review': review,
      'rating': rating.toString(),

    });
    print(body);

    try {
      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.body.toString());
        await fetchReviews(productId: productId);
      } else {
        print(response.body.toString());
        throw Exception('Failed to submit review');
      }
    } catch (e) {
      print("$e");
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchReviews({required int productId}) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse('https://admire.net.in/api/get-reviews?product_id=$productId');

    try {
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          _reviews = (data['reviews'] as List)
              .map((review) => Review.fromJson(review))
              .toList();
print(response.body.toString());
        } else {
          throw Exception('Failed to load reviews');
        }
        print(response.body.toString());
      } else {
        print(response.body.toString());
        throw Exception('Failed to load reviews');
      }
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  GetNotificationModel? _getNotificationModel;
  GetNotificationModel? get getNotificationModel => _getNotificationModel;
  Future<void>getNotification()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      print("Base URL not found");
      return;
    }
    final url = Uri.parse('$baseUrl/api/get-notifications?user_id=${prefs.get('user_id')}');

    var response = await http.get(url, headers: headers,);
    if(response.statusCode == 200){
      _getNotificationModel = GetNotificationModel.fromJson(jsonDecode(response.body));
    }else{
      print("Error: ${response.body}");
    }
  }

  TransitionHistoryModel? _transitionHistoryModel;
  TransitionHistoryModel? get transitionHistoryModel => _transitionHistoryModel;

  Future<void> transitionHistory() async {
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    final url = Uri.parse('$baseUrl/api/get-transaction?user_id=${prefs.get('user_id')}');
    var response = await http.get(url, headers: headers);
    if (response.statusCode == 200) {
      _transitionHistoryModel = TransitionHistoryModel.fromJson(jsonDecode(response.body));
    } else {
      print("Error: ${response.body}");
    }

    _isLoading = false;
    notifyListeners();
  }


  MyReviewsModel? _myReviewsModel;
  MyReviewsModel? get myReviewsModel => _myReviewsModel;
  Future<void> getMyReviews() async {
    _isLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();}

    final url = Uri.parse('$baseUrl/api/get-user-all-reviews?user_id=${prefs.get('user_id')}');
    var response = await http.get(url, headers: headers);
    if (response.statusCode == 200) {
      _myReviewsModel = MyReviewsModel.fromJson(jsonDecode(response.body));
    } else {
      print("Error: ${response.body}");
    }
    _isLoading = false;
    notifyListeners();


  }

  FAQsModel? _faqsModel;
  FAQsModel? get faqsModel => _faqsModel;
  Future<void> getFAQs() async {
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    final url = Uri.parse('$baseUrl/api/get-faqs');
    var response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      _faqsModel = FAQsModel.fromJson(jsonDecode(response.body));
    } else {
      print("Error: ${response.body}");
    }

    _isLoading = false;
    notifyListeners();
  }



  PolicyModel? _terms;
  PolicyModel? _privacy;
  // bool _isLoading = false;

  PolicyModel? get terms => _terms;
  PolicyModel? get privacy => _privacy;
  // bool get isLoading => _isLoading;

  Future<void> fetchTermsAndConditions() async {
    _isLoading = true;
    notifyListeners();

    final response = await http.get(Uri.parse('https://admire.net.in/api/get-terms-and-conditions'),headers: headers);
    if (response.statusCode == 200) {
      print(response.body.toString());
      final jsonData = jsonDecode(response.body);
      _terms = PolicyModel.fromJson(jsonData, 'terms_and_conditions');
    }else{
      print('erre');
      print(response.body);
    }

    _isLoading = false;
    notifyListeners();
  }

  String _privacyTitle = '';
  String _privacyDescription = '';

  // bool get isLoading => _isLoading;
  String get privacyTitle => _privacyTitle;
  String get privacyDescription => _privacyDescription;

  Future<void> fetchPrivacyPolicy() async {
    _isLoading = true;
    notifyListeners();

    final response = await http.get(Uri.parse('https://admire.net.in/api/get-privacy-polices'),headers: headers);
    if (response.statusCode == 200) {
      print(response.body);
      final jsonData = json.decode(response.body);
      final data = jsonData['privacy_polices'];
      _privacyTitle = data['title'];
      _privacyDescription = data['description'];
    }else{
      print(response.body);
      print("ero");
    }

    _isLoading = false;
    notifyListeners();
  }

  UserDetailsModel? _userDetailsModel;
  UserDetailsModel? get userDetailsModel => _userDetailsModel;
  Future<void> userDetails() async {
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    final userId = prefs.get('user_id');
    final url = Uri.parse('$baseUrl/api/get-user-detail?user_id=$userId');

    try {
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        _userDetailsModel = UserDetailsModel.fromJson(jsonDecode(response.body));
      } else {
        print("Error:::::::::::: ${response.body}");
      }
    } catch (e) {
      print("Exception in userDetails: $e");
    } finally {
      _isLoading = false;
      notifyListeners(); // Always notify at end
    }
  }

  CarousalImagesModel? _carousalModel;
  CarousalImagesModel? get carousalModel => _carousalModel;
  Future<void> getCarousalImages() async {
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');

    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    final url = Uri.parse('$baseUrl/api/get-slides');
    var response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      _carousalModel = CarousalImagesModel.fromJson(jsonDecode(response.body));
    } else {
      print("Error loading slides: ${response.body}");
    }

    _isLoading = false;
    notifyListeners();
  }


  Future<void> contactUs({
    required String name,
    required String email,
    required String subject,
    required String message,
    required BuildContext scaffoldContext,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final url = Uri.parse('https://admire.net.in/api/contact-us');
      final response = await http.post(
        url,
        body: {
          'name': name,
          'email': email,
          'subject': subject,
          'message': message,
        },
        headers: {
          'Authorization': 'LIFE9090#',
        },
      );

      _isLoading = false;
      notifyListeners();

      final data = json.decode(response.body);
      print(response.body);
      ScaffoldMessenger.of(scaffoldContext).showSnackBar(
        SnackBar(content: Text(data['message'] ?? 'Done')),
      );
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(scaffoldContext).showSnackBar(
        SnackBar(content: Text('Something went wrong: $e')),
      );
    }
  }



  RefundPolicyModel? _refundPolicyModel;
  RefundPolicyModel? get refundPolicyModel => _refundPolicyModel;
  Future<void> refundPolicy() async {
    print('object');
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');

    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    // Fix baseUrl formatting
    if (baseUrl.endsWith('/')) {
      baseUrl = baseUrl.substring(0, baseUrl.length - 1);
    }

    final url = Uri.parse('$baseUrl/api/get-refund-policy');

    try {
      final response = await http.get(url, headers: {
        'Authorization': 'LIFE9090#',
      });

      if (response.statusCode == 200) {
        print('Response Code: ${response.statusCode}');
        print('Response Body: ${response.body}');

        _refundPolicyModel = RefundPolicyModel.fromJson(jsonDecode(response.body));
      } else {
        print('Response Code: ${response.statusCode}');
        print('Response Body: ${response.body}');

       
      }
    } catch (e) {
      print('Exception: $e');
    }

    _isLoading = false;
    notifyListeners();
  }


  Future<void> updateUserProfile(String name, String no, String address, File? imageFile) async {
    _isLoading = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('base_url');
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    final url = Uri.parse('$baseUrl/api/update-user-profile');

    var request = http.MultipartRequest('POST', url);
    request.headers['Authorization'] = 'LIFE9090#';

    request.fields['user_id'] = prefs.get('user_id').toString();
    request.fields['name'] = name;
    request.fields['mobile_number'] = no;
    request.fields['address'] = address;

    if (imageFile != null) {
      request.files.add(await http.MultipartFile.fromPath('new_user_image', imageFile.path));
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    _isLoading = false;
    notifyListeners();

    if (response.statusCode == 200) {
      print('Profile updated: ${response.body}');
      Get.to(() => AppBottomNavigationBar());
    } else {
      print('Error: ${response.body}');
    }
  }



}






class Message {
  final int id;
  final String senderId;
  final String receiverId;
  final String message;
  final String isRead;
  final String createdAt;
  final String updatedAt;

  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.message,
    required this.isRead,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      senderId: json['sender_id'].toString(), // Ensure it's a string
      receiverId: json['receiver_id'].toString(), // Ensure it's a string
      message: json['message'],
      isRead: json['is_read'].toString(), // Ensure it's a string
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
