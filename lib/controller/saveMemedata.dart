import 'package:shared_preferences/shared_preferences.dart';

class saveMemedata{
  static String memeKey = "MEMEKEY";

  static Future<bool> saveMemeNo(int memeNo) async {
    final inst = await SharedPreferences.getInstance();
    return await inst.setInt(memeKey, memeNo);
  }

  static Future<int?> getMemeNo() async {
    final inst = await SharedPreferences.getInstance();
    return inst.getInt(memeKey);
  }
}
