class Environment {
  /* ATTENTION Please update your desired data. */
  static const String appName = 'Nashama Taxi';
  static const String version = '1.0.0';
  static String defaultLangCode = "ar";
  static String defaultLanguageName = "Arabic";
  static const String baseCurrency = "\$";

  // LOGIN AND REG PART
  static const int otpResendSecond = 120; //OTP RESEND second
  static const String defaultCountryCode = 'SA'; //Default Country Code
  static const String defaultDialCode = '1'; //Default Country Code
  static const String defaultCountry = 'Jordan'; //Default Country Code

  //MAP CONFIG
  static const bool addressPickerFromMapApi = true; //If true, use Google Map API for formate address picker from lat , long, else use free service reverse geocode

  static const String mapKey = "AIzaSyChLIm0SQh6OfWfL7VGxyxi23su7NmP-Lo"; //Enter Your Map Api Key
  static const double mapDefaultZoom = 16;
  static const String devToken = "\$2y\$12\$mEVBW3QASB5HMBv8igls3ejh6zw2A0Xb480HWAmYq6BY9xEifyBjG";
}
