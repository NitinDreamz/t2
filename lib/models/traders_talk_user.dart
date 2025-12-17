class TradersTalkUser {
  final int memberId;
  final String? mobileNo;
  final String? fullName;
  final String? mood;
  final String? displayName;
  final DateTime? birthDate;
  final String? address;
  final String? city;
  final String? stateName;
  final String? languages;
  final String? profilePicture;
  final num? balanceMinutes;
  final num? balanceAmount;

  TradersTalkUser({
    required this.memberId,
    this.mobileNo,
    this.fullName,
    this.mood,
    this.displayName,
    this.birthDate,
    this.address,
    this.city,
    this.stateName,
    this.languages,
    this.profilePicture,
    this.balanceMinutes,
    this.balanceAmount,
  });

  factory TradersTalkUser.fromJson(Map<String, dynamic> json) {
    return TradersTalkUser(
      memberId: json["memberId"],
      mobileNo: json["mobileNo"],
      fullName: json["fullName"],
      mood: json["mood"] ?? '',
      displayName: json["displayName"],
      birthDate: json["birthDate"] != null
          ? DateTime.tryParse(json["birthDate"])
          : DateTime.now(),
      address: json["address"],
      city: json["city"],
      stateName: json["stateName"],
      languages: json["languages"] ?? '',
      profilePicture: json["profilePicture"] ?? '',
      balanceMinutes: json["balanceMinutes"] ?? 0,
      balanceAmount: json["balanceAmount"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "memberId": memberId,
      "mobileNo": mobileNo,
      "fullName": fullName,
      "mood": mood,
      "displayName": displayName,
      "birthDate": birthDate?.toIso8601String(),
      "address": address,
      "city": city,
      "stateName": stateName,
      "languages": languages,
      "profilePicture": profilePicture,
      "balanceMinutes": balanceMinutes,
      "balanceAmount": balanceAmount,
    };
  }
}
