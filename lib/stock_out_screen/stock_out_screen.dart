import 'dart:convert';
import 'dart:io';

import 'package:ce_stock/add_quantity_screen/job_model/quantity_model.dart' show QuantityModel;
import 'package:ce_stock/stock_screen/job_model/job_model.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image/image.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ce_stock/stock_screen/job_model/customer_model.dart';
import 'package:ce_stock/login_screen/sign_in_error/sign_in_error.dart';
import 'package:ce_stock/network/network_class.dart';
import 'package:ce_stock/network/network_response.dart';
import 'package:ce_stock/network/web_urls.dart';
import 'package:ce_stock/pop_up/view/pop_up_information_view.dart';
import 'package:ce_stock/utils/constant.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image/image.dart' as img; // Import for image compression
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';



class StockOutScreen extends StatefulWidget  {
  @override
  _StockOutScreenState createState() => _StockOutScreenState();
}

class _StockOutScreenState extends State<StockOutScreen>  implements NetworkResponse{
  final _formKey = GlobalKey<FormState>();
  TextEditingController taskTitleController = TextEditingController();
    TextEditingController _customerController = TextEditingController();
  TextEditingController productDetailController = TextEditingController();
  TextEditingController jobSeriesController = TextEditingController();
  TextEditingController productSerialcontroller = TextEditingController();
  TextEditingController workEstimateController = TextEditingController();

    TextEditingController startDateController = TextEditingController();
    TextEditingController voucherNoController = TextEditingController();

    TextEditingController remarksController = TextEditingController();

  TextEditingController assignedByController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime startDate = DateTime.now();
  DateTime? remarks;
  String? priority;
  String? assignedTo;
   String? priorityCode;
  String? assignedToCode;
  List<XFile>? attachedFiles = [];
  String? jobType;
    String? jobTypeCode;
    String? statusValue;
      final FocusNode _productBarcodeFocusNode = FocusNode();

  final List<String> priorities = [];
  final List<String> employees = [];
  List<String> jobTypeCodes = [];
  List<String> jobTypeValues = [];
    List<String> userCodes = [];
  List<String> userValues = [];
    List<String> statusValues = [];
    List<String> locationValues = [];
    List<String> locationCodeValues = [];

  String? customerCode;
  String? customerAccountCode;
  String? customerName;
  String? customerMobile;
  String? locationCode;
  String? locationValue;

    List<String> customerCodes = [];
    List<String> customerAccountCodes = [];
    List<String> customerNames = [];
        List<String> customerNamesMobile = [];

    List<String> customerMobiles = [];

  String? _scannedSerialNumber;
  final MobileScannerController _scannerController = MobileScannerController();

  final ImagePicker _picker = ImagePicker();
     final EncryptedSharedPreferences encryptedSharedPreferences = EncryptedSharedPreferences();
       String? productSerialImagePath = null;
  String? productImagePath = null;
      bool _serialImageVisible = false; 
void _showError(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message, style: TextStyle(color: Colors.white)), backgroundColor: Colors.red),
  );
}
    final FlutterTts flutterTts = FlutterTts();
  void _selectAllText() {
    setState(() {
      productSerialcontroller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: productSerialcontroller.text.length,
      );
    });
  }

