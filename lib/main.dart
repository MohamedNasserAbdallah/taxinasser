import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:ovorideuser/core/helper/string_format_helper.dart';
import 'package:ovorideuser/core/theme/light/light.dart';
import 'package:ovorideuser/core/utils/audio_utils.dart';
import 'package:ovorideuser/core/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ovorideuser/data/services/running_ride_service.dart';
import 'package:ovorideuser/environment.dart';
import 'package:ovorideuser/data/services/push_notification_service.dart';
import 'package:ovorideuser/core/route/route.dart';
import 'package:ovorideuser/core/utils/messages.dart';
import 'package:ovorideuser/data/controller/localization/localization_controller.dart';
import 'core/di_service/di_services.dart' as di_service;
import 'data/services/api_client.dart';
import 'package:timezone/data/latest.dart' as tz;

//APP ENTRY POINT
import 'dart:async';
import 'dart:developer';
import 'dart:io';



Future<void> main() async {
  // اجعل الأخطاء غير fatal لو عايز تكمل التشغيل
  BindingBase.debugZoneErrorsAreFatal = false;

  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    try {
      await ApiClient.init();
      Map<String, Map<String, String>> languages = await di_service.init();

      MyUtils.allScreen();
      MyUtils().stopLandscape();
      AudioUtils();

      try {
        await PushNotificationService(apiClient: Get.find()).setupInteractedMessage();
      } catch (e, st) {
        log("PushNotificationService failed ❌: $e", stackTrace: st);
      }

      HttpOverrides.global = MyHttpOverrides();
      RunningRideService.instance.setIsRunning(false);
      tz.initializeTimeZones();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.dumpErrorToConsole(details);
        Zone.current.handleUncaughtError(details.exception, details.stack!);
      };
      runApp(OvoApp(languages: languages));
    } catch (e, st) {
      log("Main crashed ❌: $e", stackTrace: st);
    }
  }, (error, stack) {
    log("Caught error in runZonedGuarded ❌: $error", stackTrace: stack);
  });
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

class OvoApp extends StatefulWidget {
  final Map<String, Map<String, String>> languages;

  const OvoApp({super.key, required this.languages});

  @override
  State<OvoApp> createState() => _OvoAppState();
}

class _OvoAppState extends State<OvoApp> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocalizationController>(
      builder: (localizeController) => GetMaterialApp(
        title: Environment.appName,
        debugShowCheckedModeBanner: false,
        theme: lightThemeData(localizeController.locale.languageCode == "ar"),
        defaultTransition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 300),
        initialRoute: RouteHelper.splashScreen,
        getPages: RouteHelper().routes,
        locale: localizeController.locale,
        translations: Messages(languages: widget.languages),
        fallbackLocale: Locale(
          localizeController.locale.languageCode,
          localizeController.locale.countryCode,
        ),
      ),
    );
  }
}
