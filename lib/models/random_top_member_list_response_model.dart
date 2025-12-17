/// result : "Success"
/// message : "Random top 10 members retrieved successfully (excluding specified member)."
/// data : {"memberslists":[{"memberId":10003,"displayName":"bhjm yyu","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/b2735efd-7d9d-4617-815a-d993d6d271c5.png","imageType":"NA","mood":"http://198.38.87.45:509/Mood/1b99d376-44e5-4db1-8e7e-b8331e3c2f07.png","languages":"","stateName":"Goa"},{"memberId":10007,"displayName":"Bhagya","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/fa8ff1e1-4c7a-4439-9f37-de87d36fb831.png","imageType":"NA","mood":"http://198.38.87.45:509/Mood/cc1852ec-9dc4-488d-a80a-fe01b23657ec.png","languages":"","stateName":"Maharashtra"},{"memberId":2,"displayName":"yogesh3213","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/12ed8e81-4614-44dc-9746-132e447aa5ff.png","imageType":"NA","mood":"http://198.38.87.45:509/Mood/adde9067-e5de-4e23-9434-e99b8dcca27d.png","languages":"","stateName":"Maharashtra"},{"memberId":10002,"displayName":"kumar","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/d3560dbe-c84b-4249-b69e-3fbe5ecbeb43..jpg","imageType":"NA","mood":"http://198.38.87.45:509/Mood/9cWw5uyGVZY0gvnOFxkqvWYgGSZClnII3NqI0U2dHRUHNl0CJ7cPwQbf3kEnntkKxyEJIJJt3W2NCmnUzheTYJ2tpwtZ8vZcracLWfLq6H8D+1smG6SBlJqAAAAAElFTkSuQmCC","languages":"","stateName":"Bihar"}]}
library;

class RandomTopMemberListResponseModel {
  RandomTopMemberListResponseModel({
    String? result,
    String? message,
    Data? data,
  }) {
    _result = result;
    _message = message;
    _data = data;
  }

  RandomTopMemberListResponseModel.fromJson(dynamic json) {
    _result = json['result'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  String? _result;
  String? _message;
  Data? _data;

  RandomTopMemberListResponseModel copyWith({
    String? result,
    String? message,
    Data? data,
  }) => RandomTopMemberListResponseModel(
    result: result ?? _result,
    message: message ?? _message,
    data: data ?? _data,
  );

  String? get result => _result;

  String? get message => _message;

  Data? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['result'] = _result;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }
}

/// memberslists : [{"memberId":10003,"displayName":"bhjm yyu","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/b2735efd-7d9d-4617-815a-d993d6d271c5.png","imageType":"NA","mood":"http://198.38.87.45:509/Mood/1b99d376-44e5-4db1-8e7e-b8331e3c2f07.png","languages":"","stateName":"Goa"},{"memberId":10007,"displayName":"Bhagya","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/fa8ff1e1-4c7a-4439-9f37-de87d36fb831.png","imageType":"NA","mood":"http://198.38.87.45:509/Mood/cc1852ec-9dc4-488d-a80a-fe01b23657ec.png","languages":"","stateName":"Maharashtra"},{"memberId":2,"displayName":"yogesh3213","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/12ed8e81-4614-44dc-9746-132e447aa5ff.png","imageType":"NA","mood":"http://198.38.87.45:509/Mood/adde9067-e5de-4e23-9434-e99b8dcca27d.png","languages":"","stateName":"Maharashtra"},{"memberId":10002,"displayName":"kumar","profilePictureBase64":"http://198.38.87.45:509/ProfilePicture/d3560dbe-c84b-4249-b69e-3fbe5ecbeb43..jpg","imageType":"NA","mood":"http://198.38.87.45:509/Mood/9cWw5uyGVZY0gvnOFxkqvWYgGSZClnII3NqI0U2dHRUHNl0CJ7cPwQbf3kEnntkKxyEJIJJt3W2NCmnUzheTYJ2tpwtZ8vZcracLWfLq6H8D+1smG6SBlJqAAAAAElFTkSuQmCC","languages":"","stateName":"Bihar"}]

class Data {
  Data({List<RandomMember>? memberslists}) {
    _memberslists = memberslists;
  }

  Data.fromJson(dynamic json) {
    if (json['memberslists'] != null) {
      _memberslists = [];
      json['memberslists'].forEach((v) {
        _memberslists?.add(RandomMember.fromJson(v));
      });
    }
  }

  List<RandomMember>? _memberslists;

  Data copyWith({List<RandomMember>? memberslists}) =>
      Data(memberslists: memberslists ?? _memberslists);

  List<RandomMember>? get memberslists => _memberslists;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_memberslists != null) {
      map['memberslists'] = _memberslists?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// memberId : 10003
/// displayName : "bhjm yyu"
/// profilePictureBase64 : "http://198.38.87.45:509/ProfilePicture/b2735efd-7d9d-4617-815a-d993d6d271c5.png"
/// imageType : "NA"
/// mood : "http://198.38.87.45:509/Mood/1b99d376-44e5-4db1-8e7e-b8331e3c2f07.png"
/// languages : ""
/// stateName : "Goa"

class RandomMember {
  RandomMember({
    num? memberId,
    String? displayName,
    String? profilePictureBase64,
    String? imageType,
    String? mood,
    String? languages,
    String? stateName,
  }) {
    _memberId = memberId;
    _displayName = displayName;
    _profilePictureBase64 = profilePictureBase64;
    _imageType = imageType;
    _mood = mood;
    _languages = languages;
    _stateName = stateName;
  }

  RandomMember.fromJson(dynamic json) {
    _memberId = json['memberId'];
    _displayName = json['displayName'];
    _profilePictureBase64 = json['profilePictureBase64'];
    _imageType = json['imageType'];
    _mood = json['mood'];
    _languages = json['languages'];
    _stateName = json['stateName'];
  }

  num? _memberId;
  String? _displayName;
  String? _profilePictureBase64;
  String? _imageType;
  String? _mood;
  String? _languages;
  String? _stateName;

  RandomMember copyWith({
    num? memberId,
    String? displayName,
    String? profilePictureBase64,
    String? imageType,
    String? mood,
    String? languages,
    String? stateName,
  }) => RandomMember(
    memberId: memberId ?? _memberId,
    displayName: displayName ?? _displayName,
    profilePictureBase64: profilePictureBase64 ?? _profilePictureBase64,
    imageType: imageType ?? _imageType,
    mood: mood ?? _mood,
    languages: languages ?? _languages,
    stateName: stateName ?? _stateName,
  );

  num? get memberId => _memberId;

  String? get displayName => _displayName;

  String? get profilePictureBase64 => _profilePictureBase64;

  String? get imageType => _imageType;

  String? get mood => _mood;

  String? get languages => _languages;

  String? get stateName => _stateName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['memberId'] = _memberId;
    map['displayName'] = _displayName;
    map['profilePictureBase64'] = _profilePictureBase64;
    map['imageType'] = _imageType;
    map['mood'] = _mood;
    map['languages'] = _languages;
    map['stateName'] = _stateName;
    return map;
  }
}
