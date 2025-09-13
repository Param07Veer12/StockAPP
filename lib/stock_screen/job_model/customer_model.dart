class CustomerModel {
  int? code;
  String? msg;
  List<Data>? data;

  CustomerModel({this.code, this.msg, this.data});

  CustomerModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? code;
  String? name;
  String? mobileNo;
  String? accountCode;

  Data({this.code, this.name, this.mobileNo, this.accountCode});

  Data.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    name = json['name'];
    mobileNo = json['mobileNo'];
    accountCode = json['accountCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['name'] = this.name;
    data['mobileNo'] = this.mobileNo;
    data['accountCode'] = this.accountCode;
    return data;
  }
}
