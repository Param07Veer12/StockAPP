
import 'package:event_bus/event_bus.dart';
import 'package:flutter/material.dart';

var themeColor = Color.fromARGB(255, 0, 0, 0);
var fcmToken = "";
var pushTaskId = "";
 const String ID = "id";
 const String USER_NAME = "userName";
 const String USER_ID = "userName";
 const String ROLE_CODE = "roleCode";
 const String BRANCH_CODE = "branchCode";
 const String FULL_NAME = "fullName";
 const String EMAIL_ID = "emailId";
 const String MOBILE_NO = "mobileNo";
 const String STATUS = "status";
 const String STATUS_NAME = "statusName";
 const String LAT = "lat";
 const String LONG = "long";

 const String LOC_REF_ID = "locationReferanceId";
 const String ACCESS_TOKEN = "token";
  const String LOCTION_VALUE = "location";

  const String COMPANY_NAME = "companyName";
 const String COMPANY_IMAGE = "companyImage";
   const String UNIT_ID = "unitId";


 const String API_REFRESH = "apiRefresh";
 const String EXPIRE_IN = "expireIn";
 const String TOKEN_TYPE = "tokenType";
 const String RESP_CODE = "responseCode";
 const String RESP_MESS = "responseMessage";



final EventBus eventBus = EventBus();

class ApiCallEvent {}
