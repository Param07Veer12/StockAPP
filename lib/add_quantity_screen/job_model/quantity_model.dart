class QuantityModel {
  List<QuantityData>? data;
  int? errorCode;
  String? errorDesc;

  QuantityModel({this.data, this.errorCode, this.errorDesc});

  QuantityModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <QuantityData>[];
      json['data'].forEach((v) {
        data!.add(new QuantityData.fromJson(v));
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

class QuantityData {
  String? warehouseLocation;
  String? barcode;
  String? articleDescArticleCode;
  String? articleCode;
  String? article;
  String? articleDesc;
  String? colorCode;
  String? colorName;
  String? sizeCode;
  String? sizeName;
  num? quality;
  num? mrp;
  int? sizeMapTransID;
  int? errorCode;
  String? errorDesc;

  QuantityData(
      {  this.barcode,
      this.articleDescArticleCode,
      this.articleCode,
      this.article,
      this.articleDesc,
      this.colorCode,
      this.colorName,
      this.sizeCode,
      this.sizeName,
      this.quality,
      this.mrp,
      this.sizeMapTransID,
      this.errorCode,
      this.errorDesc,
      this.warehouseLocation
      });

  QuantityData.fromJson(Map<String, dynamic> json) {
    barcode = json['barcode'];
    articleDescArticleCode = json['articleDescArticleCode'];
    articleCode = json['articleCode'];
    article = json['article'];
    articleDesc = json['articleDesc'];
    colorCode = json['colorCode'];
    colorName = json['colorName'];
    sizeCode = json['sizeCode'];
    sizeName = json['sizeName'];
    quality = json['quality'];
    mrp = json['mrp'];
    sizeMapTransID = json['sizeMapTransID'];
    errorCode = json['errorCode'];
    errorDesc = json['errorDesc'];
    warehouseLocation = json['warehouseLocation']; 
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['barcode'] = this.barcode;
    data['articleDescArticleCode'] = this.articleDescArticleCode;
    data['articleCode'] = this.articleCode;
    data['article'] = this.article;
    data['articleDesc'] = this.articleDesc;
    data['colorCode'] = this.colorCode;
    data['colorName'] = this.colorName;
    data['sizeCode'] = this.sizeCode;
    data['sizeName'] = this.sizeName;
    data['quality'] = this.quality;
    data['mrp'] = this.mrp;
    data['sizeMapTransID'] = this.sizeMapTransID;
    data['errorCode'] = this.errorCode;
    data['errorDesc'] = this.errorDesc;
    data['warehouseLocation'] = this.warehouseLocation;
    return data;
  }
}
