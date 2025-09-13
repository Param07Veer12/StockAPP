class JobModel {
  int? code;
  String? msg;
  List<DataJob>? data;

  JobModel({this.code, this.msg, this.data});

  JobModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <DataJob>[];
      json['data'].forEach((v) {
        data!.add(new DataJob.fromJson(v));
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

class DataJob {
  int? transId;
  int? jobId;
  String? jobSerialId;
  String? jobDate;
  String? jobSeries;
  String? jobType;
  String? cafCode;
  String? customerName;
  String? mobileNo;
  String? jobWorkDesc;
  String? jobStatus;
  String? productDetails;
  String? productImageLink;
  String? serialImageLink;

  DataJob(
      {this.transId,
      this.jobId,
      this.jobDate,
      this.jobSeries,
      this.jobType,
      this.cafCode,
      this.customerName,
      this.jobWorkDesc,
      this.jobStatus,
      this.productDetails,
      this.mobileNo,
      this.jobSerialId,
      this.productImageLink,
      this.serialImageLink
      });

  DataJob.fromJson(Map<String, dynamic> json) {
    transId = json['transId'];
    jobId = json['jobId'];
    jobDate = json['jobDate'];
    jobSeries = json['jobSeries'];
    jobType = json['jobType'];
    cafCode = json['cafCode'];
    customerName = json['customerName'];
    jobWorkDesc = json['jobWorkDesc'];
    jobStatus = json['jobStatus'];
    productDetails = json['productDetails'];
    mobileNo = json['mobileNo'];
    jobSerialId = json['jobSerialId'];
    productImageLink = json['productImageLink'];
    serialImageLink = json['serialImageLink'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['transId'] = this.transId;
    data['jobId'] = this.jobId;
    data['jobDate'] = this.jobDate;
    data['jobSeries'] = this.jobSeries;
    data['jobType'] = this.jobType;
    data['cafCode'] = this.cafCode;
    data['customerName'] = this.customerName;
    data['jobWorkDesc'] = this.jobWorkDesc;
    data['jobStatus'] = this.jobStatus;
    data['productDetails'] = this.productDetails;
    data['mobileNo'] = this.mobileNo;
    data['jobSerialId'] = this.jobSerialId;
    data['productImageLink'] = this.productImageLink;
        data['serialImageLink'] = this.serialImageLink;

    return data;
  }
}

class VoulcherModel {
  List<VoulcherModelData>? data;
  int? errorCode;
  String? errorDesc;

  VoulcherModel({this.data, this.errorCode, this.errorDesc});

  VoulcherModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <VoulcherModelData>[];
      json['data'].forEach((v) {
        data!.add(new VoulcherModelData.fromJson(v));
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

class VoulcherModelData {
  int? uniqueID;
  int? voucherNo;
  String? voucherDate;
  String? stockLocation;
  int? noOfPcs;

  VoulcherModelData(
      {this.uniqueID,
      this.voucherNo,
      this.voucherDate,
      this.stockLocation,
      this.noOfPcs});

  VoulcherModelData.fromJson(Map<String, dynamic> json) {
    uniqueID = json['uniqueID'];
    voucherNo = json['voucherNo'];
    voucherDate = json['voucherDate'];
    stockLocation = json['stockLocation'];
    noOfPcs = json['noOfPcs'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uniqueID'] = this.uniqueID;
    data['voucherNo'] = this.voucherNo;
    data['voucherDate'] = this.voucherDate;
    data['stockLocation'] = this.stockLocation;
    data['noOfPcs'] = this.noOfPcs;
    return data;
  }
}

class StockVoucherModel {
  int? newVoucherNo;
  int? errorCode;
  String? errorDesc;

  StockVoucherModel({this.newVoucherNo, this.errorCode, this.errorDesc});

  StockVoucherModel.fromJson(Map<String, dynamic> json) {
    newVoucherNo = json['newVoucherNo'];
    errorCode = json['errorCode'];
    errorDesc = json['errorDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['newVoucherNo'] = this.newVoucherNo;
    data['errorCode'] = this.errorCode;
    data['errorDesc'] = this.errorDesc;
    return data;
  }
}


class LocationModel {
  List<Data>? data;
  int? errorCode;
  String? errorDesc;

  LocationModel({this.data, this.errorCode, this.errorDesc});

  LocationModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  int? locationid;
  String? location;

  Data({this.locationid, this.location});

  Data.fromJson(Map<String, dynamic> json) {
    locationid = json['locationid'];
    location = json['location'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['locationid'] = this.locationid;
    data['location'] = this.location;
    return data;
  }
}
