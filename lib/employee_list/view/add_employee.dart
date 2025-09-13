// import 'dart:convert';
// import 'dart:io';

// import 'package:dropdown_search/dropdown_search.dart';
// import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:ce_stock/employee_list/model/customer_model.dart';
// import 'package:ce_stock/full_image_view.dart';
// import 'package:ce_stock/login_screen/sign_in_error/sign_in_error.dart';
// import 'package:ce_stock/network/network_class.dart';
// import 'package:ce_stock/network/network_response.dart';
// import 'package:ce_stock/network/web_urls.dart';
// import 'package:ce_stock/pop_up/view/pop_up_information_view.dart';
// import 'package:ce_stock/utils/constant.dart';
// import 'package:image/image.dart' as img; // Import for image compression
// import 'package:ce_stock/utils/common_widgets/common_widgets.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:intl/intl.dart';

// class AddEmployeeScreen extends StatefulWidget {
// final bool isEditing;
// final DataEmployee? customerModel;
// final  String? phoneNumber;
 
//   const AddEmployeeScreen(this.isEditing, this.customerModel,this.phoneNumber);

//   @override
//   _AddEmployeeScreenState createState() => _AddEmployeeScreenState();
// }

// class _AddEmployeeScreenState extends State<AddEmployeeScreen> implements NetworkResponse{


//  final EncryptedSharedPreferences encryptedSharedPreferences =
//       EncryptedSharedPreferences();
//   // Variables to store selected images

//  String visitorName = "";
//    String? eventType ;
//     String? eventTypeCode ;
//   final _formKey = GlobalKey<FormState>();
//   final _customerNameController = TextEditingController();  
//   final _userPasswordController = TextEditingController();
//   final _customerLastNameController = TextEditingController();

//   final FocusNode _customerNameFocusNode = FocusNode();
//     final _cityController = TextEditingController();
//     final _emailController = TextEditingController();

//   final _meetingIdController = TextEditingController();
//   final _nameController = TextEditingController();
//   final _companyNameController = TextEditingController();
//     final _contactNumberController = TextEditingController();

//   final _eventLocationController = TextEditingController();
//     final _addressLine1Controller = TextEditingController();
//     final _addressLine2Controller = TextEditingController();
//     final _addressLine3Controller = TextEditingController();

//   final _agendaController = TextEditingController();
//    String? visitorImagePath = null;
//   String? cardImagePath = null;
//     DateTime? _eventDate =  DateTime.now();
//   TimeOfDay? _eventTime = TimeOfDay.now();
//   DateTime? _tillDate =  DateTime.now();
//   TimeOfDay? _tillTime = TimeOfDay.now();
//   String? _cardColor;
//   String? _cardColorCode;
//         List<String> colorCodes = [];
//   List<String> colorValues = [];
// var contactNumberSend = "";
//     bool _isCardImageVisible = false; 
//       List<String> eventCodes = [];
//   List<String> eventValues = [];
//     int visitorID = 0;
//        late ColorModel? colorModel;
//     // late EventsTypeModel? _eventTypeModel;
//      VisitorModel? _visitorModel;
//   Widget _buildTextFieldDisable(String label, TextEditingController controller) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//         controller: controller,
        
//         enabled: false,
//        decoration: InputDecoration(
//   labelText: label,
//   border: OutlineInputBorder(),
//   disabledBorder: OutlineInputBorder(
//     borderSide: BorderSide(color: Colors.black), // Optional: gray border for disabled look
//   ),
// ),
//         validator: (value) {
//           if (value == null || value.isEmpty) {
//             return '$label is required';
//           }
//           return null;
//         },
//       ),
//     );
//   }
//        void callGetEventTypesApi() async {
//          Map<String, dynamic> map = {
        
//       };

//       // NetworkClass.fromNetworkClass(getEventType  , this, reqGetEventType, map)
//       //     .callPostServiceToken(context, true);

    
          
   

//     }
//       void callGetAppColorApi() async {

     
//          Map<String, dynamic> map = {
     
