/// Response models for the Spam Detector API.

/// API Response wrapper.
class SpamdetectorResponse {
  final String status;
  final dynamic error;
  final SpamdetectorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SpamdetectorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SpamdetectorResponse.fromJson(Map<String, dynamic> json) => SpamdetectorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SpamdetectorData.fromJson(json['data']) : null,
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

/// Response data for the Spam Detector API.

class SpamdetectorData {
  bool? likelySpam;
  bool? isDisposableEmail;
  bool? isIPBlacklisted;
  SpamdetectorDataIpdetails? ipDetails;
  bool? parsed;

  SpamdetectorData({
    this.likelySpam,
    this.isDisposableEmail,
    this.isIPBlacklisted,
    this.ipDetails,
    this.parsed,
  });

  factory SpamdetectorData.fromJson(Map<String, dynamic> json) => SpamdetectorData(
      likelySpam: json['likelySpam'],
      isDisposableEmail: json['isDisposableEmail'],
      isIPBlacklisted: json['isIPBlacklisted'],
      ipDetails: json['ipDetails'] != null ? SpamdetectorDataIpdetails.fromJson(json['ipDetails']) : null,
      parsed: json['parsed'],
    );
}

class SpamdetectorDataIpdetails {
  String? country;
  String? region;

  SpamdetectorDataIpdetails({
    this.country,
    this.region,
  });

  factory SpamdetectorDataIpdetails.fromJson(Map<String, dynamic> json) => SpamdetectorDataIpdetails(
      country: json['country'],
      region: json['region'],
    );
}

class SpamdetectorRequest {
  String text;
  String? email;
  String? ip;

  SpamdetectorRequest({
    required this.text,
    this.email,
    this.ip,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
      if (email != null) 'email': email,
      if (ip != null) 'ip': ip,
    };
}
