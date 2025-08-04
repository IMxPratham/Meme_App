import 'dart:convert';
import 'package:http/http.dart';

class FetchMeme {
  static fetchNewMeme() async {
    Response response =
        await get(Uri.parse("https://meme-api.com/gimme/wholesomememes/5"));
    Map body_data = jsonDecode(response.body);
    return body_data['memes'][0]['url'];
  }
}
