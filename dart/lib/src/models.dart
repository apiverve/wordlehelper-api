/// Response models for the Wordle Helper API.

/// API Response wrapper.
class WordlehelperResponse {
  final String status;
  final dynamic error;
  final WordlehelperData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordlehelperResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordlehelperResponse.fromJson(Map<String, dynamic> json) => WordlehelperResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordlehelperData.fromJson(json['data']) : null,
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

/// Response data for the Wordle Helper API.

class WordlehelperData {
  num? matchCount;
  List<String>? suggestions;
  WordlehelperDataFilters? filters;
  String? pattern;

  WordlehelperData({
    this.matchCount,
    this.suggestions,
    this.filters,
    this.pattern,
  });

  factory WordlehelperData.fromJson(Map<String, dynamic> json) => WordlehelperData(
      matchCount: json['matchCount'],
      suggestions: (json['suggestions'] as List?)?.cast<String>(),
      filters: json['filters'] != null ? WordlehelperDataFilters.fromJson(json['filters']) : null,
      pattern: json['pattern'],
    );
}

class WordlehelperDataFilters {
  Map<String, String>? green;
  List<String>? yellow;
  List<String>? gray;

  WordlehelperDataFilters({
    this.green,
    this.yellow,
    this.gray,
  });

  factory WordlehelperDataFilters.fromJson(Map<String, dynamic> json) => WordlehelperDataFilters(
      green: json['green'] == null ? null : (json['green'] as Map).map((k0, e0) => MapEntry(k0 as String, e0 as String)),
      yellow: (json['yellow'] as List?)?.cast<String>(),
      gray: (json['gray'] as List?)?.cast<String>(),
    );
}

class WordlehelperRequest {
  String? green;
  String? yellow;
  String? gray;
  String? pattern;
  int? limit;

  WordlehelperRequest({
    this.green,
    this.yellow,
    this.gray,
    this.pattern,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (green != null) 'green': green,
      if (yellow != null) 'yellow': yellow,
      if (gray != null) 'gray': gray,
      if (pattern != null) 'pattern': pattern,
      if (limit != null) 'limit': limit,
    };
}
