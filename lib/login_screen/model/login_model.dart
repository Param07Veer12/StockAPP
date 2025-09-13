class LoginModel {
  int? code;
  String? msg;
  String? userName;
  String? userRole;
  String? userDeviceId;
  String? token;

  LoginModel(
      {this.code,
      this.msg,
      this.userName,
      this.userRole,
      this.userDeviceId,
      this.token});

  LoginModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    msg = json['msg'];
    userName = json['userName'];
    userRole = json['userRole'];
    userDeviceId = json['userDeviceId'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['msg'] = this.msg;
    data['userName'] = this.userName;
    data['userRole'] = this.userRole;
    data['userDeviceId'] = this.userDeviceId;
    data['token'] = this.token;
    return data;
  }
}
