import 'dart:async';
import 'dart:convert';

import 'package:ce_stock/add_quantity_screen/task_add.dart';
import 'package:ce_stock/employee_list/view/employee_list_view.dart';
import 'package:ce_stock/relocation_screen/relocation_screen.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:ce_stock/full_image_view.dart';
import 'package:ce_stock/stock_screen/job_model/job_model.dart';
import 'package:ce_stock/login_screen/sign_in_error/sign_in_error.dart';
import 'package:ce_stock/network/network_class.dart';
import 'package:ce_stock/network/network_response.dart';
import 'package:ce_stock/network/web_urls.dart';
import 'package:ce_stock/pop_up/view/pop_up_information_view.dart';
import 'package:ce_stock/utils/common_widgets/drawer.dart';
import 'package:ce_stock/utils/constant.dart';
import 'package:ce_stock/main.dart';
import 'package:ce_stock/stock_screen/task_add.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

  String searchQuery = '';


class TaskManagementScreen extends StatefulWidget {
  @override
  State<TaskManagementScreen> createState() => _TaskManagementScreenState();
}

class _TaskManagementScreenState extends State<TaskManagementScreen>   implements NetworkResponse{

  

  

  String? assignedTo;
  String? assignedToCode;

   final EncryptedSharedPreferences encryptedSharedPreferences = EncryptedSharedPreferences();
  TextEditingController reasonController = TextEditingController();

     void callTaskApi() async {
      //   var clientInfo = await ClientInformation.fetch();


       
    // ClientInformation info = await ClientInformation.fetch();
       encryptedSharedPreferences.getString(ID).then((String id) {
        
         Map<String, dynamic> map = {
      
        
      };

      NetworkClass.fromNetworkClass(getStockVoucherList, this, reqGetStockVoucherLists, map)
          .callGetServiceWithToken(context, true);

    
          
        });
   

    }
var timerStarted = false;
Timer? timer;
      void startTimer() {
if (timerStarted == false)
{
  timerStarted = true;
// timer =  Timer.periodic(Duration(seconds: 5), (Timer timer) {
//       print("Timer called...");

//          Future.delayed(const Duration(seconds: 1)).then((val) { 

//    callTaskApi()  ;
//       });
//     // Method called after 5 seconds
  

//   });
}

}

  final ScrollController _scrollController = ScrollController();

    void callTaskStartApi(String taskId) async {
      //   var clientInfo = await ClientInformation.fetch();


       
    // ClientInformation info = await ClientInformation.fetch();
           encryptedSharedPreferences.getString(ID).then((String id) {

       encryptedSharedPreferences.getString(UNIT_ID).then((String unit) {
        
         Map<String, dynamic> map = {
             "companyId": id,
        "unitId": unit,
       "taskId"  :taskId
        
      };

      NetworkClass.fromNetworkClass(setTaskInProcess, this, reqSetTaskInProcess, map)
          .callPostServiceToken(context, true);

    
          
        });
   
    });
    }
    void callTaskAcceptApi(String taskId) async {
      //   var clientInfo = await ClientInformation.fetch();


       
    // ClientInformation info = await ClientInformation.fetch();
           encryptedSharedPreferences.getString(ID).then((String id) {

       encryptedSharedPreferences.getString(UNIT_ID).then((String unit) {
        
         Map<String, dynamic> map = {
             "companyId": id,
        "unitId": unit,
       "taskId"  :taskId
        
      };

      NetworkClass.fromNetworkClass(setTaskAccept, this, reqSetTaskAccept, map)
          .callPostServiceToken(context, true);

    
          
        });
   
    });

    }

      void callTaskRescheduleApi(String taskId,String newDate) async {
      //   var clientInfo = await ClientInformation.fetch();


       
    // ClientInformation info = await ClientInformation.fetch();
           encryptedSharedPreferences.getString(ID).then((String id) {

       encryptedSharedPreferences.getString(UNIT_ID).then((String unit) {
        
         Map<String, dynamic> map = {
             "companyId": id,
        "unitId": unit,
       "taskId"  :taskId,
         "newTargetDate": newDate

        
      };

      NetworkClass.fromNetworkClass(setRescheduled, this, reqSetRescheduled, map)
          .callPostServiceToken(context, true);

    
          
        });
   
    });

    }