//       };
//       NetworkClass.fromNetworkClass(getAppColor, this, reqGetAppColor, map)
//           .callGetServiceWithToken(context, true);

//     }
//  Widget _buildColorDropdown(ValueChanged<String> onColorSelected) {
//     return DropdownButtonFormField<String>(
//       value: _cardColor,
//       items: colorValues.map((type) => DropdownMenuItem(child: Text(type), value: type))
//                       .toList(),
//       onChanged: (color) {
//         if (color != null) {
//           onColorSelected(color);
//         }
//       },
//       decoration: InputDecoration(
//         labelText: 'Select Card Color',
//         border: OutlineInputBorder(),
//       ),
//     );
//   }
// Widget _buildTextFieldContactNumber(
//     String label, TextEditingController controller) {
//   return StatefulBuilder(
//     builder: (context, setState) {
//       return Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8.0),
//         child: TextFormField(
          
//           controller: controller,
//           keyboardType: TextInputType.number,
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly, // Only numeric input
//             LengthLimitingTextInputFormatter(10),  // Limit to 10 digits
//           ],
//           decoration: InputDecoration(
//             labelText: label,
//             border: OutlineInputBorder(),
//             suffixIcon: controller.text.length == 10
//                 ? IconButton(
//                     icon: Icon(Icons.share),
//                     color: themeColor,
//                     tooltip: 'Share Contact Number',
//                     onPressed: () {
//                       final contactNumber = controller.text;
//                       Share.share('Contact Number: $contactNumber');
//                     },
//                   )
//                 : null,
//           ),
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return '$label is required';
//             }
//             if (value.length < 10) {
//               return 'Enter a valid 10-digit contact number';
//             }
//             return null;
//           },
//           onChanged: (value) {
//             setState(() {
//               // Rebuilds the widget to show/hide the share button
//             });
//             if (value.length == 10) {
//             //  callGetVisitorByMobileApi(value);
//             }
//           },
//         ),
//       );
//     },
//   );
// }



//   void callGetVisitorByMobileApi(String value) async {
//             Map<String, dynamic> map = {
//       };
//       contactNumberSend = value;
// setState(() {
  
// });
//       NetworkClass.fromNetworkClass(getVisitorByMobile + "?Mobile=" + value , this, reqGetVisitorByMobile, map)
//           .callGetServiceWithToken(context, true);
//     }
//        void _addEventFromBackend() {
//              Future.delayed(const Duration(seconds: 1)).then((val) { 

//        encryptedSharedPreferences.getString(UNIT_ID).then((String unit) {
//         encryptedSharedPreferences.getString(USER_ID).then((String id) {

//  var map = {
//      "userID": (widget.isEditing == true) ? (widget.customerModel?.userId ?? 0)   : 0,
//   "userMobileNo": _contactNumberController.text ,
//   "userName": _customerNameController.text,
//   "userPwd": _userPasswordController.text,

//   // "CustomerID" :  
//  };
//   print(map);
//           NetworkClass.fromNetworkClass(addEditTeamMemeber  , this, reqAddEditTeamMemeber,map)
//           .callPostServiceToken(context, true);

 
//   });
//    });
//             });
// }
//   @override
//   void initState() {
//      WidgetsBinding.instance.addPostFrameCallback((_) {
//       FocusScope.of(context).requestFocus(_customerNameFocusNode);
//     });
//     if (widget.isEditing == true)
//     {
//    _contactNumberController.text = widget.customerModel?.userMobileNo ?? "";
// _customerNameController.text = widget.customerModel?.userName ?? "";
//     }
   
//     // TODO: implement initState
//     super.initState();
//   }
//     final dropDownKey = GlobalKey<DropdownSearchState>();
// @override
//   void dispose() {
//         _customerNameFocusNode.dispose();

//     // TODO: implement dispose
//     super.dispose();
//   }
 
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//                backgroundColor: Colors.white,