Future<void> _initializeTts() async {
    await flutterTts.setLanguage("en-US"); // Set the language
    await flutterTts.setPitch(1.0); // Set the pitch (optional)
    await flutterTts.setSpeechRate(0.5);
   // Set the speech rate (optional)
  }
 void _navigateToVisitorDetailsScreen(String phoneNumber) async {
  //  final result = await Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     builder: (context) => AddCustomerScreen(false,null, phoneNumber),
  //   ),
  // );

  // if (result != null) {
  //   // Handle the returned Name and Address

  //   final mobile = result['mobile'];
  //   // final address = result['company'];
  //          _customerController.text = mobile;
  // //  _customerController.text = address;
  //  callGetVisitorByMobileApi(_customerController.text);
  //            Future.delayed(const Duration(seconds: 3)).then((val) { 

  //  setState(() {
  //  });
  //            });
  //   print('Name: $mobile');
  // }
}
 void callGetStockNewVoucherNoApi() async {
         Map<String, dynamic> map = {
      };
      NetworkClass.fromNetworkClass(getStockNewVoucherNo, this, reqGetStockNewVoucherNo, map)
          .callGetServiceWithToken(context, true);
    }
    QuantityModel? _quantityModel;

    List<QuantityModel?> _quantityModelArray = [];

     void reqGetBarcodeDetailsAPI(String barcode) async {
         Map<String, dynamic> map = {
      };
      NetworkClass.fromNetworkClass(getBarcodeForTransfer + barcode, this, reqGetBarcodeForTransfer, map)
          .callGetServiceWithToken(context, true);
    }
         void callSaveNewLocationApi(String location) async {
      //   var clientInfo = await ClientInformation.fetch();


       
    // ClientInformation info = await ClientInformation.fetch();
        
         Map<String, dynamic> map = {
             "newLocation": location,


        
      };

      NetworkClass.fromNetworkClass(saveNewLocation, this, reqSaveNewLocation, map)
          .callPostServiceToken(context, true);

    
          
   
    }  

    void callGetStatusApi({bool? fromHome}) async {
      if (fromHome == true)
      {
      var location = await encryptedSharedPreferences.getString(LOCTION_VALUE);
          locationValue = location;

      }
         Map<String, dynamic> map = {
      };
      NetworkClass.fromNetworkClass(getLocation, this, reqGetLocation, map)
          .callGetServiceWithToken(context, true);

    }

    StockVoucherModel? _stockVoucherModel;
    LocationModel? _locationModel;

CustomerModel? _customerModel;
var workEstimate = 0;
     void callSaveStockVoucherApi() async {
      //   var clientInfo = await ClientInformation.fetch();

var data = [];


         for (var item in _quantityModelArray!) {
   // Convert code to string
         Map<String, dynamic> mapData = {
  "barCode": item?.data?[0].barcode,
  "remarks": remarksController.text ,


        
      };
      data.add(mapData);
  // Handle null values safely
    }
    // ClientInformation info = await ClientInformation.fetch();
        print("Data Main:");
         print(data);
         Map<String, dynamic> map = {
  "data": data
      };

      NetworkClass.fromNetworkClass(saveStockOutBulk, this, reqSaveStockOutBulk, map)
          .callPostServiceToken(context, true);

    
          
   
    }   
     int? jobID;
     int? transID;
          void callUploadProductImageApi() async {
                Map<String, dynamic> map = {
  "jobId": jobID ?? 0,
"transId" : transID ?? 0,
"productImage" : productbase64 ?? ""
      };

      NetworkClass.fromNetworkClass(addProductImage, this, reqAddProductImage, map)
          .callPostServiceToken(context, true);
    }
         void callUploadProductSerialImageApi() async {
                Map<String, dynamic> map = {
  "jobId": jobID ?? 0,
"transId" : transID ?? 0,
"serialImage" : serialbase64 ?? ""
      };

      NetworkClass.fromNetworkClass(addSerialImage, this, reqAddSerialImage, map)
          .callPostServiceToken(context, true);
    }
      @override
  void onHTTPError({required int requestCode, required String response}) {
    // TODO: implement onHTTPError
  }
  
  @override
  void onHTTPResponse({required int requestCode, required String response}) {
     try {
      switch (requestCode) {
        case reqSaveNewLocation:
             var data = jsonDecode(response);
            
          switch (data["errorCode"]) {
            case 1:
    Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : data["errorDesc"] ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
          
              
            case 0:
              ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text( data["errorDesc"], style: TextStyle(color: Colors.white)), backgroundColor: Colors.green),
  );
            locationValue = locationController.text;
             encryptedSharedPreferences.setString(
           LOCTION_VALUE, locationValue ?? "");

               callGetStatusApi();
              break;
            default:
              throw  SignInError("Error in Data");
          }
        case reqSaveStockOutBulk:
          var data = jsonDecode(response);
            
          switch (data["errorCode"]) {
            case 1:
    Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : data["errorDesc"] ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
          
              
            case 0:
               Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpConfirmationView(
                    popUpTitle: "Sucess",
                    popupDes : data["errorDesc"] ,
                    voidCallback: () {
                      Navigator.pop(context);
                       Navigator.pop(context);
                    },
                  )));
              break;
            default:
              throw  SignInError("Error in Data");
          }

        case reqAddSerialImage:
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
              if (productbase64 != null)
              {
                callUploadProductImageApi();
              }
              else
              {
                   Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpConfirmationView(
                    popUpTitle: "Sucess",
                    popupDes : data["msg"] ,
                    voidCallback: () {
                      Navigator.pop(context);
                       Navigator.pop(context);
                    },
                  )));
              }
          
         
              break;
            default:
              throw  SignInError("Error in Data");
          }
             case reqAddTask:   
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
             Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpConfirmationView(
                    popUpTitle: "Sucess",
                    popupDes : data["msg"] ,
                    voidCallback: () {
                      Navigator.pop(context);
                       Navigator.pop(context);
                    },
                  )));
         
              break;
            default:
              throw  SignInError("Error in Data");
          }
        case reqGetStockNewVoucherNo:
          _stockVoucherModel = StockVoucherModel.fromJson(jsonDecode(response));
          switch (_stockVoucherModel!.errorCode) {
            case 1:
              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : _stockVoucherModel!.errorDesc??""  ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
              
            case 0:
             voucherNoController.text = (_stockVoucherModel?.newVoucherNo ?? 0).toString();
 
      
          setState(() {
            
          });
              break;
            default:
              throw  SignInError("Error in Data");
          }
