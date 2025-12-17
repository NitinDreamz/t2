/// result : "Success"
/// message : "Recharge Packs loaded successfully"
/// data : {"rechargePackslists":[{"id":3,"packName":"ee","description":"4","amount":44,"minutes":4,"bonusMinutes":4},{"id":4,"packName":"aaaa","description":"aa","amount":5,"minutes":4,"bonusMinutes":0},{"id":5,"packName":"ddd","description":"ddd","amount":5,"minutes":0,"bonusMinutes":0}]}
library;

class RechargePacksModelList {
  RechargePacksModelList({String? result, String? message, Data? data}) {
    _result = result;
    _message = message;
    _data = data;
  }

  RechargePacksModelList.fromJson(dynamic json) {
    _result = json['result'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  String? _result;
  String? _message;
  Data? _data;

  RechargePacksModelList copyWith({
    String? result,
    String? message,
    Data? data,
  }) => RechargePacksModelList(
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

/// rechargePackslists : [{"id":3,"packName":"ee","description":"4","amount":44,"minutes":4,"bonusMinutes":4},{"id":4,"packName":"aaaa","description":"aa","amount":5,"minutes":4,"bonusMinutes":0},{"id":5,"packName":"ddd","description":"ddd","amount":5,"minutes":0,"bonusMinutes":0}]

class Data {
  Data({List<RechargePack>? rechargePackslists}) {
    _rechargePackslists = rechargePackslists;
  }

  Data.fromJson(dynamic json) {
    if (json['rechargePackslists'] != null) {
      _rechargePackslists = [];
      json['rechargePackslists'].forEach((v) {
        _rechargePackslists?.add(RechargePack.fromJson(v));
      });
    }
  }

  List<RechargePack>? _rechargePackslists;

  Data copyWith({List<RechargePack>? rechargePackslists}) =>
      Data(rechargePackslists: rechargePackslists ?? _rechargePackslists);

  List<RechargePack>? get rechargePackslists => _rechargePackslists;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_rechargePackslists != null) {
      map['rechargePackslists'] = _rechargePackslists
          ?.map((v) => v.toJson())
          .toList();
    }
    return map;
  }
}

/// id : 3
/// packName : "ee"
/// description : "4"
/// amount : 44
/// minutes : 4
/// bonusMinutes : 4

class RechargePack {
  RechargePack({
    num? id,
    String? packName,
    String? description,
    num? amount,
    num? minutes,
    num? bonusMinutes,
  }) {
    _id = id;
    _packName = packName;
    _description = description;
    _amount = amount;
    _minutes = minutes;
    _bonusMinutes = bonusMinutes;
  }

  RechargePack.fromJson(dynamic json) {
    _id = json['id'];
    _packName = json['packName'];
    _description = json['description'];
    _amount = json['amount'];
    _minutes = json['minutes'];
    _bonusMinutes = json['bonusMinutes'];
  }

  num? _id;
  String? _packName;
  String? _description;
  num? _amount;
  num? _minutes;
  num? _bonusMinutes;

  RechargePack copyWith({
    num? id,
    String? packName,
    String? description,
    num? amount,
    num? minutes,
    num? bonusMinutes,
  }) => RechargePack(
    id: id ?? _id,
    packName: packName ?? _packName,
    description: description ?? _description,
    amount: amount ?? _amount,
    minutes: minutes ?? _minutes,
    bonusMinutes: bonusMinutes ?? _bonusMinutes,
  );

  num? get id => _id;

  String? get packName => _packName;

  String? get description => _description;

  num? get amount => _amount;

  num? get minutes => _minutes;

  num? get bonusMinutes => _bonusMinutes;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['packName'] = _packName;
    map['description'] = _description;
    map['amount'] = _amount;
    map['minutes'] = _minutes;
    map['bonusMinutes'] = _bonusMinutes;
    return map;
  }
}