//       appBar: AppBar(
//          foregroundColor: Colors.white,
//         title: Text( widget.isEditing == true ? "Edit Employee"  : "Add Employee", style: TextStyle(color: Colors.white),textAlign: TextAlign.center,),
//         backgroundColor: themeColor,
//       ),
//       body: Stack(
//         children: [
//                Container(
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage('assets/images/background_image.jpg'), // Replace with your image path
//                 fit: BoxFit.fill,
//               ),
//             ),
//           )
//         ,SafeArea(
//           child: Padding(
//             padding: EdgeInsets.all(20),
//             child: Form(
//               key: _formKey,
//               child: ListView(
//                 children: [
//                           // Meeting Date & Time
//                           Text(
//                             'Employee Details',
//                             style: TextStyle(fontSize: 18,color: themeColor,fontWeight: FontWeight.bold),
//                             textAlign: TextAlign.center,
                            
//                           ),
//                    SizedBox(height: 20),
//                          // Contact Number
//                           _buildTextField('Name', _customerNameController,requiredField: true),
//                           _buildTextField('Password', _userPasswordController,requiredField: true),

//                           _buildTextFieldContactNumber('Employee Contact Number', _contactNumberController),
//                           // Subject
//                           // Card Color Dropdown
//                               SizedBox(height: 20),

              
//                           // Add Appointment Button
//                           Center(
//                             child: ElevatedButton(
                              
//                               onPressed: () {
//                                 if (_formKey.currentState!.validate()) {
   
//                                   _addEventFromBackend();
                                 
//                                 }
//                               },
//                               child: Text(
//                                widget.isEditing == true ? "Edit Employee"  : 'Add Employee',
//                                 style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500),
//                               ),
//                               style: ElevatedButton.styleFrom(
//                                 padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
//                                 backgroundColor: themeColor,
//                                 textStyle: TextStyle(fontSize: 18),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 20),
              
//                 ],
//               ),
//             ),
//           ),
//         ), ]
//       ),
//     );
//   }
// void _showError(BuildContext context, String message) {
//   ScaffoldMessenger.of(context).showSnackBar(
//     SnackBar(content: Text(message, style: TextStyle(color: Colors.white)), backgroundColor: Colors.red),
//   );
// }
// bool _isValidEmail(String email) {
//   final emailRegex = RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+');
//   return emailRegex.hasMatch(email);
// }
//   Widget _buildTextField(String label, TextEditingController controller,{bool requiredField = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//            focusNode: label == "First Name" ?  _customerNameFocusNode : null,

//         cursorColor: themeColor,
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//         validator: requiredField == true ? (value) {
//           if (value == null || value.isEmpty) {
//             return '$label is required';
//           }
//           return null;
//         } : null,
//       ),
//     );
//   }
//     Widget _buildTextFieldNumber(String label, TextEditingController controller,{bool enabled = true}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//         enabled: enabled,
//         cursorColor: themeColor,
//         controller: controller,
//         keyboardType: TextInputType.number,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//         validator: (value) {
//           if (value == null || value.isEmpty) {
//             return '$label is required';
//           }
//           return null;
//         },
//       ),
//     );
//   }
// Widget _buildTextFieldUpperCase(String label, TextEditingController controller) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 8.0),
//     child: TextFormField(
//       controller: controller,
//       inputFormatters: [
//         UpperCaseTextFormatter(), // Converts text to uppercase
//       ],
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(),
//       ),
//       validator: (value) {
//         if (value == null || value.isEmpty) {
//           return '$label is required';
//         }
//         return null;
//       },
//     ),
//   );
// }


//   Widget _buildImagePicker(String label, File? image, VoidCallback onTap) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         label,
//         style: TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.bold,
//           color: Colors.grey.shade700,
//         ),
//       ),
//       SizedBox(height: 8),
//       GestureDetector(
//         onTap: onTap,
//         child: Container(
//           height: 200,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             color: Colors.grey.shade200,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.shade400,
//                 blurRadius: 6,
//                 offset: Offset(0, 3),
//               ),
//             ],
//             image: image != null
//                 ? DecorationImage(
//                     image: FileImage(image),
//                     fit: BoxFit.fitHeight,
//                   )
//                 : null,
//           ),
//           child: image == null
//               ? Center(
//                   child: Text(
//                     'Tap to select image',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.grey.shade600,
//                     ),
//                   ),
//                 )
//               : null,
//         ),
//       ),
//     ],
//   );
// }

  
//   @override
//   void onHTTPError({required int requestCode, required String response}) {
//     // TODO: implement onHTTPError
//   }
  
