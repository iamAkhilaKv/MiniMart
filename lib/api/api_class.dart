import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClass {

  Future<List<dynamic>> getData(String url) async{

    try {
      final response = await http.get(
          Uri.parse(url),
          headers: {"Content-Type": "application/json"}
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data;
      } else {
        throw Exception("Some Error while getting data");
      }
    }catch(e){

      throw Exception("Exception$e");
    }



  }



}