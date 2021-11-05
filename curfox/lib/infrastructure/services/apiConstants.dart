class ApiConstants {
  static String baseUrlDev = "https://mng.dev-api.curfox.com";
  static String baseUrlJhatta = "https://jhatta.api.curfox.com";
  static String baseUrlMNG = "https://mngdelivery.api.curfox.com";
  static String baseUrlBlueWagon = "https://bluewagon.api.curfox.com";

  static String baseUrl = "";
  //login
  static String loginPath = "/api/staff/login";
  //orders
  static String orderPath = "/api/rider/order";
  static String orderStatusPath = "/api/admin/order/status-update";
  static String orderReviewPath = "/api/admin/order/orderID/remark";

  static void initBaseURL(String appName){
    if(appName=="Jhatta"){
      baseUrl=baseUrlJhatta;
    }else if(appName=="MNG"){
      baseUrl=baseUrlMNG;
    }else if(appName=="Blue Wagon"){
      baseUrl=baseUrlBlueWagon;
    }else{
      baseUrl=baseUrlDev;
    }
  }
}
