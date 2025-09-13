class EmployeesModel {
  int? code;
  String? msg;
  List<DataEmployee>? data;

  EmployeesModel({this.code, this.msg, this.data});

  EmployeesModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <DataEmployee>[];
      json['data'].forEach((v) {
        data!.add(new DataEmployee.fromJson(v));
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

class DataEmployee {
  int? userId;
  String? userName;
  String? userMobileNo;

  DataEmployee({this.userId, this.userName, this.userMobileNo});

  DataEmployee.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    userName = json['userName'];
    userMobileNo = json['userMobileNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['userName'] = this.userName;
    data['userMobileNo'] = this.userMobileNo;
    return data;
  }
}

class VoulcherInfoModel {
  List<VoulcherInfoModelData>? data;
  int? errorCode;
  String? errorDesc;

  VoulcherInfoModel({this.data, this.errorCode, this.errorDesc});

  VoulcherInfoModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <VoulcherInfoModelData>[];
      json['data'].forEach((v) {
        data!.add(new VoulcherInfoModelData.fromJson(v));
      });
    }
    errorCode = json['errorCode'];
    errorDesc = json['errorDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['errorCode'] = this.errorCode;
    data['errorDesc'] = this.errorDesc;
    return data;
  }
}

class VoulcherInfoModelData {
  int? uniqueID;
  int? voucherNo;
  String? voucherDate;
  String? stockOutDateTime;
  String? barcode;
  String? warehouseLocation;
  String? articleCode;
  num? qty;
  num? mrp;
  String? article;
  String? articleDesc;
  String? colorCode;
  String? colorName;
  String? sizeCode;
  String? sizeName;
  int? sizeMapTransID;

  VoulcherInfoModelData(
      {this.uniqueID,
      this.voucherNo,
      this.voucherDate,
      this.barcode,
      this.articleCode,
      this.article,
      this.articleDesc,
      this.colorCode,
      this.colorName,
      this.sizeCode,
      this.sizeName,
      this.sizeMapTransID,
      this.qty,
      this.mrp,
      this.warehouseLocation,
      this.stockOutDateTime});

  VoulcherInfoModelData.fromJson(Map<String, dynamic> json) {
    uniqueID = json['uniqueID'];
    voucherNo = json['voucherNo'];
    voucherDate = json['voucherDate'];
    barcode = json['barcode'];
    articleCode = json['articleCode'];
    article = json['article'];
    articleDesc = json['articleDesc'];
    colorCode = json['colorCode'];
    colorName = json['colorName'];
    sizeCode = json['sizeCode'];
    sizeName = json['sizeName'];
    sizeMapTransID = json['sizeMapTransID'];
     qty = json['qty'];
     mrp = json['mrp'];
     warehouseLocation = json['warehouseLocation']; 
     stockOutDateTime  = json['stockOutDateTime']; 
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uniqueID'] = this.uniqueID;
    data['voucherNo'] = this.voucherNo;
    data['voucherDate'] = this.voucherDate;
    data['barcode'] = this.barcode;
    data['articleCode'] = this.articleCode;
    data['article'] = this.article;
    data['articleDesc'] = this.articleDesc;
    data['colorCode'] = this.colorCode;
    data['colorName'] = this.colorName;
    data['sizeCode'] = this.sizeCode;
    data['sizeName'] = this.sizeName;
    data['sizeMapTransID'] = this.sizeMapTransID;
    data['qty'] = this.qty;
    data['mrp'] = this.mrp;
    data['warehouseLocation'] = this.warehouseLocation;
    data['stockOutDateTime'] = this.stockOutDateTime;

    
    return data;
  }
}