case reqGetLocation:
     _locationModel = LocationModel.fromJson(jsonDecode(response));
          switch (_locationModel!.errorCode)  {
            case 1:
              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : _locationModel!.errorDesc??""  ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
              
            case 0:
locationValues = [];
locationCodeValues = [];

  for (var item in _locationModel!.data!) {
   // Convert code to string
      locationValues.add(item!.location ?? '');
      locationCodeValues.add((item!.locationid ?? 0).toString());  // Handle null values safely
    }
    if (locationValues.length > 0)
    {

//           encryptedSharedPreferences.getString(LOCTION_VALUE).then((String value) {
// locationValue = value;
//           });
if ((locationValue == null) || (locationValue == ""))
{
locationValue = locationValues[0];
 encryptedSharedPreferences.setString(
           LOCTION_VALUE, locationValue ?? "");

}

    }

      
          setState(() {
            
          });
              break;
            default:
              throw  SignInError("Error in Data");
          }
 case reqGetCustomerMst:
   _customerModel = CustomerModel.fromJson(jsonDecode(response));
          switch (_customerModel!.code) {
            case 1:
          customerCode = null;
   customerAccountCode = null;
  customerName = null;
   customerMobile = null;

     customerCodes = [];
   customerAccountCodes = [];
     customerNames = [];
     customerMobiles = [];
   Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpInfoView(
                    popUpTitle: "Alert",
                    popupDes : "No Customer Available you want to add?" ,
                    voidCallback: () {
                      Navigator.pop(context);
                     
                    }, voidCallbackYes: () { 
                   //   contactNumberSend
                     Navigator.pop(context);

                   _navigateToVisitorDetailsScreen(_customerController.text);
                     },
                  )));
           
                 setState(() {
            
          });
            case 0:
       customerCode = null;
   customerAccountCode = null;
  customerName = null;
   customerMobile = null;

     customerCodes = [];
   customerAccountCodes = [];
     customerNames = [];
     customerMobiles = [];

  for (var item in _customerModel!.data!) {
   // Convert code to string
      customerCodes.add(item!.code.toString() );
    customerAccountCodes.add(item!.accountCode ?? '');
    customerNames.add(item!.name ?? '');
    customerNamesMobile.add((item!.name ?? '').trim() + " (" + (item!.mobileNo ?? '').trim() + ")");
customerMobiles.add(item!.mobileNo ?? '');
  // Handle null values safely
    }
                       
                       if (_customerModel!.data!.length > 0)
                       {
                      customerName = customerNames[0];
                      taskTitleController.text = customerNames[0];
                      customerCode = customerCodes[0]  ;
                      customerMobile = customerMobiles[0]  ;
                      customerAccountCode = customerAccountCodes[0]  ;

                       }
    

      
          setState(() {
            
          });
              break;
            default:
              throw  SignInError("Error in Data");
          }
        case reqGetBarcodeForTransfer:
            _quantityModel = QuantityModel.fromJson(jsonDecode(response));
          switch (_quantityModel!.errorCode) {
            case 1:
              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : _quantityModel!.errorDesc??""  ,
                    voidCallback:    () {
                      
                      Navigator.pop(context);
                      _selectAllText();
                    },
                  )));
              
            case 0:
             productSerialcontroller.text = "";
            _quantityModelArray.add(_quantityModel);
 _speak();
      
          setState(() {
            
          });
              break;
            default:
              throw  SignInError("Error in Data");
          } 
         case reqAddEditJobCard:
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
            jobID = data["jobId"];
            transID = data["transId"];
            if (serialbase64 != null){
            callUploadProductSerialImageApi();

            }
            else
            {
              if (productbase64 != null)
              {
                callUploadProductImageApi();
              }
              else
              {
                   Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpConfirmationView(
                    popUpTitle: "Sucess",
                    popupDes : data["msg"] ,
                    voidCallback: () {
                      Navigator.pop(context);
                       Navigator.pop(context);
                    },
                  )));
              }

            }

         
         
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
  void initState() {
   // callTaskApi();
   _productBarcodeFocusNode.requestFocus();
    _initializeTts();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(startDate!);
                //         startDateController.text = formattedDate;
startDateController.text = formattedDate;

    // Future.delayed(const Duration(seconds: 1)).then((val) { 
    //     callGetStockNewVoucherNoApi();
    //    callGetStatusApi(fromHome: true);
    //              });
   
    // TODO: implement initState
    super.initState();
  }
   Future<void> _speak() async {
    await flutterTts.speak("OK");
  }
    Future<void> _speakRemarks() async {
    await flutterTts.speak("Please add Remarks");
  }
  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }
  Future<File> compressImage(File file) async {
    // Read the image file
    final bytes = await file.readAsBytes();
    img.Image? image = img.decodeImage(bytes);

    if (image != null) {
      // Resize and compress the image
      img.Image resizedImage = img.copyResize(image, width: 800); // Resize to 800px width
      final compressedBytes = img.encodeJpg(resizedImage, quality: 80); // Compress with 80% quality

      // Write to a new file
      final compressedFile = File('${file.path}_compressed.jpg');
      await compressedFile.writeAsBytes(compressedBytes);

      return compressedFile;
    } else {
      throw Exception("Unable to decode image");
    }
  }
    File? _serialImage;
    String? serialbase64;
        File? _productImage;
    String? productbase64;


  TextEditingController locationController = TextEditingController();

 void callAddLocationApi() async {
      
         Map<String, dynamic> map = {
      
          // "transId": taskId,
  // "jobStatus": selectedStatus ,
  // "reason" : reasonController.text
      };

      NetworkClass.fromNetworkClass(jobCardUpdate, this, reqJobCardUpdate, map)
          .callPostServiceToken(context, true);

    
          
   
    }



      final FocusNode _contactNumberFocusNode = FocusNode();
