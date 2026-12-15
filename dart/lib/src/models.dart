/// Response models for the Random Hobby Generator API.

/// API Response wrapper.
class HobbygeneratorResponse {
  final String status;
  final dynamic error;
  final HobbygeneratorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  HobbygeneratorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory HobbygeneratorResponse.fromJson(Map<String, dynamic> json) => HobbygeneratorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? HobbygeneratorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Random Hobby Generator API.

class HobbygeneratorData {
  String? category;
  num? count;
  List<HobbygeneratorDataHobbiesItem>? hobbies;

  HobbygeneratorData({
    this.category,
    this.count,
    this.hobbies,
  });

  factory HobbygeneratorData.fromJson(Map<String, dynamic> json) => HobbygeneratorData(
      category: json['category'],
      count: json['count'],
      hobbies: (json['hobbies'] as List?)?.map((e) => HobbygeneratorDataHobbiesItem.fromJson(e)).toList(),
    );
}

class HobbygeneratorDataHobbiesItem {
  String? id;
  String? name;
  String? category;
  String? description;
  String? setting;
  String? cost;
  String? social;
  String? difficulty;

  HobbygeneratorDataHobbiesItem({
    this.id,
    this.name,
    this.category,
    this.description,
    this.setting,
    this.cost,
    this.social,
    this.difficulty,
  });

  factory HobbygeneratorDataHobbiesItem.fromJson(Map<String, dynamic> json) => HobbygeneratorDataHobbiesItem(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      description: json['description'],
      setting: json['setting'],
      cost: json['cost'],
      social: json['social'],
      difficulty: json['difficulty'],
    );
}

class HobbygeneratorRequest {
  String? category;
  int? count;

  HobbygeneratorRequest({
    this.category,
    this.count,
  });

  Map<String, dynamic> toJson() => {
      if (category != null) 'category': category,
      if (count != null) 'count': count,
    };
}
