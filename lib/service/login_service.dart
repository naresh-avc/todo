import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';


TextEditingController txtUser = TextEditingController();
TextEditingController txtPass = TextEditingController();
class LoginService
{

  String url = "https://dummyjson.com/auth/login";
  Future<Response> login()
  async {
    Response response = await http.post(
      Uri.parse(url),
      headers:{
        'Content-Type' : 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'username':txtUser.text,
        'pass':txtPass.text,
      })
    );

    if (response.statusCode == 200) {

      print('Post created: ${response.body}');
      return response;
    } else {
      // If the server did not return a 201 CREATED response, throw an exception
      throw Exception('Failed to create post: ${response.statusCode}');
    }

  }
}