 void callTaskForwardApi(String taskId) async {
      //   var clientInfo = await ClientInformation.fetch();


       
    // ClientInformation info = await ClientInformation.fetch();
           encryptedSharedPreferences.getString(ID).then((String id) {

       encryptedSharedPreferences.getString(UNIT_ID).then((String unit) {
        
         Map<String, dynamic> map = {
      
          "transId": taskId,
  "jobStatus": selectedStatus ,
  "reason" : reasonController.text
      };

      NetworkClass.fromNetworkClass(jobCardUpdate, this, reqJobCardUpdate, map)
          .callPostServiceToken(context, true);

    
          
        });
   
    });
    }
void showRejectDialog(BuildContext context, String taskId) {
  final TextEditingController _rejectReasonController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Reject Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Please enter the reason for rejection:'),
            SizedBox(height: 10),
            TextField(
              controller: _rejectReasonController,
              decoration: InputDecoration(
                labelText: 'Reject Reason',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              String rejectReason = _rejectReasonController.text.trim();
              if (rejectReason.isNotEmpty) {
                // Call the API with taskId and rejectReason
                callTaskRejectApi(taskId, rejectReason);
                Navigator.of(context).pop(); // Close the dialog
              } else {
                // Show an error message if no reason is entered
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Please enter a reject reason')),
                );
              }
            },
            child: Text('OK'),
          ),
        ],
      );
    },
  );
}


      void callTaskRejectApi(String taskId,String reject) async {
           encryptedSharedPreferences.getString(ID).then((String id) {

       encryptedSharedPreferences.getString(UNIT_ID).then((String unit) {
        
         Map<String, dynamic> map = {
             "companyId": id,
        "unitId": unit,
       "taskId"  :taskId,
       "rejectReason" : reject
        
      };

      NetworkClass.fromNetworkClass(setTaskReject, this, reqSetTaskReject, map)
          .callPostServiceToken(context, true);

    
          
        });
   
    });

    }
    
    
  void _showTaskStatusDialog(BuildContext context, String taskID , String taskName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Update Task Status'),
          content: Text('What would you like to do with this task?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
                _updateTaskStatus(context, "Accepted",taskID);
              },
              child: Text('Accept'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
                _updateTaskStatus(context, "Rejected",taskID);
              },
              child: Text('Reject'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
                _showRescheduleDialog(context,taskID);
              },
              child: Text('Reschedule'),
            ),
          ],
        );
      },
    );
  }

  void _showRescheduleDialog(BuildContext context,String taskId) {
    DateTime? selectedDate;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Reschedule Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Select a new date for the task:'),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null) {
                    selectedDate = pickedDate;
                  }
                },
                child: Text('Pick Date'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
                if (selectedDate != null) {
                       var targetDate = selectedDate;
                        dateValue = DateFormat('dd-MMM-yyyy').format(targetDate!);

                  callTaskRescheduleApi(taskId,dateValue);
               //   _updateTaskStatus(context, "Rescheduled to ${selectedDate!.toLocal()}");
                }
              },
              child: Text('Confirm'),
            ),
          ],
        );
      },
    );
  }
 var dateValue = "";
  void _updateTaskStatus(BuildContext context, String status,String taskId) {
if (status == "Accepted")
{
    callTaskAcceptApi(taskId);

}
else
{
  showRejectDialog(context,taskId);
  
}

  
    // Update the task status in your state or backend.
  }


      
       void callTaskCompleteApi(String taskId) async {
      //   var clientInfo = await ClientInformation.fetch();


       
    // ClientInformation info = await ClientInformation.fetch();
           encryptedSharedPreferences.getString(ID).then((String id) {

       encryptedSharedPreferences.getString(UNIT_ID).then((String unit) {
        
         Map<String, dynamic> map = {
             "companyId": id,
        "unitId": unit,
       "taskId"  :taskId
        
      };

      NetworkClass.fromNetworkClass(setTaskComplete, this, reqSetTaskComplete, map)
          .callPostServiceToken(context, true);

    
          
        });
   
    });
    }   
        List<String> userCodes = [];
  List<String> userValues = [];
    void callUsersApi() async {

     
         Map<String, dynamic> map = {
     
      };
      NetworkClass.fromNetworkClass(getAppUsers, this, reqGetAppUsers, map)
          .callGetServiceWithToken(context, true);

    }
    String? selectedStatusCode;

  String? selectedStatus;
  void callGetStatusApi() async {
  
         Map<String, dynamic> map = {
      };
      NetworkClass.fromNetworkClass(getStatus, this, reqGetStatus, map)
          .callGetServiceWithToken(context, true);

    }
      final _formKey = GlobalKey<FormState>();
