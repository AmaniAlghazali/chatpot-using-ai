// ignore_for_file: use_build_context_synchronously, avoid_print, unused_local_variable

import 'dart:convert' show json, jsonDecode, jsonEncode;
import 'dart:developer' show log;
import 'package:connect_api/screens/operation.dart';
import 'package:connect_api/screens/post_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'constants.dart';

class Controller {
  static Future<List<User>> getAllQuestions() async {
    http.Response response = await http.get(Uri.parse('$apiUrl/intents'));
    log('aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa');
    // http.Response response = await http.get(Uri.parse('$apiUrl/intents/search/'));
    List<User> data = [];
    log(response.body);
    if (response.statusCode == 200) {
      final List<Map<String, dynamic>> results =
          List<Map<String, dynamic>>.from(jsonDecode(response.body));
      // return [User.fromJson(results )];

      for (var r in results) {
        data.add(User.fromJson(r));
      }
      // List<User> results =
      //     jsonDecode(response.body).map((e) => User.fromJson(e));

      return data;
    } else {}
    return data;
  }

  static Future<bool> _addIntent(User intent) async {
    http.Response response = await http.post(Uri.parse('$apiUrl/intents'),
        body: jsonEncode(intent.toJson()),
        headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      log('Intent added successfully');
      return true;
    } else {
      log('Failed to add intent: ${response.reasonPhrase}');
    }
    return false;
  }

  static Future<User?> getIntent(String tag) async {
    http.Response response =
        await http.get(Uri.parse('$apiUrl/intents/search/$tag'));

    if (response.statusCode == 200) {
      if (jsonDecode(response.body)['error'] == null) {
        return User.fromJson(jsonDecode(response.body));
      } else {
        return null;
      }
    }
    return null;
    // } else {
    //   throw Exception('Failed to get intent');
    // }
  }

  static Future<bool> updateIntent(
    User intent,
  ) async {
    http.Response response = await http.put(
      Uri.parse('$apiUrl/intents/${intent.tag}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(intent.toJson()),
    );
    if (response.statusCode == 200) {
      return true;
    }
    // handle error here
    return false;
  }

  static void showAddIntentBottomSheet(BuildContext context) {
    String tag = '';
    List<String> context0 = [];
    String intent = '';
    List<String> responses = [];
    List<String> patterns = [];

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return SingleChildScrollView(
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      onChanged: (value) {
                        setState(() {
                          tag = value;
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'tag',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (value) {
                        setState(() {
                          intent = value;
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'Intent',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (value) {
                        setState(() {
                          patterns =
                              value.split(',').map((e) => e.trim()).toList();
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'patterns (comma-separated)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (value) {
                        setState(() {
                          context0 =
                              value.split(',').map((e) => e.trim()).toList();
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'contexts (comma-separated)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (value) {
                        setState(() {
                          responses =
                              value.split(',').map((e) => e.trim()).toList();
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'Responses (comma-separated)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        final added = await _addIntent(User(
                            tag: tag,
                            patterns: patterns,
                            responses: responses,
                            context: context0));
                    
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(added
                                ? 'Intent added succesfully!'
                                : 'Error adding new intent')));
                      },
                      child: const Text('Add Intent'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Future<String?> removeItem(String tag) async {
    http.Response response = await http.post(Uri.parse('$apiUrl/intents/$tag'));
    if (response.statusCode == 200) {
      // setState(() {
      // result = jsonDecode(response.body)['message'];
      return jsonDecode(response.body)['message'];
      // });
    } else {
      throw Exception('error');
    }
  }

  static Future<bool> trainModel() async {
    try {
      const String endpoint = '$apiUrl/training_chatbot.py';
      final response = await http.post(Uri.parse(endpoint));
      if (response.statusCode == 200) {
        log(response.body);
        final responseData = json.decode(response.body);
        log(responseData);
        // return true;
      }
      return false;
    } catch (e) {
      print(e);
    }
    return true;
  }

  static void showDeleteDialog(BuildContext context, User item) => showDialog(
      context: context,
      builder: (context) => AlertDialog(
            title: FutureBuilder<String?>(
                future: removeItem(item.tag),
                builder: (context, snap) =>
                    snap.connectionState == ConnectionState.waiting
                        ? const Center(child: CircularProgressIndicator())
                        : Text(snap.data ?? 'Opps.. Somthing went wrong!')),
            // content: SizedBox(height: 40,child: FutureBuilder<String?>(future: removeItem(item.tag),builder:(context,snap) => snap.connectionState == ConnectionState.waiting? const Center( child: CircularProgressIndicator()):Text(snap.data?? 'Opps.. Somthing went wrong!'))),
            actions: [
              ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Operation()),
                      (Route<dynamic> route) => false,
                    );
                  },
                  child: const Text('OK'))
            ],
          ));
}
