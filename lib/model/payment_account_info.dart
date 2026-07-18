class AccountInfo {
  final String appId;
  final String secretKey;
  bool buildMode = false;

  AccountInfo({required this.appId, required this.secretKey});

  // Convert a User instance to a JSON object
  Map<String, dynamic> toJson() {
    return {'appId': appId, 'secretKey': secretKey, 'buildMode': buildMode};
  }

  // Convert a JSON object to a User instance
  factory AccountInfo.fromJson(Map<String, dynamic> json) {
    return AccountInfo(appId: json['appId'], secretKey: json['secretKey']);
  }
}
