/// result : "Success"
/// message : "Languages loaded successfully"
/// data : {"languagelists":[{"id":1,"name":"English"},{"id":2,"name":"Marathi"},{"id":3,"name":"Hindi"},{"id":4,"name":"Gujarati"},{"id":5,"name":"Tamil"},{"id":6,"name":"Telugu"},{"id":7,"name":"Kannada"},{"id":8,"name":"Malayalam"},{"id":9,"name":"Punjabi"},{"id":10,"name":"Bengali"},{"id":11,"name":"Urdu"}]}
library;

class LanguageListResponseModel {
  LanguageListResponseModel({
      String? result, 
      String? message, 
      Data? data,}){
    _result = result;
    _message = message;
    _data = data;
}

  LanguageListResponseModel.fromJson(dynamic json) {
    _result = json['result'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  String? _result;
  String? _message;
  Data? _data;
LanguageListResponseModel copyWith({  String? result,
  String? message,
  Data? data,
}) => LanguageListResponseModel(  result: result ?? _result,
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

/// languagelists : [{"id":1,"name":"English"},{"id":2,"name":"Marathi"},{"id":3,"name":"Hindi"},{"id":4,"name":"Gujarati"},{"id":5,"name":"Tamil"},{"id":6,"name":"Telugu"},{"id":7,"name":"Kannada"},{"id":8,"name":"Malayalam"},{"id":9,"name":"Punjabi"},{"id":10,"name":"Bengali"},{"id":11,"name":"Urdu"}]

class Data {
  Data({
      List<LanguageModel>? languagelists,}){
    _languagelists = languagelists;
}

  Data.fromJson(dynamic json) {
    if (json['languagelists'] != null) {
      _languagelists = [];
      json['languagelists'].forEach((v) {
        _languagelists?.add(LanguageModel.fromJson(v));
      });
    }
  }
  List<LanguageModel>? _languagelists;
Data copyWith({  List<LanguageModel>? languagelists,
}) => Data(  languagelists: languagelists ?? _languagelists,
);
  List<LanguageModel>? get languagelists => _languagelists;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_languagelists != null) {
      map['languagelists'] = _languagelists?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 1
/// name : "English"

class LanguageModel {
  LanguageModel({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  LanguageModel.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;
LanguageModel copyWith({  num? id,
  String? name,
}) => LanguageModel(  id: id ?? _id,
  name: name ?? _name,
);
  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}