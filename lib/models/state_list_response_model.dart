/// result : "Success"
/// message : "State loaded successfully"
/// data : {"statelists":[{"id":26,"name":"Andaman & Nicobar Islands"},{"id":18,"name":"Andhra Pradesh"},{"id":32,"name":"Arunachal Pradesh"},{"id":23,"name":"Assam"},{"id":24,"name":"Bihar"},{"id":13,"name":"Chandigarh"},{"id":22,"name":"Chhattisgarh"},{"id":31,"name":"Dadra And Nagar Haveli And Daman And Diu"},{"id":5,"name":"Delhi"},{"id":19,"name":"Goa"},{"id":1,"name":"Gujarat"},{"id":12,"name":"Haryana"},{"id":17,"name":"Himachal Pradesh"},{"id":25,"name":"Jammu & Kashmir"},{"id":9,"name":"Jharkhand"},{"id":7,"name":"Karnataka"},{"id":16,"name":"Kerala"},{"id":35,"name":"Ladakh"},{"id":15,"name":"Madhya Pradesh"},{"id":2,"name":"Maharashtra"},{"id":34,"name":"Manipur"},{"id":28,"name":"Meghalaya"},{"id":33,"name":"Mizoram"},{"id":30,"name":"Nagaland"},{"id":36,"name":"New Delhi"},{"id":11,"name":"Odisha"},{"id":27,"name":"Pondicherry Ut"},{"id":14,"name":"Punjab"},{"id":8,"name":"Rajasthan"},{"id":21,"name":"Sikkim"},{"id":4,"name":"Tamil Nadu"},{"id":6,"name":"Telangana"},{"id":29,"name":"Tripura"},{"id":10,"name":"Uttar Pradesh"},{"id":20,"name":"Uttarakhand"},{"id":3,"name":"West Bengal"}]}
library;

class StateListResponseModel {
  StateListResponseModel({
      String? result, 
      String? message, 
      Data? data,}){
    _result = result;
    _message = message;
    _data = data;
}

  StateListResponseModel.fromJson(dynamic json) {
    _result = json['result'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  String? _result;
  String? _message;
  Data? _data;
StateListResponseModel copyWith({  String? result,
  String? message,
  Data? data,
}) => StateListResponseModel(  result: result ?? _result,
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

/// statelists : [{"id":26,"name":"Andaman & Nicobar Islands"},{"id":18,"name":"Andhra Pradesh"},{"id":32,"name":"Arunachal Pradesh"},{"id":23,"name":"Assam"},{"id":24,"name":"Bihar"},{"id":13,"name":"Chandigarh"},{"id":22,"name":"Chhattisgarh"},{"id":31,"name":"Dadra And Nagar Haveli And Daman And Diu"},{"id":5,"name":"Delhi"},{"id":19,"name":"Goa"},{"id":1,"name":"Gujarat"},{"id":12,"name":"Haryana"},{"id":17,"name":"Himachal Pradesh"},{"id":25,"name":"Jammu & Kashmir"},{"id":9,"name":"Jharkhand"},{"id":7,"name":"Karnataka"},{"id":16,"name":"Kerala"},{"id":35,"name":"Ladakh"},{"id":15,"name":"Madhya Pradesh"},{"id":2,"name":"Maharashtra"},{"id":34,"name":"Manipur"},{"id":28,"name":"Meghalaya"},{"id":33,"name":"Mizoram"},{"id":30,"name":"Nagaland"},{"id":36,"name":"New Delhi"},{"id":11,"name":"Odisha"},{"id":27,"name":"Pondicherry Ut"},{"id":14,"name":"Punjab"},{"id":8,"name":"Rajasthan"},{"id":21,"name":"Sikkim"},{"id":4,"name":"Tamil Nadu"},{"id":6,"name":"Telangana"},{"id":29,"name":"Tripura"},{"id":10,"name":"Uttar Pradesh"},{"id":20,"name":"Uttarakhand"},{"id":3,"name":"West Bengal"}]

class Data {
  Data({
      List<StateModel>? statelists,}){
    _statelists = statelists;
}

  Data.fromJson(dynamic json) {
    if (json['statelists'] != null) {
      _statelists = [];
      json['statelists'].forEach((v) {
        _statelists?.add(StateModel.fromJson(v));
      });
    }
  }
  List<StateModel>? _statelists;
Data copyWith({  List<StateModel>? statelists,
}) => Data(  statelists: statelists ?? _statelists,
);
  List<StateModel>? get statelists => _statelists;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_statelists != null) {
      map['statelists'] = _statelists?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 26
/// name : "Andaman & Nicobar Islands"

class StateModel {
  StateModel({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  StateModel.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;
StateModel copyWith({  num? id,
  String? name,
}) => StateModel(  id: id ?? _id,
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