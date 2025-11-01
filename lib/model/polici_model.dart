import 'package:html/parser.dart';

class PolicyModel {
  final String title;
  final String description;

  PolicyModel({required this.title, required this.description});

  factory PolicyModel.fromJson(Map<String, dynamic> json, String key) {
    return PolicyModel(
      title: json[key]['title'] ?? '',
      description: _parseHtmlString(json[key]['description'] ?? ''),
    );
  }

  static String _parseHtmlString(String htmlString) {
    final document = parse(htmlString);
    return parse(document.body?.text ?? "").documentElement?.text ?? '';
  }
}