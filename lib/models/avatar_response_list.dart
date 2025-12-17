class AvatarResponseList {
  AvatarResponseList({String? result, String? message, Data? data}) {
    _result = result;
    _message = message;
    _data = data;
  }

  AvatarResponseList.fromJson(dynamic json) {
    _result = json['result'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  String? _result;
  String? _message;
  Data? _data;

  AvatarResponseList copyWith({String? result, String? message, Data? data}) =>
      AvatarResponseList(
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

class Data {
  Data({List<AvatarModel>? avatarlist}) {
    _avatarlist = avatarlist;
  }

  Data.fromJson(dynamic json) {
    if (json['avatarlist'] != null) {
      _avatarlist = [];
      json['avatarlist'].forEach((v) {
        _avatarlist?.add(AvatarModel.fromJson(v));
      });
    }
  }

  List<AvatarModel>? _avatarlist;

  Data copyWith({List<AvatarModel>? avatarlist}) =>
      Data(avatarlist: avatarlist ?? _avatarlist);

  List<AvatarModel>? get avatarlist => _avatarlist;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_avatarlist != null) {
      map['avatarlist'] = _avatarlist?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class AvatarModel {
  AvatarModel({String? imageext, String? imageType, String? profilePicture}) {
    _imageext = imageext;
    _imageType = imageType;
    _profilePicture = profilePicture;
  }

  AvatarModel.fromJson(dynamic json) {
    _imageext = json['imageext'];
    _imageType = json['imageType'];
    _profilePicture = json['profilePicture'];
  }

  String? _imageext;
  String? _imageType;
  String? _profilePicture;

  AvatarModel copyWith({
    String? imageext,
    String? imageType,
    String? profilePicture,
  }) => AvatarModel(
    imageext: imageext ?? _imageext,
    imageType: imageType ?? _imageType,
    profilePicture: profilePicture ?? _profilePicture,
  );

  String? get imageext => _imageext;

  String? get imageType => _imageType;

  String? get profilePicture => _profilePicture;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['imageext'] = _imageext;
    map['imageType'] = _imageType;
    map['profilePicture'] = _profilePicture;
    return map;
  }
}
