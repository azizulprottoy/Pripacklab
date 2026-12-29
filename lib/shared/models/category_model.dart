import '../../core/utils/image_url.dart';

class CategoryModel {
  final String id;
  final String catname;
  final String catnameBn;
  final String pagecover;
  final String homepic;

  CategoryModel({
    required this.id,
    required this.catname,
    this.catnameBn = '',
    this.pagecover = '',
    this.homepic = '',
  });

  /// Backend's /getcat never sends `iconpic` — mirror reacttemplate's
  /// `homepic || pagecover` fallback for the home category grid icon.
  String get iconUrl => resolveImageUrl(homepic.isNotEmpty ? homepic : pagecover);
  String get coverUrl => resolveImageUrl(pagecover);

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        id: json['_id'] ?? '',
        catname: json['catname'] ?? '',
        catnameBn: json['catnameBn']?.toString() ?? '',
        pagecover: json['pagecover'] ?? '',
        homepic: json['homepic'] ?? '',
      );
}
