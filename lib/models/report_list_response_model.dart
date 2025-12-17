/// isSuccess : true
/// message : "Reports retrieved successfully"
/// id : 0
/// data : [{"id":1,"reportedName":"yogesh","reason":"NA","createdDate":"2025-11-08T11:55:27.203","isDelete":false}]
library;

class ReportListResponseModel {
  ReportListResponseModel({
    bool? isSuccess,
    String? message,
    num? id,
    List<ReportModel>? data,
  }) {
    _isSuccess = isSuccess;
    _message = message;
    _id = id;
    _data = data;
  }

  ReportListResponseModel.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _message = json['message'];
    _id = json['id'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(ReportModel.fromJson(v));
      });
    }
  }

  bool? _isSuccess;
  String? _message;
  num? _id;
  List<ReportModel>? _data;

  ReportListResponseModel copyWith({
    bool? isSuccess,
    String? message,
    num? id,
    List<ReportModel>? data,
  }) => ReportListResponseModel(
    isSuccess: isSuccess ?? _isSuccess,
    message: message ?? _message,
    id: id ?? _id,
    data: data ?? _data,
  );

  bool? get isSuccess => _isSuccess;

  String? get message => _message;

  num? get id => _id;

  List<ReportModel>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['message'] = _message;
    map['id'] = _id;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// id : 1
/// reportedName : "yogesh"
/// reason : "NA"
/// createdDate : "2025-11-08T11:55:27.203"
/// isDelete : false

class ReportModel {
  ReportModel({
    num? id,
    String? reportedName,
    String? reason,
    String? createdDate,
    bool? isDelete,
  }) {
    _id = id;
    _reportedName = reportedName;
    _reason = reason;
    _createdDate = createdDate;
    _isDelete = isDelete;
  }

  ReportModel.fromJson(dynamic json) {
    _id = json['id'];
    _reportedName = json['reportedName'];
    _reason = json['reason'];
    _createdDate = json['createdDate'];
    _isDelete = json['isDelete'];
  }

  num? _id;
  String? _reportedName;
  String? _reason;
  String? _createdDate;
  bool? _isDelete;

  ReportModel copyWith({
    num? id,
    String? reportedName,
    String? reason,
    String? createdDate,
    bool? isDelete,
  }) => ReportModel(
    id: id ?? _id,
    reportedName: reportedName ?? _reportedName,
    reason: reason ?? _reason,
    createdDate: createdDate ?? _createdDate,
    isDelete: isDelete ?? _isDelete,
  );

  num? get id => _id;

  String? get reportedName => _reportedName;

  String? get reason => _reason;

  String? get createdDate => _createdDate;

  bool? get isDelete => _isDelete;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['reportedName'] = _reportedName;
    map['reason'] = _reason;
    map['createdDate'] = _createdDate;
    map['isDelete'] = _isDelete;
    return map;
  }
}
