import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../constants.dart';
import 'database.dart';
import 'package:connect_api/screens/login.dart';

import 'info.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SqlFliteModel sqlFliteModel = SqlFliteModel();
  final TextEditingController _controller = TextEditingController();
  final IconData moreIcon = Icons.more_vert;
  String question = '';
  String url = apiUrl;
  List<Map<String, dynamic>> dataList = [];
  reversList() {
    List<Map<String, dynamic>> dataListNew = dataList.reversed.toList();
    return dataListNew;
  }

  showData() async {
    List<Map<String, dynamic>> sqlData =
        await sqlFliteModel.readData('SELECT * FROM chat');
    List<Map<String, dynamic>> newList = List.from(sqlData);

    if (newList == []) {
      setState(() {
        dataList = [];
      });
    } else {
      setState(() {
        dataList = newList;
      });
    }
  }

  getResult() async {
    http.Response response = await http.post(Uri.parse('$url/api'),
        body: jsonEncode({"input": question}),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        });
    if (response.statusCode == 200) {
      Map<String, String> myMap = {
        "question": question,
        "answer": jsonDecode(response.body)['result']
      };
      return myMap;
    } else {
      throw Exception('error');
    }
  }

  Future<void> insertMapIntoDatabase(Map<String, dynamic> customMap) async {
    String query = 'INSERT INTO chat (question, answer) VALUES (?, ?)';
    List<dynamic> params = [
      customMap['question'].toString(),
      customMap['answer'].toString()
    ];
    await sqlFliteModel.insertData(query, params);

    // await sqlFliteModel.insertData(
    // "INSERT INTO chat ('question','answer') VALUES('${customMap['question']}','${customMap['answer'].toString()}')");
  }

  @override
  void initState() {
    super.initState();
    showData();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.purple,
            title: const Text('Chat Application'),
            // centerTitle: true,
            actions: [
              PopupMenuButton(
                itemBuilder: (context) {
                  return [
                    const PopupMenuItem(
                      value: 'Admin',
                      child: Row(
                        children: [
                          Icon(Icons.person),
                          SizedBox(width: 8),
                          Text('Admin'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'details',
                      child: Row(
                        children: [
                          Icon(Icons.ice_skating),
                          SizedBox(width: 8),
                          Text('Details'),
                        ],
                      ),
                      // child: Text('Details'),
                    ),
                  ];
                },
                onSelected: (value) {
                  switch (value) {
                    case 'Admin':
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => const RegisterPage()));
                      break;
                    case 'details':
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const info()));
                      break;
                  }
                },
              ),
            ]),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                  child: ListView.builder(
                      reverse: true,
                      padding: const EdgeInsets.all(10),
                      itemCount: reversList().length,
                      itemBuilder: (context, index) {
                        var item = reversList()[index];
                        return Column(
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: Colors.purple[300],
                                    borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                        bottomRight: Radius.circular(10))),
                                child: Text(
                                  item['question'],
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: Colors.blue[300],
                                    borderRadius: const BorderRadius.only(
                                        topRight: Radius.circular(10),
                                        bottomLeft: Radius.circular(10))),
                                child: Text(
                                  item['answer'],
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                              ),
                            ),
                            const Divider()
                          ],
                        );
                      })),
              TextField(
                controller: _controller,
                onChanged: (value) {
                  question = value;
                },
                decoration: InputDecoration(
                  suffixIcon: TextButton(
                    onPressed: () async {
                      try {
                        Map<String, dynamic> myMap = await getResult();
                        await insertMapIntoDatabase(myMap).then((val) {
                          setState(() {
                            dataList.add(myMap);
                          });
                        });

                        _controller.clear();
                      } catch (e) {
                        print("the error is --->$e.toString()");
                      }
                    },
                    child: const Text(
                      'Send',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  border: const OutlineInputBorder(),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
