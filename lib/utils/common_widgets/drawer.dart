 
import 'dart:convert';

import 'package:ce_stock/find_stock/find_stock.dart';
import 'package:ce_stock/out_stock_list/out_stock_list.dart';
import 'package:ce_stock/relocation_screen/relocation_screen.dart';
import 'package:ce_stock/stock_out_screen/stock_out_screen.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:ce_stock/app_id_screen/bloc/company_screen_bloc.dart';
// import 'package:ce_stock/app_id_screen/view/company_screen.dart';
// import 'package:ce_stock/customer_list/view/customer_list_view.dart';
// import 'package:ce_stock/employee_list/view/employee_list_view.dart';
import 'package:ce_stock/login_screen/sign_in_error/sign_in_error.dart';
import 'package:ce_stock/network/network_class.dart';
import 'package:ce_stock/network/network_response.dart';
import 'package:ce_stock/network/web_urls.dart';
import 'package:ce_stock/pop_up/view/pop_up_information_view.dart';
// import 'package:ce_stock/profile_screen/bloc/bloc/profile_screen_bloc.dart';
// import 'package:ce_stock/profile_screen/view/profileview.dart';
// import 'package:ce_stock/quotation_list/view/quotation_list_view.dart';
// import 'package:ce_stock/screens_view/user_model.dart';
import 'package:ce_stock/utils/colors_used/colors_used.dart';
import 'package:ce_stock/utils/constant.dart';
import '../../login_screen/bloc/login_screen_bloc.dart';
import '../../login_screen/view/login_screen.dart';

       final EncryptedSharedPreferences encryptedSharedPreferences = EncryptedSharedPreferences();

class DrawerWidget extends StatefulWidget {
 DrawerWidget({super.key});

// final UserDataModel? userDataModel;
  
  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
} 


class _DrawerWidgetState extends State<DrawerWidget> implements NetworkResponse{
List sideMenuList = ["Find Stock","Out Stock","Out Stock List","Relocate Stock","Logout"];
List iconsList = [Icon(Icons.search,color: Colors.white,),Icon(Icons.output_outlined,color: Colors.white,),Icon(Icons.list,color: Colors.white,),Icon(Icons.moving,color: Colors.white,),Icon(Icons.logout,color: Colors.white,)];

@override
  void initState()  {
    


    // TODO: implement initState
    super.initState();
  }
   @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Safe to use context here
     
   
  }
     void getUserProfileAPI() async {  
     //  Flutter.delayed()

      NetworkClass.fromNetworkClass(  getUserProfile, this, reqGetUserProfile, {})
          .callGetServiceWithToken(context, true);

    }
        @override
  void onHTTPError({required int requestCode, required String response}) {
    // TODO: implement onHTTPError
  }
  
  @override
  void onHTTPResponse({required int requestCode, required String response}) {
     try {
      switch (requestCode) {
         case reqUpdateUserToken:
                    var data = jsonDecode(response);
            
          switch (data["code"]) {
            case 1:
    Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : data["msg"] ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
          
              
            case 0:
                              
  
         
              break;
            default:
              throw  SignInError("Error in Data");
          }
     
          
     
    
         
      }
    } on SignInError catch (e) {
    }
    // TODO: implement onHTTPResponse
  }
  
  @override
  void onNoInternetAndServerError({required String message}) {
    // TODO: implement onNoInternetAndServerError
  }

  @override
  Widget build(BuildContext context) {

    return  Drawer(
          backgroundColor: themeColor,
    
          child: Padding(
    padding: EdgeInsets.only(top: 80),
    child: ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        SizedBox(height: 10,),
      
            // Padding(
            //   padding: EdgeInsets.only(left: 20),
            //   child: Container(
            //     width: double.infinity,
            //     color: Colors.white,
            //     child: Align(
            //       alignment: Alignment.centerLeft,
            //       child: Image.asset('assets/images/Applogo.png',height: 50,),
            //     ),
            //   ),
            // ),
             Container(
               color: themeColor,
              height: 20,
            ),
       
    
                  Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: Text("Hello, "  + "User",style: TextStyle(fontSize: 19,color: Colors.white),),
                        ),
                      ),
              const SizedBox(
              height: 20,
            ),
                Container(
              height: 1,
              color: Colors.grey,
            ),
    
        Padding(
    
            padding: const EdgeInsets.only(left: 0),
            child: sideMenuListWidget(sideMenuList,context, iconsList ),)
    
      ],
    ),
          ),
        );

  }
}
logoutDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context)
        {
          return AlertDialog(
            title: const Text("Logout"),
            titleTextStyle:
            const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black, fontSize: 20),
            actionsOverflowButtonSpacing: 20,
            actions: [
              ElevatedButton(onPressed: () {
                
                Navigator.pop(context);

              }, child: const Text("No")),
              ElevatedButton(onPressed: () {
                encryptedSharedPreferences.clear().then((bool success) {
                  if (success) {
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) {
          return BlocProvider(
            create: (context) => LoginScreenBloc(context: context),
            child: LoginScreen(
           
            ),
          );
        }), (route) => true);
                  } else {
                    print('fail');
                  }
                });
              }, child: const Text("Yes")),
            ],
            content: const Text("Do you want Logout!"),
          );
        });
  }
  Widget sideMenuListWidget(List  sideMenuModel ,BuildContext context,List iconsList ){
    final EncryptedSharedPreferences encryptedSharedPreferences =
    EncryptedSharedPreferences();
    return ListView.builder(

      padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics:const  NeverScrollableScrollPhysics(),
        itemCount: sideMenuModel.length,
        itemBuilder: (context,index){


          return  ExpansionTile(
            
            onExpansionChanged: (isExpanded) {
              if (isExpanded == true)
              {
                // The current tile with 'index' is expanded
                if (sideMenuModel[index] == "Logout")
                {
                  Navigator.pop(context);
                  logoutDialog(context);

                  // print(sideMenuModel[index].mainHeading);
               //   context.read<HomeViewBloc>().logout(true);
                }
                if (sideMenuModel[index] == "Out Stock")
                {
                                    Navigator.pop(context);

                        Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => StockOutScreen()),
            ).then((_){

// Here you will get callback after coming back from NextPage()
// Do your code here
});
                }
        if (sideMenuModel[index] == "Relocate Stock")
                {
                                                      Navigator.pop(context);

                        Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RelocationScreen()),
            ).then((_){

// Here you will get callback after coming back from NextPage()
// Do your code here
});
                }
       
    if (sideMenuModel[index] == "Out Stock List")
                {
                                                      Navigator.pop(context);

                        Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => OutStockDetailView(voucherID: '',)),
            ).then((_){

// Here you will get callback after coming back from NextPage()
// Do your code here
});
                }
                
                if (sideMenuModel[index] == "Find Stock")
                {
                                                      Navigator.pop(context);

                                   Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => StockFindScreen()),
            ).then((_){

// Here you will get callback after coming back from NextPage()
// Do your code here
});
                }
              }
              

            },
            title: Text(sideMenuModel[index],style: TextStyle(color: Colors.white),),
            // trailing : Icons.arrow_downward,
            leading : iconsList[index],
             backgroundColor: themeColor,
             collapsedBackgroundColor: themeColor,
            //  collapsedIconColor: Colors.transparent,

            controlAffinity: ListTileControlAffinity.leading,
       



          );
        }

    );
}