Widget _buildImagePicker(String label, File? image, VoidCallback onTap) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade700,
        ),
      ),
      SizedBox(height: 8),
      GestureDetector(
        onTap: onTap,
        child: Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade400,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
            image: image != null
                ? DecorationImage(
                    image: FileImage(image),
                    fit: BoxFit.fitHeight,
                  )
                : null,
          ),
          child: image == null
              ? Center(
                  child: Text(
                    'Tap to select image',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                )
              : null,
        ),
      ),
    ],
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Out Stock',style: TextStyle(color: Colors.white),),
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          

             
      
              
                  SizedBox(height: 16),
         
 
                                     SizedBox(height: 16),

                    TextFormField(
                      focusNode: _productBarcodeFocusNode,
                    onFieldSubmitted : (value) {
                        if (_formKey.currentState!.validate()) {
                       if (_quantityModelArray.length > 0)
                       {
                      var sameBarcode = false;   
                 for (var i = 0; i < _quantityModelArray.length; i++) {

                   if (_quantityModelArray[i]?.data?[0].barcode == productSerialcontroller.text)
                   {
                    sameBarcode = true;
                     
                   }
                 
                       


                     }
                       if (sameBarcode == true)
                   {
                        Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : "You have already added this barcode to the list"  ,
                    voidCallback: () {
                      Navigator.pop(context);
                      _selectAllText();
                    },
                  )));

                   }
                   else
                   {
                    reqGetBarcodeDetailsAPI(productSerialcontroller.text);

                   }
                       }
                       else
                       {
                    reqGetBarcodeDetailsAPI(productSerialcontroller.text);

                       }

                   _productBarcodeFocusNode.requestFocus();


                    
                     }
                    },  
                  controller: productSerialcontroller,
                  decoration: InputDecoration(
                    labelText: 'Product Barcode',
                    border: OutlineInputBorder(),
                      suffixIcon:
                 IconButton(
                    icon: Icon(Icons.qr_code_scanner),
                    color: themeColor,
                    tooltip: 'Scan Bar Code',
                    onPressed: () async {

String? res = await SimpleBarcodeScanner.scanBarcode(
                  context,
                  barcodeAppBar: const BarcodeAppBar(
                    appBarTitle: 'Scan',
                    centerTitle: false,
                    enableBackButton: true,
                    backButtonIcon: Icon(Icons.arrow_back_ios),
                  ),
                  isShowFlashIcon: true,
                  delayMillis: 2000,
                  cameraFace: CameraFace.back,
                );
                setState(() {
                  if (res != "-1")
                  {
                  productSerialcontroller.text = res as String;
   if (_quantityModelArray.length > 0)
                       {
                      var sameBarcode = false;   
                 for (var i = 0; i < _quantityModelArray.length; i++) {

                   if (_quantityModelArray[i]?.data?[0].barcode == productSerialcontroller.text)
                   {
                    sameBarcode = true;
                     
                   }
            
                     }
                       if (sameBarcode == true)
                   {
                        Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : "You have already added this barcode to the list"  ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));

                   }
                   else
                   {
                                         reqGetBarcodeDetailsAPI(productSerialcontroller.text);

                   }
                       }
                       else
                       {
                    reqGetBarcodeDetailsAPI(productSerialcontroller.text);

                       }
               _productBarcodeFocusNode.requestFocus();

                  }
                });
              },
                  )
                  ),
                 
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return 'Please enter a Product Serial No';
                  //   }
                  //   return null;
                  // },
                ),
                            //  SizedBox(height: 16,),

  
                          _quantityModelArray.length == 0 ? SizedBox() :  SizedBox(height: 24),
                    _quantityModelArray.length == 0 ? SizedBox() : SingleChildScrollView(child: gridView()),
              
                 SizedBox(height: 24),