void _showError(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message, style: TextStyle(color: Colors.white)), backgroundColor: Colors.red),
  );
}
  void _showUserSelectionDialog(BuildContext context,String taskID) {
    reasonController.text = "";
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Update Status',textAlign: TextAlign.center,),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 10,),
                // Styled Dropdown Button to select a user
               Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: DropdownButtonFormField<String>(
                       decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                      hint: Text('Select Status'),
                      value: selectedStatus,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedStatus = newValue; // Update the selected user
            
                        });
                      },
                      isExpanded: true,
                      items: statusValues.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      validator:  (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select status';
                        }
                        return null;
                      },
                    ),
                  ),
                           SizedBox(height: 20),
                    Padding(
            padding: EdgeInsets.only(left: 10,right: 10),
            child: TextFormField(
                      controller: reasonController,
                      decoration: InputDecoration(
                        labelText: 'Reason',
                        border: OutlineInputBorder(),
                      ),
                      validator: selectedStatus == "Un-Repairable" ? (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter reason';
                        }
                        return null;
                      } : null,
                    ),
                    ),
                SizedBox(height: 30),
            
                // Submit Button
                ElevatedButton(
                  style: ButtonStyle(backgroundColor: MaterialStateProperty.all<Color>( themeColor
                )),
                  
                  onPressed: () {
                                         if (_formKey.currentState!.validate()) {

                    if (selectedStatus != null) {
                      if ((selectedStatus?.toLowerCase() == "Un-Repairable".toLowerCase()) || (selectedStatus?.toLowerCase() == "Returned".toLowerCase()))
                      {
                        if (reasonController.text == "")

                        {
                              _showError(context, 'Please enter reason.');


                        }
                        else{
                           Navigator.of(context).pop();
                  Future.delayed(const Duration(seconds: 1)).then((val) { 

                  callTaskForwardApi(taskID);
                    });
                        }
                        
                      }
                      else
                      {
   Navigator.of(context).pop();
                  Future.delayed(const Duration(seconds: 1)).then((val) { 

                  callTaskForwardApi(taskID);
                    });
                      }
                   
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please select a user')),

                      );
                    }
                  }},
                  child: Text('Submit',style: TextStyle(color: Colors.white),),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  @override
void didChangeDependencies() {
  super.didChangeDependencies();
      Future.delayed(const Duration(seconds: 1)).then((val) { 

   callTaskApi() ;
  //  callGetStatusApi();
  //  callUsersApi();
      });
  // Code to execute every time the screen is visible
  print('Screen is now visible!');
}
 @override
  void dispose() {
        timer?.cancel();
    // TODO: implement dispose
    super.dispose();
  }
   @override
  void initState() {
    _scrollController.addListener(_scrollListener);

   
    // TODO: implement initState
    super.initState();
  }
  void _scrollListener() {
    if (_scrollController.position.pixels == _scrollController.position.minScrollExtent) {
      // User has scrolled to the top
     
         callTaskApi();
      
    }
  }
   void _showConfirmationDialog(BuildContext context , String taskStatus , String taskId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Task'),
          content: taskStatus != "In Progress" ?  Text('Do you want to start?') : Text('Do you want to complete?') ,
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              
              onPressed: () {

              taskStatus != "In Progress" ?   callTaskStartApi(taskId) : callTaskCompleteApi(taskId);
                // Perform action to start the task
                print("Task started!");
              },
              child: taskStatus == "In Progress" ? Text('Complete') :  Text('Start'),
            ),
          ],
        );
      },
    );
  }
