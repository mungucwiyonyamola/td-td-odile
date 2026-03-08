// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.
import 'package:http/http.dart' as http;
import 'dart:convert';
Future<String> traduire(String texte)
async{
  final apikey = "TA_CLE_GOOGLE";
  final url = Uri.parse("https://translation.googleapis.com/language/translate/v2?key=$apikey");
  final response = await http.post(url,
  body: {
    "q": texte,
    "target":"fr",
    "source":"en",
  });
  final data = json.decode(response.body);
  return data["data"]["translations"][0]["translatedtex"];
}
Future<String> traduireDeepL(String texte) async{
  final apikey = "TA_CLE_DEEPL";
  final url = Uri.parse("https://api.deepl.com/v2/translate");
  final response = await http.post(url,
  body: {
    "auth_key": apikey,
    "text": texte,
    "target_lang": "FR"
  } );
  final data = json.decode(response.body);
  return data["translations"][0]["text"];
}
Future<String> traduireLibre(String texte) async{
  final url = Uri.parse("https://libretranslate.de/translate");
  final response = await http.post(url,
  headers: {"Content-Type":"application/json"},
  body: json.encode({
    "q": texte,
    "source":"en",
    "terget":"fr",
    "format":"text"
  }),);
  final data = json.decode(response.body);
  return data["translatedText"];
}
