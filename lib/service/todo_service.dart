import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo/model/todo_model.dart';

class ApiService
{
 Future<List<Todo>> fetchApi()
 async {
   String url = "https://dummyjson.com/todos";
   Uri uri = Uri.parse(url);
   final response = await http.get(uri);
   if(response.statusCode==200)
     {
       final data = jsonDecode(response.body);
       List list = data['todos'];
       return list.map((e)=>Todo.fromJson(e)).toList();

     }
   return [];
 }

}