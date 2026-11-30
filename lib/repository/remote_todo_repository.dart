import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/remote_todo.dart';

class RemoteTodoRepository {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  Future<List<RemoteTodo>> fetchTodos({int limit = 10}) async {
    final response = await http.get(Uri.parse('$_baseUrl?_limit=$limit'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => RemoteTodo.fromJson(item)).toList();
    } else {
      throw Exception(
        'Failed to load remote todos (HTTP ${response.statusCode})',
      );
    }
  }

  Future<RemoteTodo> createTodo(RemoteTodo todo) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(todo.toJson()),
    );

    if (response.statusCode == 201) {
      return RemoteTodo.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        'Failed to create remote todo (HTTP ${response.statusCode})',
      );
    }
  }
}
