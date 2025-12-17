/// result : "Success"
/// message : "Recharge histories retrieved successfully"
/// data : [{"id":1,"addedMinutes":5,"amount":50,"transactionId":"string","status":"string","createdDate":"2025-08-30T15:39:49"},{"id":2,"addedMinutes":5,"amount":50,"transactionId":"string","status":"string","createdDate":"2025-08-30T15:39:49"}]
library;

class RechargeHistoryModelList {
  RechargeHistoryModelList({
      String? result, 
      String? message, 
      List<RechargeHistoryModel>? data,}){
    _result = result;
    _message = message;
    _data = data;
}

  RechargeHistoryModelList.fromJson(dynamic json) {
    _result = json['result'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(RechargeHistoryModel.fromJson(v));
      });
    }
  }
  String? _result;
  String? _message;
  List<RechargeHistoryModel>? _data;
RechargeHistoryModelList copyWith({  String? result,
  String? message,
  List<RechargeHistoryModel>? data,
}) => RechargeHistoryModelList(  result: result ?? _result,
  message: message ?? _message,
  data: data ?? _data,
);
  String? get result => _result;
  String? get message => _message;
  List<RechargeHistoryModel>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['result'] = _result;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 1
/// addedMinutes : 5
/// amount : 50
/// transactionId : "string"
/// status : "string"
/// createdDate : "2025-08-30T15:39:49"

class RechargeHistoryModel {
  RechargeHistoryModel({
      num? id, 
      num? addedMinutes, 
      num? amount, 
      String? transactionId, 
      String? status, 
      String? createdDate,}){
    _id = id;
    _addedMinutes = addedMinutes;
    _amount = amount;
    _transactionId = transactionId;
    _status = status;
    _createdDate = createdDate;
}

  RechargeHistoryModel.fromJson(dynamic json) {
    _id = json['id'];
    _addedMinutes = json['addedMinutes'];
    _amount = json['amount'];
    _transactionId = json['transactionId'];
    _status = json['status'];
    _createdDate = json['createdDate'];
  }
  num? _id;
  num? _addedMinutes;
  num? _amount;
  String? _transactionId;
  String? _status;
  String? _createdDate;
RechargeHistoryModel copyWith({  num? id,
  num? addedMinutes,
  num? amount,
  String? transactionId,
  String? status,
  String? createdDate,
}) => RechargeHistoryModel(  id: id ?? _id,
  addedMinutes: addedMinutes ?? _addedMinutes,
  amount: amount ?? _amount,
  transactionId: transactionId ?? _transactionId,
  status: status ?? _status,
  createdDate: createdDate ?? _createdDate,
);
  num? get id => _id;
  num? get addedMinutes => _addedMinutes;
  num? get amount => _amount;
  String? get transactionId => _transactionId;
  String? get status => _status;
  String? get createdDate => _createdDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['addedMinutes'] = _addedMinutes;
    map['amount'] = _amount;
    map['transactionId'] = _transactionId;
    map['status'] = _status;
    map['createdDate'] = _createdDate;
    return map;
  }

}