TextFormField(
  controller: remarksController,
  style: const TextStyle(fontSize: 18), // Optional: larger text
  minLines: 1, // Minimum number of lines to show
  maxLines: null, // Makes it grow as user types
  keyboardType: TextInputType.multiline, // Allows multiline input
  decoration: const InputDecoration(
    labelText: 'Remarks',
    labelStyle: TextStyle(fontSize: 18),
    border: OutlineInputBorder(),
    contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
  ),
),

                 SizedBox(height: 24),

                // Submit Button
               _quantityModelArray.length == 0 ? SizedBox() : Center(
                  child: ElevatedButton(
                    onPressed: () {
                     if (_formKey.currentState!.validate()) {
                       if (_quantityModelArray.length > 0)
                       {
                         if (remarksController.text != "")
                         {
callSaveStockVoucherApi();
                         }
                         else
                         {
                           _speakRemarks();
                        _showError(context, "Please add Remarks");

                         }

                       }
                       else
                       {
                         _showError(context, "Add barcode first");
                       }
 
                       
                     }
                    },
                    child: Text('Submit'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: themeColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

    Widget gridView() {

      return _quantityModelArray.length == 0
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
                      width: 980,
                      color: Colors.white,
                      child: ListView.builder(
                        itemCount: (_quantityModelArray?.length ?? 0) + 1,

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
                headerTile(width: 150, title: "Barcode"),
                headerTile(width: 100, title: "Article"),
                headerTile(width: 150, title: "Article Description"),
                headerTile(width: 100, title: "Quantity"),
                headerTile(width: 100, title: "Color"),
                headerTile(width: 100, title: "Size"),
                headerTile(width: 100, title: "MRP"),
                headerTile(width: 100, title: "Action"),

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
      
      // Color listBgClr = Color(0xffe5edf2);

      // if ((index & 1) == 0) {
      //   // even
      //   listBgClr = Color(0xffe5edf2);
      // } else {
      //   // odd
      //   listBgClr = Colors.white;
      // }
      int indx = index - 1;
      return accountsEntryList(index: indx);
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
  Widget accountsEntryList({required int index}) {
      return Container(
        height: 50,
        // color: listBgClr,
        child: Row(
          children: [
            recordTile(
              width: 80,
              value: (index + 1).toString() ?? "N/A",
            ),
           
            recordTile(
              width: 150,
              value: _quantityModelArray[index]?.data?[0].barcode ?? "N/A",
            ),
           
            recordTile(
              width: 100,
              value: _quantityModelArray[index]?.data?[0].article ?? "N/A",
            ),
            recordTile(
              width: 150,
              value: _quantityModelArray[index]?.data?[0].articleDesc?? "N/A",
            ),
             recordTile(
              width: 100,
              value: (_quantityModelArray[index]?.data?[0].quality ?? 0).toString(),
            ),
            recordTile(
                width: 100, value:_quantityModelArray[index]?.data?[0].colorName ?? "N/A"),
            recordTile(
              width: 100,
              value: _quantityModelArray[index]?.data?[0].sizeName ?? "N/A",
            ),
             recordTile(
              width: 100,
              value: (_quantityModelArray[index]?.data?[0].mrp ?? 0).toString(),
            ),
             Container(
               height: 70,
               width: 100,
               child: Center(
                 child: Padding(
                   padding: EdgeInsets.only(top: 7,bottom: 7),
                   child: GestureDetector(
                     onTap: (){
                         Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpInfoView(
                    popUpTitle: "Are you sure?",
                    popupDes : "you want to delete this item",
                    voidCallback: () {
                      
Navigator.pop(context);
                    }, voidCallbackYes: () { 
 _quantityModelArray.removeAt(index);
                       setState(() {
                         
                       });
                       Navigator.pop(context);
                     },
                  )));
                     },
                     child: Container(
                       color: Colors.black,
                       width: 80,
                       height: 50,
                       child: Center(child: Text('Delete',style: TextStyle(color: Colors.white)))),
                   ),
                 ),
               ),
             )
                     
                    ,
             
          ],
        ),
      );
    
  }



}
class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}