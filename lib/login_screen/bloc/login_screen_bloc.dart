import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

// import 'package:client_information/client_information.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ce_stock/login_screen/model/login_model.dart';
import 'package:ce_stock/login_screen/sign_in_error/sign_in_error.dart';
import 'package:ce_stock/network/network_response.dart';
import 'package:bloc/bloc.dart';
// import 'package:client_information/client_information.dart';
import 'package:flutter/cupertino.dart';

import '../../../../network/network_class.dart';
import '../../../../network/web_urls.dart';

part 'login_screen_event.dart';
part 'login_screen_state.dart';

class LoginScreenBloc extends Bloc<LoginScreenEvent, LoginScreenState>
    implements NetworkResponse {
  LoginScreenBloc({required BuildContext context})
      : _context = context,
        super(LoginScreenInitial());

  final BuildContext _context;
  late LoginModel _logInDataModel;

   void callFunc() async {

   }
  void callLoginApi() async {
    if (state.userName == "") {
      emit(state.copyWith(
          isError: true, errorMessage: "Please enter User name"));
    }
    // else if (state.userName?.toLowerCase() != "admin") {
    //   emit(
    //       state.copyWith(isError: true, errorMessage: "This username not exists"));
    // } 
    else if (state.password == "") {
      emit(
          state.copyWith(isError: true, errorMessage: "Please enter password"));
    } 
    //  else if (state.password != "1234") {
    //   emit(
    //       state.copyWith(isError: true, errorMessage: "Password is incorrect"));
    // }
     else {


            Map<String, dynamic> map = {
  "dbName": "SEQ2022",
  "finCode": "2024-2025",
    "userName": state.userName ?? "",
  "userPassword": state.password ?? "",
      };

      NetworkClass.fromNetworkClass(accountLogin, this, reqAccountLogin, map)
          .callPostService(_context, true);


  //       "dbName": "SEQ2022",
  // "finCode": "2024-2025",

//  emit(state.copyWith(
//                   success: true,
                
//                   isError: false,successLogin : false,));
//     }
      
  }
  }
  Future<String?> getDeviceId() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id; // Android device ID
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor; // iOS device ID
    }

    return null;
  }
  void callUpdateDeviceIdApi(String username , int companyId) async {
  var deviceId = await getDeviceId();  
      Map<String, dynamic> map = {
          "deviceId": deviceId,
          "userName": username,
          "companyId": companyId
      };

      NetworkClass.fromNetworkClass(updateUserDevice, this, requpdateUserDevice, map)
          .callPostService(_context, true);
    
      
  }
    final FlutterSecureStorage _secureStorage = FlutterSecureStorage();


  void onUserNameChange(String value) {
    final name = value;
    emit(state.copyWith(userName: name, isError: false, success: false,successLogin : false,));
  }

  void onPasswordChange(String value) {
    final pass = value;
    emit(state.copyWith(password: pass, isError: false, success: false,successLogin : false,));
  }

  void onPasswordVisibleChange(bool value) {
    emit(
        state.copyWith(passwordVisible: value, isError: false, success: false,successLogin : false,));
  }

  @override
  void onHTTPError({required int requestCode, required String response}) {
    // TODO: implement onHTTPError
  }

  @override
  void onHTTPResponse({required int requestCode, required String response}) {
    try {
      switch (requestCode) {
        case reqAccountLogin:
          _logInDataModel = LoginModel.fromJson(jsonDecode(response));
          switch (_logInDataModel.code) {
            case 0:
              emit(state.copyWith(
                  success: true,
                  logInDataModel: _logInDataModel,
                  isError: false,successLogin : false,));
              break;
            default:
              throw  SignInError(_logInDataModel.msg ?? "");
          }
          case requpdateUserDevice:
             var data = jsonDecode(response);
            
          switch (data["code"]) {
            case 0:
              emit(state.copyWith(
                  success: false,successLogin : true,
                  isError: false ,errorMessage: data["msg"] ?? ""));
              break;
            default:
              emit(state.copyWith(
                  success: false,
                  successLogin : false,
                  isError: true ,errorMessage: data["msg"] ?? ""));
          }
      }
    } on SignInError catch (e) {
      emit(state.copyWith(isError: true, errorMessage: e.message,successLogin : false,));
    }
  }

  @override
  void onNoInternetAndServerError({required String message}) {
    emit(state.copyWith(isError: true, errorMessage: message,successLogin : false,));
  }
}
