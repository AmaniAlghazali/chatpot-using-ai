import 'package:connect_api/screens/sign_up.dart';
import 'package:connect_api/widgets/intent.dart';
import 'package:flutter/material.dart';
import '../controller.dart';
import '../intent_search_delegate.dart';
import 'post_model.dart';

class Operation extends StatefulWidget {
  const Operation({Key? key}) : super(key: key);

  @override
  State<Operation> createState() => _OperationState();
}

class _OperationState extends State<Operation> {
  List<User> dataShow = [];
  String? word;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Operation'),
        actions: [
          IconButton(
            onPressed: () => showSearch(
              context: context,
              delegate: IntentSearchDelegate(),
            ),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () async {
              await Controller.trainModel().then(
                (v) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(v ? 'Training successfully' : 'Error'),
                  duration: const Duration(seconds: 20),
                  backgroundColor: Colors.blue,
                )),
              );
            },
            icon: const Icon(Icons.access_alarms),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const Sign_up()),
              );
            },
            icon: const Icon(Icons.lock),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Controller.showAddIntentBottomSheet(context),
        label: const Row(
          children: [Icon(Icons.add), Text('Add Intent')],
        ),
      ),
      body: FutureBuilder<List<User>>(
          future: Controller.getAllQuestions(),
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasData) {
              return IntentWidget(snap.data!);
            }

            return const Center(child: Text('Error accord , hata olustu'));
          }),
    );
  }
}
