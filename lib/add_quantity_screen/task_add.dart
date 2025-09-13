import 'dart:convert';
import 'dart:io';
import 'dart:ui' as img;

import 'package:ce_stock/add_quantity_screen/job_model/quantity_model.dart';
import 'package:ce_stock/employee_list/model/customer_model.dart';
import 'package:ce_stock/full_image_view.dart';
import 'package:ce_stock/stock_screen/job_model/job_model.dart';
import 'package:ce_stock/stock_screen/task_add.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image/image.dart';
import 'package:image/image.dart' as img show encodeJpg;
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
class JobTypeModel {
  int? code;
  String? msg;
  List<Data>? data;

  JobTypeModel({this.code, this.msg, this.data});

  JobTypeModel.fromJson(Map<String, dynamic> json) {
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
  String? jobType;
  String? jobSeries;

  Data({this.jobType, this.jobSeries});

  Data.fromJson(Map<String, dynamic> json) {
    jobType = json['jobType'];
    jobSeries = json['jobSeries'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobType'] = this.jobType;
    data['jobSeries'] = this.jobSeries;
    return data;
  }
}

class UserModel {
  int? code;
  String? msg;
  List<DataUser>? data;

  UserModel({this.code, this.msg, this.data});

  UserModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <DataUser>[];
      json['data'].forEach((v) {
        data!.add(new DataUser.fromJson(v));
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

class DataUser {
  int? userID;
  String? userName;

  DataUser({this.userID, this.userName});

  DataUser.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    userName = json['userName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userID'] = this.userID;
    data['userName'] = this.userName;
    return data;
  }
}

class StatusModel {
  int? code;
  String? msg;
  List<DataStatus>? data;

  StatusModel({this.code, this.msg, this.data});

  StatusModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <DataStatus>[];
      json['data'].forEach((v) {
        data!.add(new DataStatus.fromJson(v));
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

class DataStatus {
  String? statusDesc;

  DataStatus({this.statusDesc});

  DataStatus.fromJson(Map<String, dynamic> json) {
    statusDesc = json['statusDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusDesc'] = this.statusDesc;
    return data;
  }
}



class AddQuantityScreen extends StatefulWidget  {

     AddQuantityScreen({super.key, required this.boxNo, required this.uniqueId, required this.location});

    final String boxNo; 
 final int uniqueId;
   String location; 

  @override
  _AddQuantityScreenState createState() => _AddQuantityScreenState();
}

class _AddQuantityScreenState extends State<AddQuantityScreen>  implements NetworkResponse{
  final _formKey = GlobalKey<FormState>();
  TextEditingController taskTitleController = TextEditingController();
    TextEditingController _customerController = TextEditingController();
  TextEditingController productDetailController = TextEditingController();
  TextEditingController jobSeriesController = TextEditingController();
  TextEditingController productSerialcontroller = TextEditingController();
  TextEditingController workEstimateController = TextEditingController();

    TextEditingController startDateController = TextEditingController();
    TextEditingController voucherNoController = TextEditingController();

    TextEditingController targetDateController = TextEditingController();

  TextEditingController assignedByController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime startDate = DateTime.now();
  DateTime? targetDate;
  String? priority;
  String? assignedTo;
   String? priorityCode;
  String? assignedToCode;
  List<XFile>? attachedFiles = [];
  String? jobType;
    String? jobTypeCode;
    String? statusValue;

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
 VoulcherInfoModel? voucherDetailModel;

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

Future<void> _initializeTts() async {
    await flutterTts.setLanguage("en-US"); // Set the language
    await flutterTts.setPitch(1.0); // Set the pitch (optional)
    await flutterTts.setSpeechRate(0.5);
   // Set the speech rate (optional)
  }
    Future<void> _speak() async {
    await flutterTts.speak("OK");
  }
    void _selectAllText() {
    setState(() {
      productSerialcontroller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: productSerialcontroller.text.length,
      );
    });
  }
     void callSaveDataApi() async {
      //   var clientInfo = await ClientInformation.fetch();

var data = [];


         for (var item in _quantityModelArray!) {
   // Convert code to string
         Map<String, dynamic> mapData = {
  "barcode": item?.data?[0].barcode,
  "artCode": item?.data?[0].articleCode,
  "colorCode": item?.data?[0].colorCode,
  "sizeCode":item?.data?[0].sizeCode,
  "qty": item?.data?[0].quality,
  "mrp":  item?.data?[0].mrp,
  "sizeMapTransID": item?.data?[0].sizeMapTransID,


        
      };
      data.add(mapData);
  // Handle null values safely
    }
    // ClientInformation info = await ClientInformation.fetch();
        
         Map<String, dynamic> map = {
           "uniqueId": widget.uniqueId,
             "stockLocation": locationValue,
  "data": data
      };

      NetworkClass.fromNetworkClass(newBulkSaveStockdetails, this, reqNewBulkSaveStockdetails, map)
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
 void callGetStockNewVoucherNoApi(String barcode) async {
         Map<String, dynamic> map = {
      };
      NetworkClass.fromNetworkClass(getBarcodeDetails + barcode, this, reqGetBarcodeDetails, map)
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

    void callGetBarcodeDetailApi() async {
  
         Map<String, dynamic> map = {
      };
      NetworkClass.fromNetworkClass(getBarcodeDetails + productSerialcontroller.text, this, reqGetBarcodeDetails, map)
          .callGetServiceWithToken(context, true);

    }

    late JobTypeModel? _jobTypeModel;
    QuantityModel? _quantityModel;
        List<QuantityModel?> _quantityModelArray = [];

    late UserModel? _userModel;
         StatusModel? _statusModel;
    LocationModel? _locationModel;

CustomerModel? _customerModel;
var workEstimate = 0;
  void getStockVoucherListWithIdAPI() async {  
    await Future.delayed(Duration(seconds: 1));

      NetworkClass.fromNetworkClass(  getStockVoucherListWithId + widget.uniqueId.toString(), this, reqGetStockVoucherListsWithId, {})
          .callGetServiceWithToken(context, true);
    }
     void callSaveStockVoucherApi() async {
      //   var clientInfo = await ClientInformation.fetch();
    // ClientInformation info = await ClientInformation.fetch();
        
         Map<String, dynamic> map = {
           "uniqueId": widget.uniqueId,
  "barcode": _quantityModel?.data?[0].barcode,
  "artCode": _quantityModel?.data?[0].articleCode,
  "colorCode": _quantityModel?.data?[0].colorCode,
  "sizeCode":_quantityModel?.data?[0].sizeCode,
  "qty": _quantityModel?.data?[0].quality,
  "mrp":  _quantityModel?.data?[0].mrp,
  "sizeMapTransID": _quantityModel?.data?[0].sizeMapTransID,


        
      };

      NetworkClass.fromNetworkClass(saveStockDetails, this, reqSaveStockDetails, map)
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
          case reqNewBulkSaveStockdetails:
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
            widget.location = locationValue ?? "";
          //    encryptedSharedPreferences.setString(
          //  LOCTION_VALUE, locationValue ?? "");

               callGetStatusApi();
              break;
            default:
              throw  SignInError("Error in Data");
          }
            case reqGetStockVoucherListsWithId:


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
               for (var i = 0; i < (voucherDetailModel?.data?.length ?? 0); i++) {
              _quantityModelArray.add( QuantityModel(data: [QuantityData(barcode: voucherDetailModel?.data?[i].barcode,
                      articleDescArticleCode: voucherDetailModel?.data?[i].articleCode, articleCode: voucherDetailModel?.data?[i].articleCode,
                       article: voucherDetailModel?.data?[i].article, articleDesc: voucherDetailModel?.data?[i].article, 
                       colorCode: voucherDetailModel?.data?[i].colorCode, colorName: voucherDetailModel?.data?[i].colorName, 
                       sizeCode: voucherDetailModel?.data?[i].sizeCode, sizeName: voucherDetailModel?.data?[i].sizeName,
                        quality: voucherDetailModel?.data?[i].qty, mrp: voucherDetailModel?.data?[i].mrp,
                         sizeMapTransID: voucherDetailModel?.data?[i].sizeMapTransID, errorCode: 0, 
                         errorDesc: "")]));
                
                     }

          setState(() {
            
          });
              break;
            default:
              throw  SignInError("Error in Data");
          }
        case reqSaveStockDetails:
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
        case reqGetBarcodeDetails:
          _quantityModel = QuantityModel.fromJson(jsonDecode(response));
          switch (_quantityModel!.errorCode) {
            case 1:
              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : _quantityModel!.errorDesc??""  ,
                    voidCallback: () {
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
case reqGetLocation:
     _locationModel = LocationModel.fromJson(jsonDecode(response));
          switch (_locationModel!.errorCode) {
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
    locationValue =  widget.location;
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
    _productBarcodeFocusNode.requestFocus();
   // callTaskApi();
   _initializeTts();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(startDate!);
                //         startDateController.text = formattedDate;
startDateController.text = formattedDate;
voucherNoController.text = widget.boxNo;
    Future.delayed(const Duration(seconds: 1)).then((val) { 
getStockVoucherListWithIdAPI();
callGetStatusApi();
        // callGetStockNewVoucherNoApi();
       
                 });
   
    // TODO: implement initState
    super.initState();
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
  Future<void> _pickProductImage() async {
  final ImagePicker picker = ImagePicker();

  // Show a dialog to let the user choose the source
  showModalBottomSheet(
    context: context,
    builder: (BuildContext context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20,),
          ListTile(
            leading: Icon(Icons.camera_alt),
            title: Text("Take Photo"),
            onTap: () async {
              Navigator.pop(context); // Close the bottom sheet
              final XFile? pickedImage =
                  await picker.pickImage(source: ImageSource.camera);
              if (pickedImage != null) {
                
                  final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
      
      );
             if (croppedFile != null)
             {
                final compressedFile = await compressImage(File(croppedFile.path));
                  setState(() {
                  _productImage = File(croppedFile.path);
                   productbase64 = convertToBase64(_productImage!);
              //     uploadImage(stringImage);
               //   context.read<ProfileScreenBloc>().updateProfilePic(stringImage);
                });
             }
              
              }
            },
          ),
          ListTile(
            leading: Icon(Icons.photo_library),
            title: Text("Choose from Gallery"),
            onTap: () async {
              Navigator.pop(context); // Close the bottom sheet
              final XFile? pickedImage =
                  await picker.pickImage(source: ImageSource.gallery);
              if (pickedImage != null)  {
                
                  final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
      
      );
             if (croppedFile != null)
             {
                final compressedFile = await compressImage(File(croppedFile.path));
                  setState(() {
                  _productImage = File(croppedFile.path);
                   productbase64 = convertToBase64(_productImage!);
              //     uploadImage(stringImage);
               //   context.read<ProfileScreenBloc>().updateProfilePic(stringImage);
                });
             }
              
              }
            },
          ),
             SizedBox(height: 20,),
        ],
      );
    },
  );
}
  dynamic convertToBase64(File file) {
    List<int> imageBytes = file.readAsBytesSync();
    String base64Image = base64Encode(imageBytes);

    return base64Image;
  }
  Future<void> _pickSerialImage() async {
  final ImagePicker picker = ImagePicker();

  // Show a dialog to let the user choose the source
  showModalBottomSheet(
    context: context,
    builder: (BuildContext context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20,),
          ListTile(
            leading: Icon(Icons.camera_alt),
            title: Text("Take Photo"),
            onTap: () async {
              Navigator.pop(context); // Close the bottom sheet
              final XFile? pickedImage =
                  await picker.pickImage(source: ImageSource.camera);
              if (pickedImage != null) {
                
                  final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
      
      );
             if (croppedFile != null)
             {
                final compressedFile = await compressImage(File(croppedFile.path));
                  setState(() {
                  _serialImage = File(croppedFile.path);
                   serialbase64 = convertToBase64(_serialImage!);
              //     uploadImage(stringImage);
               //   context.read<ProfileScreenBloc>().updateProfilePic(stringImage);
                });
             }
              
              }
            },
          ),
          ListTile(
            leading: Icon(Icons.photo_library),
            title: Text("Choose from Gallery"),
            onTap: () async {
              Navigator.pop(context); // Close the bottom sheet
              final XFile? pickedImage =
                  await picker.pickImage(source: ImageSource.gallery);
              if (pickedImage != null)  {
                
                  final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
      
      );
             if (croppedFile != null)
             {
                final compressedFile = await compressImage(File(croppedFile.path));
                  setState(() {
                  _serialImage = File(croppedFile.path);
                   serialbase64 = convertToBase64(_serialImage!);
              //     uploadImage(stringImage);
               //   context.read<ProfileScreenBloc>().updateProfilePic(stringImage);
                });
             }
              
              }
            },
          ),
             SizedBox(height: 20,),
        ],
      );
    },
  );
}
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
  void _showEnterReasonDialog(BuildContext context) {
    locationController.text = "";
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Add Location',textAlign: TextAlign.center,),
          content: Form(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Styled Dropdown Button to select a user
           
                           SizedBox(height: 20),
                    Padding(
            padding: EdgeInsets.only(left: 10,right: 10),
            child: TextFormField(
                            inputFormatters: [UpperCaseTextFormatter()],

                      controller: locationController,
                      decoration: InputDecoration(
                        labelText: 'Location',
                        border: OutlineInputBorder(),
                      ),
                      validator:  (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter location';
                        }
                        return null;
                      } ,
                    ),
                    ),
                SizedBox(height: 30),
            
                // Submit Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [ElevatedButton(
                               style:   ElevatedButton.styleFrom(
                        backgroundColor: themeColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                      )
                   , 
                    onPressed: () {
                  
                    
                          if (locationController.text == "")
                  
                          {
                                _showError(context, 'Please enter location.');
                  
                  
                          }
                          else{
                             Navigator.of(context).pop();
                    Future.delayed(const Duration(seconds: 1)).then((val) { 
                  
                    callSaveNewLocationApi(locationController.text);
                      });
                          }
                          
                        
                       
                  
                    },
                    child: Text('Submit',style: TextStyle(color: Colors.white),),
                  ),ElevatedButton(
                               style:   ElevatedButton.styleFrom(
                        backgroundColor: themeColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                      )
                   , 
                    onPressed: () {
                  
                    
                          
                                                     Navigator.of(context).pop();

                       
                  
                    },
                    child: Text('Cancel',style: TextStyle(color: Colors.white),),
                  )]
                ),
              ],
            ),
          ),
        );
      },
    );
  }

    void callGetVisitorByMobileApi(String value) async {
            Map<String, dynamic> map = {
              "mobileNo": value
      };
      // contactNumberSend = value;
setState(() {
  
});
      NetworkClass.fromNetworkClass( getCustomerMst, this, reqGetCustomerMst, map)
          .callPostServiceToken(context, true);
    }
      final FocusNode _contactNumberFocusNode = FocusNode();
            final FocusNode _productBarcodeFocusNode = FocusNode();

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
Widget _buildTextFieldContactNumber(
    String label, TextEditingController controller) {
  return StatefulBuilder(
    builder: (context, setState) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: TextFormField(
          focusNode: _contactNumberFocusNode,
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly, // Only numeric input
            LengthLimitingTextInputFormatter(10),  // Limit to 10 digits
          ],
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(),
            suffixIcon: controller.text.length >= 10
                ? IconButton(
                    icon: Icon(Icons.share),
                    color: themeColor,
                    tooltip: 'Share Contact Number',
                    onPressed: () {
                      Share.share('Contact Number: $controller.text');
                    },
                  )
                : null,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return '$label is required';
            }
            if (value.length < 10) {
              return 'Enter a valid 10-digit contact number';
            }
            return null;
          },
          onChanged: (value) {
            setState(() {
              // Rebuilds the widget to show/hide the share button
            });
            if (value.length == 10) {
              _contactNumberFocusNode.unfocus();
              callGetVisitorByMobileApi(controller.text);

             
            }
          },
        ),
      );
    },
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Add Quantity',style: TextStyle(color: Colors.white),),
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
             
                // SizedBox(height: 10,),
                // // Task Title
                // TextFormField(
                //   controller: taskTitleController,
                //   decoration: InputDecoration(
                //     labelText: 'Job Series',
                //     border: OutlineInputBorder(),
                //   ),
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Please enter a task title';
                //     }
                //     return null;
                //   },
                // ),
                SizedBox(height: 16),

             
            

                // Start Date
                // GestureDetector(
                //   onTap: () async {
                //     DateTime? selectedStartDate = await showDatePicker(
                //       context: context,
                //       initialDate: DateTime.now(),
                //       firstDate: DateTime.now(),
                //       lastDate: DateTime(2101),
                //     );
                //     if (selectedStartDate != null) {
                //       setState(() {
                        
                //         startDate = selectedStartDate;
                //         String formattedDate = DateFormat('dd-MMM-yyyy').format(startDate!);
                //         startDateController.text = formattedDate;
                //       });
                //     }
                //   },
                //   child:
                //  AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: voucherNoController.text,

                //       decoration: InputDecoration(
                //         labelText: 'Box No',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   ),
                //                    SizedBox(height: 16),

                   AbsorbPointer(
                    child: TextFormField(
                      initialValue: widget.location,
                    // controller: startDateController,

                      decoration: InputDecoration(
                        labelText: 'Location',
                        border: OutlineInputBorder(),
                        hintText: startDate != null
                            ? '${startDate!.toLocal()}'.split(' ')[0]
                            : 'Select Location',
                      ),
                      validator: (value) {
                        if (startDate == null) {
                          return 'Please select a start date';
                        }
                        return null;
                      },
                    ),
                  ),
              //  ),
              
                  // SizedBox(height: 16),
                  // // // Priority Dropdown
                  // DropdownButtonFormField<String>(
                    
                  //   value: locationValue,
                  //   onChanged: (newValue) {
                  //     setState(() {
                  //       locationValue = newValue!;
                  //       locationCode = locationCodeValues[locationValues.indexOf(newValue!)]  ;
                  //       // jobSeriesController.text = jobTypeCode ?? "";

                  //     });
                  //   },
                  //   decoration: InputDecoration(
                  //     labelText: 'Location',
                  //     border: OutlineInputBorder(),
                  //   ),
                  //   items: locationValues
                  //       .map((jobType) => DropdownMenuItem(
                  //             value: jobType,
                  //             child: Text(jobType),
                  //           ))
                  //       .toList(),
                  //   validator: (value) {
                  //     if (value == null) {
                  //       return 'Please select a job type';
                  //     }
                  //     return null;
                  //   },
                  // ),
     
      
                          SizedBox(height: 16),
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [Expanded(
                                  //     flex: 9,
                                  //     child: Text(
                                  //                                 "Do you want to add new location ",
                                  //                                 style: TextStyle(fontSize: 18,color: themeColor,fontWeight: FontWeight.bold),
                                  //                                 textAlign: TextAlign.center,
                                                                  
                                  //                               ),
                                  //   ),
                                  //   Expanded(
                                  //     flex: 1,
                                  //     child: ElevatedButton(
                                  //                         onPressed: () {
                                                          
                                  //                            _showEnterReasonDialog(context);
                                               
                                                       
                                  //                         },
                                  //                         child: Text('+',style: TextStyle(fontSize: 18,color : Colors.white,fontWeight: FontWeight.bold),),
                                  //                         style: ElevatedButton.styleFrom(
                                  //                           backgroundColor: themeColor,
                                  //                           foregroundColor: Colors.white,
                                  //                           shape: RoundedRectangleBorder(
                                  //                             borderRadius: BorderRadius.circular(8),
                                  //                           ),
                                  //                           padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                  //                         ),
                                  //                       ),
                                  //   ),]
                                  // ),
 
                                    //  SizedBox(height: 16),

                    TextFormField(
                      focusNode: _productBarcodeFocusNode,
                      onFieldSubmitted: (value) {
                               if (_formKey.currentState!.validate()) {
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
                    callGetStockNewVoucherNoApi(productSerialcontroller.text);

                   }
                       }
                       else
                       {
                    callGetStockNewVoucherNoApi(productSerialcontroller.text);

                       }
                       _productBarcodeFocusNode.requestFocus();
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
                      callGetStockNewVoucherNoApi(productSerialcontroller.text);

                   }
                       }
                       else
                       {
                    callGetStockNewVoucherNoApi(productSerialcontroller.text);

                       }
                  }
                                         _productBarcodeFocusNode.requestFocus();

                });
              },
                  )
                  ),
                 
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a Product Barcode';
                    }
                    return null;
                  },
                ),
                // SizedBox(height: 16,),
    // Center(
    //               child: ElevatedButton(
    //                 onPressed: () {
    //                  if (_formKey.currentState!.validate()) {
    //      var sameBarcode = false;   
    //              for (var i = 0; i < _quantityModelArray.length; i++) {

    //                if (_quantityModelArray[i]?.data?[0].barcode == productSerialcontroller.text)
    //                {
    //                 sameBarcode = true;
                     
    //                }
                 
                       


    //                  }
    //                    if (sameBarcode == true)
    //                {
    //                     Navigator.of(context).push(PageRouteBuilder(
    //               opaque: false,
    //               pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
    //                 popUpTitle: "Error",
    //                 popupDes : "You have already added this barcode to the list"  ,
    //                 voidCallback: () {
    //                   Navigator.pop(context);
    //                 },
    //               )));

    //                }
    //                else
    //                {
    //                 callGetStockNewVoucherNoApi(productSerialcontroller.text);

    //                }
    //                    }
    //                    else
    //                    {
    //                 callGetStockNewVoucherNoApi(productSerialcontroller.text);

    //                    }
                    
    //                  }
    //                 ,
    //                 child: Text('Submit Barcode'),
    //                 style: ElevatedButton.styleFrom(
    //                   backgroundColor: themeColor,
    //                   foregroundColor: Colors.white,
    //                   shape: RoundedRectangleBorder(
    //                     borderRadius: BorderRadius.circular(8),
    //                   ),
    //                   padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
    //                 ),
    //               ),
    //             ),
            //      _quantityModel == null ? SizedBox() :    SizedBox(height: 16,),
            // _quantityModel == null ? SizedBox() :    Center(
            //   child: Text( "Product Detail",
            //                                                         style: TextStyle(fontSize: 26,color: themeColor,fontWeight: FontWeight.bold),
            //                                                         textAlign: TextAlign.center,
                                                                    
            //                                                       ),
            // ),
                                   SizedBox(height: 24),
                    _quantityModelArray.length == 0 ? SizedBox() : SingleChildScrollView(child: gridView()),
                    SizedBox(height: 24),

                
                // _quantityModel == null ? SizedBox() :  AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].barcode ?? "None",

                //       decoration: InputDecoration(
                //         labelText: 'Barcode',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   ),
                
                //                                         SizedBox(height: 10),

                //   _quantityModel == null ? SizedBox() : AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].articleCode ?? "None",

                //       decoration: InputDecoration(
                //         labelText: 'Article Code',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   ),
                //                                         SizedBox(height: 10),

                //            _quantityModel == null ? SizedBox() :    AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].article ?? "None",

                //       decoration: InputDecoration(
                //         labelText: 'Article',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   )   ,
                //                                         SizedBox(height: 10),

                //                _quantityModel == null ? SizedBox() :   AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].articleDesc ?? "None",

                //       decoration: InputDecoration(
                //         labelText: 'Article Description',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   )           ,
                //                                         SizedBox(height: 10),

                //                 _quantityModel == null ? SizedBox() :     AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].colorName ?? "None",

                //       decoration: InputDecoration(
                //         labelText: 'Color',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   )             ,
                //                                         SizedBox(height: 10),

                //                       _quantityModel == null ? SizedBox() :  AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].sizeName ?? "None",

                //       decoration: InputDecoration(
                //         labelText: 'Size',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   )          ,       SizedBox(height: 10),

                //                       _quantityModel == null ? SizedBox() :  AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].mrp.toString(),

                //       decoration: InputDecoration(
                //         labelText: 'MRP',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   )          ,
                //   SizedBox(height: 10),
                //                        _quantityModel == null ? SizedBox() :  AbsorbPointer(
                //     child: TextFormField(
                //     initialValue: _quantityModel?.data?[0].quality.toString(),

                //       decoration: InputDecoration(
                //         labelText: 'Quantity',
                //         border: OutlineInputBorder(),
                      
                //       ),
                //       validator: (value) {
                //         if (startDate == null) {
                //           return 'Please select a voucher no';
                //         }
                //         return null;
                //       },
                //     ),
                //   ) ,
                                         _quantityModelArray.length == 0 ? SizedBox() : SizedBox(height: 16,),
                                       _quantityModelArray.length == 0 ? SizedBox() :     Center(
                  child: ElevatedButton(
                    onPressed: () {
                      callSaveDataApi();
                    //  if (_formKey.currentState!.validate()) {
  //                        if ( serialbase64 == null) {
  //   _showError(context, 'Product Serial Image is required.');
  //   return;
  // }

  // if (productbase64 == null) {
  //   _showError(context, 'Product Image is required.');
  //   return;
  // }
               //     callSaveStockVoucherApi();

                      //  callSaveStockVoucherApi();
                        
                        // Process the form data
                        // showDialog(
                        //   context: context,
                        //   builder: (BuildContext context) {
                        //     return AlertDialog(
                        //       title: Text('Task Assigned'),
                        //       content: Text('Task has been successfully assigned to $assignedTo.'),
                        //       actions: [
                        //         TextButton(
                        //           onPressed: () {
                        //             Navigator.of(context).pop();
                        //            Navigator.of(context).pop();

                        //           },
                        //           child: Text('Done'),
                        //         ),
                        //       ],
                        //     );
                        //   },
                        // );
                    //  }
                    },
                    child: Text('Save',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w700),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: themeColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                  ))

            // _buildImagePicker(
            //   'Product Serial Image',
            //   _serialImage,
            //   _pickSerialImage,
            // ),
    
    //             SizedBox(height: 16),
    // TextFormField(
    //               controller: taskTitleController,
    //               decoration: InputDecoration(
    //                 labelText: 'Job Series',
    //                 border: OutlineInputBorder(),
    //               ),
    //               validator: (value) {
    //                 if (value == null || value.isEmpty) {
    //                   return 'Please enter a task title';
    //                 }
    //                 return null;
    //               },
    //             ),
           
  // TextFormField(
  //                 controller: taskTitleController,
  //                 decoration: InputDecoration(
  //                   labelText: 'Customer Mobile',
  //                   border: OutlineInputBorder(),
  //                 ),
  //                 validator: (value) {
  //                   if (value == null || value.isEmpty) {
  //                     return 'Please enter a task title';
  //                   }
  //                   return null;
  //                 },
  //               ),
      // SizedBox(height: 16),
      //           // Priority Dropdown
      //            DropdownSearch<String>(
              
      //           enabled : true,
      //             selectedItem: customerName,
      //             onChanged: (newValue) {
      //               setState(() {
      //                 customerName = newValue!;
      //                 taskTitleController.text = customerNames[customerNamesMobile.indexOf(newValue)];
      //                 customerCode = customerCodes[customerNamesMobile.indexOf(newValue!)]  ;
      //                 customerMobile = customerMobiles[customerNamesMobile.indexOf(newValue!)]  ;
      //                 customerAccountCode = customerAccountCodes[customerNamesMobile.indexOf(newValue!)]  ;

      //               });
      //             },
      //             decoratorProps: DropDownDecoratorProps(
      //               decoration: InputDecoration(
      //                   labelText: 'Customer List',
                        
      //                   border: OutlineInputBorder(),
      //                 ),
      //             ),
      //             items: (filter, infiniteScrollProps) => customerNamesMobile, 
                   
      //             validator: (value) {
      //               if (value == null) {
      //                 return 'Please select a customer';
      //               }
      //               return null;
      //             },
      //           ),
  
                    // SizedBox(height: 16),
                //     TextFormField(
                //   controller: descriptionController,
                //   decoration: InputDecoration(
                //     labelText: 'Work need to be done',
                //     border: OutlineInputBorder(),
                //   ),
                //   maxLines: 4,
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Please enter a Work need to be done';
                //     }
                //     return null;
                //   },
                // ),
                //   SizedBox(height: 16),
                //     TextFormField(
                //   // controller: taskTitleController,
                //   decoration: InputDecoration(
                //     labelText: 'Product Model / Type',
                //     border: OutlineInputBorder(),
                //   ),
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Please enter a task title';
                //     }
                //     return null;
                //   },
                //  ),
                // SizedBox(height: 16),

                // // Target Date
                // GestureDetector(
                //   onTap: () async {
                //     DateTime? selectedTargetDate = await showDatePicker(
                //       context: context,

                //       initialDate: startDate,
                //       firstDate: startDate,
                //       lastDate: DateTime(2101),
                //     );
                //     if (selectedTargetDate != null) {
                //       setState(() {
                //         targetDate = selectedTargetDate;
                //         String formattedDate = DateFormat('dd-MMM-yyyy').format(targetDate!);
                //         targetDateController.text = formattedDate;
                //         workEstimate =  selectedTargetDate.difference(startDate).inDays;
                //       });
                //     }
                //   },
                  
                //   child: AbsorbPointer(
                //     child: TextFormField(
                //       controller: targetDateController,
                //       decoration: InputDecoration(
                //         labelText: 'Work Complete Date',
                //         border: OutlineInputBorder(),
                //         hintText: targetDate != null
                //             ? '${targetDate!.toLocal()}'.split(' ')[0]
                //             : 'Estimated Target Date',
                //       ),
                //       // validator: (value) {
                //       //   if (targetDate == null) {
                //       //     return 'Please select a target date';
                //       //   }
                //       //   return null;
                //       // },
                //     ),
                //   ),
                // ),
               //                 SizedBox(height: 16),
        // TextFormField(
        //   keyboardType: TextInputType.number,
        //           controller: workEstimateController,
        //           decoration: InputDecoration(
        //             labelText: 'Work Estimate Cost',
        //             border: OutlineInputBorder(),
        //           ),
        //           // validator: (value) {
        //           //   if (value == null || value.isEmpty) {
        //           //     return 'Please enter a Work Estimate Cost';
        //           //   }
        //           //   return null;
        //           // },
        //         ),
                 
                //    SizedBox(height: 16),
                // // Assigned To Dropdown
                // DropdownButtonFormField<String>(
                //   value: statusValue,
                //   onChanged: (newValue) {
                //     setState(() {
                //       statusValue = newValue;
                //     });
                //   },
                //   decoration: InputDecoration(
                //     labelText: 'Job Status',
                //     border: OutlineInputBorder(),
                //   ),
                //   items: statusValues
                //       .map((employee) => DropdownMenuItem(
                //             value: employee,
                //             child: Text(employee),
                //           ))
                //       .toList(),
                //   validator: (value) {
                //     if (value == null) {
                //       return 'Please select job status';
                //     }
                //     return null;
                //   },
                // ),
      
                // Description Text Field
      
                // Description Text Field
           
                // SizedBox(height: 16),
                // Attach Files
                // ElevatedButton.icon(
                //   onPressed: () async {
                //     final List<XFile>? files = await _picker.pickMultiImage();
                //     if (files != null) {
                //       setState(() {
                //         attachedFiles = files;
                //       });
                //     }
                //   },
                //   icon: Icon(Icons.attach_file,color: Colors.white,),
                //   label: Text('Attach Files',style: TextStyle(color: Colors.white),),
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: themeColor,
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                // ),
                // SizedBox(height: 8),

                // Display Attached Files
                // attachedFiles != null && attachedFiles!.isNotEmpty
                //     ? Wrap(
                //         children: attachedFiles!
                //             .map((file) => Chip(
                //                   label: Text(file.name),
                //                 ))
                //             .toList(),
                //       )
                //     : Container(),
                // SizedBox(height: 20),

                // Submit Button
            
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
          ],
        ),
      );
    
  }

}
