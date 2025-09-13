


import 'dart:convert';

import 'package:ce_stock/stock_screen/task_home.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ce_stock/login_screen/model/login_model.dart';
import 'package:ce_stock/pop_up/view/pop_up_information_view.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ce_stock/utils/common_widgets/common_widgets.dart';
import 'package:ce_stock/utils/constant.dart';
import '../bloc/login_screen_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
part 'login_page.dart';
part 'mobile_number_text_form_field.dart';
part 'password_text_form_field.dart';
part 'sign_in_button.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});



  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
       @override
   initState()  {
    // _determinePosition() ;
         _permission();
         
    // TODO: implement initState
    super.initState();
  
  }
      final FlutterSecureStorage _secureStorage = FlutterSecureStorage();


    final EncryptedSharedPreferences encryptedSharedPreferences =
      EncryptedSharedPreferences();

       _permission() async{
         Map<Permission, PermissionStatus> statuses = await [
           Permission.location,
           Permission.storage,Permission.camera,
         ].request();
         print(statuses[Permission.location]);
       }
  /// Save list of Unit objects securely
  // Future<void> saveUnits(List<Unit> units) async {
  //   // Convert list of Unit objects to a list of JSON
  //   final List<Map<String, dynamic>> jsonList =
  //       units.map((unit) => unit.toJson()).toList();

  //   // Serialize the list to a JSON string
  //   final String encodedUnits = jsonEncode(jsonList);

  //   // Save the JSON string in secure storage
  //   await _secureStorage.write(key: 'unitArray', value: encodedUnits);

  //   print("Units saved securely!");
  // }
//   callUpdateDevice(String username )
//   {
//   // context.read<LoginScreenBloc>().callFunc();
// context.read<LoginScreenBloc>().callUpdateDeviceIdApi(username, widget.companyModel?.data?[0].comcode ?? 0);

//   }
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginScreenBloc, LoginScreenState>(
         listener: (context, state) async {
           var deviceid = await context.read<LoginScreenBloc>().getDeviceId();
     if (state.isError) {

              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : state.errorMessage??""  ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
            } else if (state.success) {
                     encryptedSharedPreferences.setString(
           USER_NAME, state.logInDataModel?.userName ?? "");
       encryptedSharedPreferences.setString(
           ACCESS_TOKEN, state.logInDataModel?.token ?? "");
                  encryptedSharedPreferences.setString(
           ID,  "admin");

   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
                 return TaskManagementScreen();
               }), (route) => false);

          }
      },
      child:  Scaffold(
                       backgroundColor: themeColor,

        // appBar: AppBar(),
        body: Padding(
              padding: const EdgeInsets.only(left: 10, right: 10,top: 60),
              child: ListView(
                padding: const EdgeInsets.all(0),
                physics: const BouncingScrollPhysics(),
                //mainAxisAlignment: MainAxisAlignment.start,
                children: [
                
          //                     GestureDetector(
          // onTap: () {
          //   Navigator.pop(context); // Navigate back to the previous screen
          // },
          // child:Row(mainAxisSize: MainAxisSize.min,
          //           children: const [
          //           SizedBox(width: 10,),
          //           Icon(Icons.arrow_back,size: 30,color: Colors.white,), // Icon
          //                                    // Text
          //                                    ],
          //                                  ),
          //                      ),
          CustomDivider(height: MediaQuery.of(context).size.height / 40),
         Image.asset('assets/images/Applogo.jpeg', height: 200,
  fit: BoxFit.contain),
            // Image.asset(""),
      // AppLogo(imageBytes: base64Decode(widget.companyModel?.data?[0].compLogo ?? "") ,),
                                     const CustomDivider(height: 20),

    Text(   ( "CE-STOCKS").toUpperCase(),style: TextStyle(color: Colors.white,fontSize: 17,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),

                  // const ScreenHeading(heading: "Login"),
                  const CustomDivider(height: 50),
                   _SignInForm(),
                  const CustomDivider(height: 10),
         
                  const Text("powered by Creative Ease",style: TextStyle(color :Colors.white,fontSize: 16,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                  // const _ForgetPassword(),
                ],
              ),
            ),));
  }

}