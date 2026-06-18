import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:flutter/cupertino.dart';

class TranslationHelper {
    TranslationHelper._();

    static getDeviceLanguage(BuildContext context){
      var _devicesLanguage=context.deviceLocale.countryCode!.toLowerCase();
      switch(_devicesLanguage){
        case 'tr':
          return LocaleType.tr;

        case 'en':
          return LocaleType.en;
      }
    }
}