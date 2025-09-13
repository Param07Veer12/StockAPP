import 'dart:convert';

import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ce_stock/employee_list/model/customer_model.dart';
import 'package:ce_stock/employee_list/view/add_employee.dart';
import 'package:ce_stock/login_screen/sign_in_error/sign_in_error.dart';
import 'package:ce_stock/network/network_class.dart';
import 'package:ce_stock/network/network_response.dart';
import 'package:ce_stock/network/web_urls.dart';
import 'package:ce_stock/pop_up/view/pop_up_information_view.dart';
import 'package:ce_stock/utils/constant.dart';
import 'package:google_fonts/google_fonts.dart';



class OutStockDetailView extends StatefulWidget {
  
  
 OutStockDetailView({super.key, required this.voucherID});

    final String voucherID;

  @override
  State<OutStockDetailView> createState() => _OutStockDetailViewState();
}

class _OutStockDetailViewState extends State<OutStockDetailView>  implements NetworkResponse{
    final EncryptedSharedPreferences encryptedSharedPreferences = EncryptedSharedPreferences();

  List<String> events = [];

  void addCustomer() async {
//   final result = await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => const AddEmployeeScreen(false,null,""),
//     ),
//   );
//  if (result != null)
//  {
//      final sucess = result["sucess"];
// if (sucess == true)
// {
//   getEmployeeAPI();
// }

//  }
  }
 VoulcherInfoModel? voucherDetailModel;

     void getStockVoucherListWithIdAPI() async {  
    await Future.delayed(Duration(seconds: 1));

      NetworkClass.fromNetworkClass(  getOutBarcodeDetails , this, reqGetOutBarcodeDetails, {})
          .callGetServiceWithToken(context, true);
    }
    
@override
  void initState() {
     
     
        getStockVoucherListWithIdAPI();
    super.initState();


  }

  @override
  Widget build(BuildContext context) {
        final voucher = voucherDetailModel?.data ?? [];

    return Scaffold(
       appBar: AppBar(
        title: Text("Out Stock List"),
          centerTitle: true, // This centers the title

        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        leading:  IconButton
        (icon: Icon(Icons.arrow_back),
          onPressed: (){
          Navigator.pop(context);
        }) ,  
      ),
    backgroundColor: Colors.white,

  body:  Stack(
    children:[ 
               Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background_image.jpg'), // Replace with your image path
                fit: BoxFit.fill,
              ),
            ),
          ),
      SafeArea(
        child: Padding(
        padding: EdgeInsets.only(top: 20,left: 10,right: 10),
          child:  (voucher == null) ||  (voucher.length == 0)
                  ? Center(
                    child: Text(
                        "No Data",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                      ),
                  )
                  : 
                  SingleChildScrollView(child: gridView())
                  //  Expanded(
                  //       child: ListView.builder(
                  //         itemCount: voucher.length,
                  //         itemBuilder: (context, index) {
                  //           final serial = index + 1;
                  //           final voucherData = voucher[index];
                  //           return Column(
                  //             children: [Card(
                  //               color: Colors.white,
                  //               shape: RoundedRectangleBorder(
                  //                 borderRadius: BorderRadius.circular(12),
                  //               ),
                  //               elevation: 4,
                  //               child: Stack(
                  //                 children: [ListTile(
                  //                   // leading: CircleAvatar(
                  //                   //   backgroundColor: themeColor.withOpacity(0.2),
                  //                   //   child: Text(
                  //                   //     employee.userName?.substring(0, 1).toUpperCase() ?? "?",
                  //                   //     style: TextStyle(
                  //                   //       color: themeColor,
                  //                   //       fontWeight: FontWeight.bold,
                  //                   //     ),
                  //                   //   ),
                  //                   // ),
                  //                   title: Text(
                  //                        "Serial no: ${serial ?? "N/A"}",
                  //                     style: TextStyle(
                  //                       fontSize: 22,
                  //                       fontWeight: FontWeight.bold,
                  //                       color: themeColor,
                  //                     ),
                  //                   ),
                  //                   subtitle: Column(
                  //                     crossAxisAlignment: CrossAxisAlignment.start,
                  //                     children: [
                  //                       //  Text(
                  //                       //   "Sr no: ${serial ?? "N/A"}",
                  //                       //   style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       // ),
                  //                       Text(
                  //                         "Date: ${voucherData.voucherDate ?? "N/A"}",
                  //                         style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       ),
                  //                       Text(
                  //                         "Barcode: ${voucherData.barcode ?? "None"}",
                  //                         style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       ),
                  //                       Text(
                  //                         "Article Code: ${voucherData.articleCode ?? 0}",
                  //                         style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       ),
                  //                        Text(
                  //                         "Article: ${voucherData.article ?? 0}",
                  //                         style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       ),
                  //                        Text(
                  //                         "Article Description: ${voucherData.articleDesc ?? 0}",
                  //                         style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       ),
                  //                         Text(
                  //                         "Color: ${voucherData.colorName ?? 0}",
                  //                         style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       ),
                  //                         Text(
                  //                         "Size: ${voucherData.sizeName ?? 0}",
                  //                         style: const TextStyle(color: Colors.grey,fontSize: 19),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 ),
                  //             //        Positioned(
                  //             // top: 8,
                  //             // right: 8,
                  //             // child: IconButton(
                  //             //                 icon: Icon(Icons.edit, color: themeColor),
                  //             //                 onPressed: () async {
                  //             //                     final result = await Navigator.push(
                  //             //                     context,
                  //             //                     MaterialPageRoute(
                  //             //                       builder: (context) =>  AddEmployeeScreen(true,employee,""),
                  //             //                     ),
                  //             //                   );
                  //             //                  if (result != null)
                  //             //                  {
                  //             //                      final sucess = result["sucess"];
                  //             //                 if (sucess == true)
                  //             //                 {
                  //             //                   getEmployeeAPI();
                  //             //                 }
                                              
                  //             //                  }
                  //             //                   // Define your edit action here
                  //             //                 },
                  //             // ),
                  //             //                           ),
                  //                 ]
                  //               ),
                  //             ),
                  //             SizedBox(height: 5,)
                  //             ]
                  //           );
                  //         },
                  //       ),
                  //     )
          
            ),
        ),
      ]
  ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: addCustomer,
      //   backgroundColor:themeColor,
      //   child: Icon(Icons.add , color: Colors.white,),
      // ),

    );
  }
  Widget gridView() {

      return voucherDetailModel == null
          ? const Text(
                      "No Data",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                      ),
                    )
          : Container(
              color: Colors.transparent,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Center(
                  child: Container(
                      width: 1180,
                      color: Colors.white,
                      child: ListView.builder(
                        itemCount: (voucherDetailModel?.data?.length ?? 0) + 1,

                        /// *** ( 2 is list count : '+1' is for title header)
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, i) {
                          return handleAccountsEntryView(i);
                        },
                      )),
                ),
              ),
            );
    
  }