//   @override
//   void onHTTPResponse({required int requestCode, required String response}) {
//  try {
//     switch (requestCode) {
      
//       case reqAddEditTeamMemeber:
//                         var data = jsonDecode(response);
            
//           switch (data["code"]) {

          
              
//             case 0:
      
//                  Navigator.of(context).push(PageRouteBuilder(
//                   opaque: false,
//                   pageBuilder: (BuildContext context, _, __) => PopUpConfirmationView(
//                     popUpTitle: "Sucess",
//                     popupDes : data["msg"] ,
//                     voidCallback: () {
//                            Navigator.pop(context);
                       
//                            Navigator.pop(context, {"sucess": true});

                           

//                     },
//                   ))); 
         
//               break;
//                          default:
//     Navigator.of(context).push(PageRouteBuilder(
//                   opaque: false,
//                   pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
//                     popUpTitle: "Error",
//                     popupDes : data["msg"] ,
//                     voidCallback: () {
//                       Navigator.pop(context);
//                       //  Navigator.pop(context, {"sucess": false});

//                     },
//                   )));  
         
//                   }
// //         case reqAddCustomer:
// //                          var data = jsonDecode(response);
            
// //           switch (data["code"]) {

          
              
// //             case 0:
      
// //                  Navigator.of(context).push(PageRouteBuilder(
// //                   opaque: false,
// //                   pageBuilder: (BuildContext context, _, __) => PopUpConfirmationView(
// //                     popUpTitle: "Sucess",
// //                     popupDes : data["msg"] ,
// //                     voidCallback: () {
// //                            Navigator.pop(context);
// //                            Navigator.pop(context, {"sucess": true});
// //                     },
// //                   ))); 
         
// //               break;
// //                          default:
// //     Navigator.of(context).push(PageRouteBuilder(
// //                   opaque: false,
// //                   pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
// //                     popUpTitle: "Error",
// //                     popupDes : data["msg"] ,
// //                     voidCallback: () {
// //                       Navigator.pop(context);
// //                        Navigator.pop(context, {"sucess": false});

// //                     },
// //                   )));  
         
// //                   }
// //        case reqGetEventType:
// //             var data = jsonDecode(response);
// //           switch (data["errorCode"]) {
// //             case 0:
// //              _eventTypeModel = EventsTypeModel.fromJson(jsonDecode(response));
// //              eventCodes = [];
// //              eventValues = [];
// //  for (var item in _eventTypeModel!.data!) {
// //       eventCodes.add(item!.eventTypeId.toString()); // Convert code to string
// //       eventValues.add(item!.eventTypeDesc ?? '');  // Handle null values safely
// //     }
// //         setState(() {
          
// //         });
// //               break;
// //                          default:
// //     Navigator.of(context).push(PageRouteBuilder(
// //                   opaque: false,
// //                   pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
// //                     popUpTitle: "Error",
// //                     popupDes : data["msg"]  ?? "Error",
// //                     voidCallback: () {
// //                       Navigator.pop(context);
// //                     },
// //                   )));  
         
// //                   }
   
         
//     }
//     } on SignInError catch (e) {
//     }

//     // TODO: implement onHTTPResponse
//   }
  
//   @override
//   void onNoInternetAndServerError({required String message}) {
//     // TODO: implement onNoInternetAndServerError
//   }
  
 
// }

// class UpperCaseTextFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
//     return TextEditingValue(
//       text: newValue.text.toUpperCase(), // Convert input to uppercase
//       selection: newValue.selection,
//     );
//   }
// }