VoulcherModel filterOriginalJobDataModel(String searchQuery) {
  // Filter the `data` list inside `_originalJobDataModel`
  final filteredData = _originalJobDataModel?.data?.where((job) =>
          job.stockLocation!.toLowerCase().contains(searchQuery.toLowerCase()))
      .toList();

  // Return a new `OriginalJobDataModel` with the filtered data
  return VoulcherModel(data: filteredData);
}

  @override
  Widget build(BuildContext context) {
     
    return DefaultTabController(
      length: 2,

      child: Scaffold(
        drawer: DrawerWidget(),
        backgroundColor:  Colors.white,
          floatingActionButton: FloatingActionButton(
            backgroundColor : themeColor,
            foregroundColor:  Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AssignTaskScreen()),
            ).then((_){

             callTaskApi() ;
// Here you will get callback after coming back from NextPage()
// Do your code here
});
          },
          child: Icon(Icons.add),
        ),
        appBar: AppBar(
        foregroundColor: Colors.white,
//             actions: [
//       IconButton(
//         icon: Icon(Icons.moving), // or any icon
//         onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => RelocationScreen()),
//             ).then((_){

//              callTaskApi() ;
// // Here you will get callback after coming back from NextPage()
// // Do your code here
// });
          
//           // Your action here
//         },
//       ),
//     ],
          title:  Text('Stock', style: TextStyle(color: Colors.white),),
          centerTitle: true,
          backgroundColor: themeColor,
          // bottom: TabBar(
          //   labelColor : Colors.white,
          //   unselectedLabelColor : Colors.grey.shade400,
          //   tabs: [
          //     Tab(text: 'Pending Jobs',),
          //     Tab(text: 'Completed Tasks'),
          //   ],
          // ),
  
        ),
        body:   RefreshIndicator(
          onRefresh: () async {  
            callTaskApi();

          },
          child: _volcherDataModel == null ||  _volcherDataModel!.data!.isNotEmpty == false  ?       Center(child: Text("No data to show"),)
            :  Padding(
              padding: EdgeInsets.all(20),
              child: ListView.builder(
                itemCount: _volcherDataModel?.data?.length ?? 0,
                itemBuilder: (context, index) {
                  final volcherData = _volcherDataModel?.data?[index];
                  return Column(
                    children: [Card(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      child: Stack(
                        children: [
                          
                          GestureDetector(
                            onTap: ()
                            {
                                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
                             return StockDetailView(voucherID: (volcherData?.uniqueID ?? "" ).toString(),);
                           }), (route) => true);
                          
                              
                            },
                            child: ListTile(
                            // leading: CircleAvatar(
                            //   backgroundColor: themeColor.withOpacity(0.2),
                            //   child: Text(
                            //     volcherData.userName?.substring(0, 1).toUpperCase() ?? "?",
                            //     style: TextStyle(
                            //       color: themeColor,
                            //       fontWeight: FontWeight.bold,
                            //     ),
                            //   ),
                            // ),
                            title: Text(
                              "Box No: ${volcherData?.voucherNo ?? "N/A"}",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: themeColor,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Stock Location: ${volcherData?.stockLocation ?? "N/A"}",
                                  style: const TextStyle(color: Colors.grey,fontSize: 19),
                                ),
                                Text(
                                  "Voucher Date: ${volcherData?.voucherDate ?? "None"}",
                                  style: const TextStyle(color: Colors.grey,fontSize: 19),
                                ),
                                Text(
                                  "Quantity: ${volcherData?.noOfPcs ?? 0}",
                                  style: const TextStyle(color: Colors.grey,fontSize: 19),
                                ),
                                SizedBox(height: 10,),
                                ElevatedButton(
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
                              
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddQuantityScreen(boxNo: (volcherData?.voucherNo ?? 0).toString(), uniqueId: (volcherData?.uniqueID ?? 0), location: (volcherData?.stockLocation ?? ""),)),
                  ).then((_){
                          
                   callTaskApi() ;
                          // Here you will get callback after coming back from NextPage()
                          // Do your code here
                          });
                          
                  // if (locationController.text == "")
                              
                  // {
                  //       _showError(context, 'Please enter reason.');
                              
                              
                  // }
                              
                  // }
                  
                
               
                              
                                },
                                child: Text('Add Quantity',style: TextStyle(color: Colors.white),),
                              ),
                                                  SizedBox(height: 5,),
                          
                              ],
                            ),
                                                            ),
                          ),
                    //        Positioned(
                    // top: 8,
                    // right: 8,
                    // child: IconButton(
                    //                 icon: Icon(Icons.edit, color: themeColor),
                    //                 onPressed: () async {
                    //                 //     final result = await Navigator.push(
                    //                 //     context,
                    //                 //     MaterialPageRoute(
                    //                 //       builder: (context) =>  AddvolcherDataScreen(true,volcherData,""),
                    //                 //     ),
                    //                 //   );
                    //                 //  if (result != null)
                    //                 //  {
                    //                 //      final sucess = result["sucess"];
                    //                 // if (sucess == true)
                    //                 // {
                    //                 //   getvolcherDataAPI();
                    //                 // }
                                    
                    //                 //  }
                    //                   // Define your edit action here
                    //                 },
                    // ),
                    //                           ),
                        ]
                      ),
                    ),
                    SizedBox(height: 5,)
                    ]
                  );
                },
              ),
            ),
        ),
      ),
    );
  }
     VoulcherModel? _volcherDataModel;
     VoulcherModel? _originalJobDataModel;
        List<String> statusValues = [];

  @override
  void onHTTPError({required int requestCode, required String response}) {
    // TODO: implement onHTTPError
  }
  
  @override
  void onHTTPResponse({required int requestCode, required String response}) {
     try {
      switch (requestCode) {
        case reqJobCardUpdate:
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
                        callTaskApi();
                    },
                  )));
         
              break;
            default:
              throw  SignInError("Error in Data");
          }
         case reqSetRescheduled:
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
                        callTaskApi();
                    },
                  )));
         
              break;
            default:
              throw  SignInError("Error in Data");
          }
         case reqSetTaskReject:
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
                        callTaskApi();
                    },
                  )));
         
              break;
            default:
              throw  SignInError("Error in Data");
          }
         case reqSetTaskComplete:
            var data = jsonDecode(response);
            
          switch (data["code"]) {
            case 1:
                        Navigator.pop(context);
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
            Navigator.pop(context);
           callTaskApi();
              break;
            default:
              throw  SignInError("Error in Data");
          }
        case reqGetStockVoucherLists:
          _volcherDataModel = VoulcherModel.fromJson(jsonDecode(response));
          _originalJobDataModel = _volcherDataModel;
          switch (_volcherDataModel!.errorCode) {
            case 1:
              Navigator.of(context).push(PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (BuildContext context, _, __) => PopUpErrorView(
                    popUpTitle: "Error",
                    popupDes : _volcherDataModel!.errorDesc??""  ,
                    voidCallback: () {
                      Navigator.pop(context);
                    },
                  )));
              
            case 0:
            // startTimer();
          setState(() {
            
          });
              break;
            default:
              throw  SignInError("Error in Data");
          }
         case reqSetTaskInProcess:
            var data = jsonDecode(response);
            
          switch (data["code"]) {
            case 1:
                        Navigator.pop(context);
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
            Navigator.pop(context);
           callTaskApi();
              break;
            default:
              throw  SignInError("Error in Data");
          }
          case reqSetTaskAccept:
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
           callTaskApi();
              ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(data["msg"])),
    );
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

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }
}
class volcherDataSearchDelegate extends SearchDelegate<String> {
  final List<String> volcherDatas = ['Alice', 'Bob', 'Charlie', 'David', 'Eve'];

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return ListView(
      children: volcherDatas
          .where((volcherData) => volcherData.toLowerCase().contains(query.toLowerCase()))
          .map((volcherData) => ListTile(
                title: Text(volcherData),
                onTap: () {
                  query = volcherData;
                  close(context, volcherData);
                },
              ))
          .toList(),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return ListView(
      children: volcherDatas
          .where((volcherData) => volcherData.toLowerCase().contains(query.toLowerCase()))
          .map((volcherData) => ListTile(
                title: Text(volcherData),
                onTap: () {
                  query = volcherData;
                  close(context, volcherData);
                },
              ))
          .toList(),
    );
  }
}