Container headerTile({required double width, required String title}) {
  return Container(
    width: width,
    color: Colors.transparent,
    child: Padding(
      padding: const EdgeInsets.only(left: 0),
      child: Text(title, style: GoogleFonts.lato(fontSize: 14, color: themeColor, fontWeight: FontWeight.w400),textAlign: TextAlign.center,),
    ),
  );
}
  Widget handleAccountsEntryView(int index) {
    if (index == 0) {
      return Column(
        children: [
          SizedBox(
            height: 40,
            child: Row(
              children: [
                headerTile(width: 80, title: "Serial No"),
                headerTile(width: 150, title: "Date"),
                headerTile(width: 150, title: "location"),
                headerTile(width: 150, title: "Barcode"),
                headerTile(width: 100, title: "Article"),
                headerTile(width: 150, title: "Article Description"),
                headerTile(width: 100, title: "Quantity"),
                headerTile(width: 100, title: "Color"),
                headerTile(width: 100, title: "Size"),
                headerTile(width: 100, title: "MRP"),

              ],
            ),
          ),
          Container(
            height: 2,
            color: Colors.grey.shade300,
          ),
        ],
      );
    } else {
      Color listBgClr = Color(0xffe5edf2);

      if ((index & 1) == 0) {
        // even
        listBgClr = Color(0xffe5edf2);
      } else {
        // odd
        listBgClr = Colors.white;
      }
      int indx = index - 1;
      return accountsEntryList(index: indx, listBgClr: listBgClr);
    }
  }
TextStyle returnListTextStyle() {
  return GoogleFonts.lato(fontSize: 14, fontWeight: FontWeight.w400);
}

Container recordTile({required double width, required String value}) {
  return Container(
    width: width,
    color: Colors.transparent,
    child: Padding(
      padding: const EdgeInsets.only(left: 0),
      child: Text(value, style: returnListTextStyle(),textAlign: TextAlign.center,),
    ),
  );
}
  Widget accountsEntryList({required int index, required Color listBgClr}) {
      return Container(
        height: 50,
        color: listBgClr,
        child: Row(
          children: [
            recordTile(
              width: 80,
              value: (index + 1).toString() ?? "N/A",
            ),
            recordTile(
              width: 150,
              value: voucherDetailModel?.data?[index].stockOutDateTime ?? "N/A",
            ), recordTile(
              width: 150,
              value: voucherDetailModel?.data?[index].warehouseLocation ?? "N/A",
            ),
            recordTile(
              width: 150,
              value: voucherDetailModel?.data?[index].barcode ?? "N/A",
            ),
           
            recordTile(
              width: 100,
              value: voucherDetailModel?.data?[index].article ?? "N/A",
            ),
            recordTile(
              width: 150,
              value: voucherDetailModel?.data?[index].articleDesc?? "N/A",
            ),
             recordTile(
              width: 100,
              value: (voucherDetailModel?.data?[index].qty ?? 0).toString(),
            ),
            recordTile(
                width: 100, value:voucherDetailModel?.data?[index].colorName ?? "N/A"),
            recordTile(
              width: 100,
              value: voucherDetailModel?.data?[index].sizeName ?? "N/A",
            ),
             recordTile(
              width: 100,
              value: (voucherDetailModel?.data?[index].mrp ?? 0).toString(),
            ),
          ],
        ),
      );
    
  }
    @override
  void onHTTPError({required int requestCode, required String response}) {
    // TODO: implement onHTTPError
  }
  
  @override
  void onHTTPResponse({required int requestCode, required String response}) {
     try {
      switch (requestCode) {
 
         case reqGetOutBarcodeDetails:


           voucherDetailModel = VoulcherInfoModel.fromJson(jsonDecode(response));
          switch (voucherDetailModel!.errorCode) {
            case 1:
              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : voucherDetailModel?.errorDesc??""  ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
              
            case 0:

          setState(() {
            
          });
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
}

