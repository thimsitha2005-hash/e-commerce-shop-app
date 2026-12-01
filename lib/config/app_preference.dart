import 'package:shared_preferences/shared_preferences.dart';

class AppPreference {
   static late SharedPreferences _pref;

   static Future<void> init() async {
     _pref = await SharedPreferences.getInstance();
   }

   // Token
   static Future<void> setToken(String token) async {
     await _pref.setString('token', token);
   }

   static Future<String?> getToken() async {
     return _pref.getString('token');
   }

   static Future<void> removeToken () async {
     await _pref.remove('token');
   }
}
