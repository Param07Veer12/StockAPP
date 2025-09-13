
//const baseUrl = "https://dkyccorptest.infotelconnect.com/";


const baseUrl = "http://150.242.202.190:90/";

const postLoginApi="Account/Login";
const reqPostLogin=1;

const postVerifyAppId="Account/VerifyAppId";
const reqVerifyAppId=2;

const getTaskList="Task/GetTaskList";
const reqGetTaskList=3;

const setTaskInProcess="Task/SetTaskInProcess";
const reqSetTaskInProcess=4;

const getPriority="Master/GetPriority";
const reqGetPriority=5;

const getAppUsers="Master/GetAppUsers";
const reqGetAppUsers=6;

const postAddTask="Task/AddTask";
const reqAddTask=7;

const setTaskReject = "Task/SetTaskReject";
const reqSetTaskReject = 8;

const setTaskAccept="Task/SetTaskAccept";
const reqSetTaskAccept=9;

const setRescheduled="Task/SetRescheduled";
const reqSetRescheduled=10;

const updateUserToken="Master/UpdateUserToken";
const reqUpdateUserToken=11;

const setTaskComplete="Task/SetTaskComplete";
const reqSetTaskComplete=12;

const getUserProfile="Master/GetUserProfile";
const reqGetUserProfile=13;

const updateUserProfilePhoto="Master/UpdateUserProfilePhoto";
const reqUpdateUserProfilePhoto=14;

const getTaskById="Task/GetTaskById";
const reqGetTaskById=15;

const editTask="Task/EditTask";
const reqEditTask=16;

const taskForward="Task/TaskForward";
const reqTaskForward=17;

const getAppointments="Appointment/GetAppointments";
const reqGetAppointments=18;

const getPendingAppointments="Appointment/GetPendingAppointments";
const reqGetPendingAppointments=19;

const acceptAppointment="Appointment/AcceptAppointment";
const reqAcceptAppointment=20 ;

const rejectAppointment="Appointment/RejectAppointment";
const reqRejectAppointment=21;

const getAppColor="Master/GetAppColor";
const reqGetAppColor=22;

const addTaskChatWithMedia="Task/AddTaskChatWithMedia";
const reqAddTaskChatWithMedia=23;

const addAppointments="Appointment/AddAppointments";
const reqAddAppointments=24;

const getVisitorByMobile="Master/GetVisitorByMobile";
const reqGetVisitorByMobile=25;

const getAppointmentType="Master/GetAppointmentType";
const reqGetAppointmentType=26;

const rescheduledAppointment="Appointment/RescheduledAppointment";
const reqRescheduledAppointment=27;

const getStates="Master/GetStates";
const reqGetStates=28;

const getCitiesByState="Master/GetCitiesByState";
const reqGetCitiesByState=29;

const addVisitor="Master/AddVisitor";
const reqAddVisitor=30;

const getTypeOfVisitor="Master/GetTypeOfVisitor";
const reqGetTypeOfVisitor=31;

const getSalutation="Master/GetSalutation";
const reqGetSalutation=32;

const updateVisitorCardImage="Master/UpdateVisitorCardImage";
const reqUpdateVisitorCardImage=33;

const updateVisitorImage="Master/UpdateVisitorImage";
const reqUpdateVisitorImage=34;

const offlineCall="Task/OfflineCall";
const reqOfflineCall=35;

const updateUserDevice = "Master/UpdateUserDevice";
const requpdateUserDevice=36;

const getPendingJobs = "Transaction/GetPendingJobs?CompanyID=";
const reqGetPendingJobs = 37;

const addEditJobCard = "Transaction/AddEditJobCard";
const reqAddEditJobCard = 38;

const getJobType = "Master/GetJobType";
const reqGetJobType = 39;

const getStatus = "Master/GetStatus";
const reqGetStatus = 40;

const getCustomerMst="Master/GetCustomerMst";
const reqGetCustomerMst=41;

const jobCardUpdate="Transaction/JobCardUpdate";
const reqJobCardUpdate=42;

const getCustomers="Master/GetCustomers";
const reqGetCustomers=43;

const addEditCustomer="Master/AddEditCustomer";
const reqAddEditCustomer=44;

const addSerialImage="Transaction/AddSerialImage";
const reqAddSerialImage=45;

const addProductImage="Transaction/AddProductImage";
const reqAddProductImage=46;

const getTeamMemebers="Master/GetTeamMemebers";
const reqGetTeamMemebers=47;

const addEditTeamMemeber="Master/AddEditTeamMemeber";
const reqAddEditTeamMemeber=48;

const addEditQuotation="Transaction/AddEditQuotation";
const reqAddEditQuotation=49;

const getQuotation="Transaction/GetQuotation";
const reqGetQuotation=50;


const accountLogin = "Account/Login";
const reqAccountLogin= 100;

const getStockVoucherList = "api/Transaction/GetStockVoucherList";
const reqGetStockVoucherLists = 101;

const getStockVoucherListWithId = "api/Transaction/GetStockVoucherDetailsList?UniqueID=";
const reqGetStockVoucherListsWithId = 102;

const getStockNewVoucherNo = "api/Transaction/GetStockNewVoucherNo";
const reqGetStockNewVoucherNo = 103;

const getLocation = "api/Master/GetLocation";
const reqGetLocation = 104;

const saveStockVoucher = "api/Transaction/SaveStockVoucher";
const reqSaveStockVoucher = 105;

const saveNewLocation = "api/Master/SaveNewLocation";
const reqSaveNewLocation = 106;

const getBarcodeDetails = "api/Transaction/GetBarcodeDetails?Barcode=";
const reqGetBarcodeDetails = 107;

const saveStockDetails = "api/Transaction/SaveStockDetails";
const reqSaveStockDetails = 108;

const newBulkSaveStockdetails = "api/Transaction/SaveStockInBulk";
const reqNewBulkSaveStockdetails = 109;

const getBarcodeForTransfer = "api/Transaction/GetBarcodeForTransfer?Barcode=";
const reqGetBarcodeForTransfer = 110;

const saveStockOutBulk = "api/Transaction/SaveStockOutBulk";
const reqSaveStockOutBulk = 111;

const getOutBarcodeDetails = "api/Transaction/GetOutBarcodeDetails";
const reqGetOutBarcodeDetails = 112;
