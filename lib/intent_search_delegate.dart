import 'package:connect_api/widgets/intent.dart';
import 'package:flutter/material.dart';

import 'controller.dart';
import 'screens/post_model.dart';

class IntentSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return FutureBuilder<List<User>?>(
      // future:Controller.getIntent(query),
      future: Controller.getAllQuestions(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasData) {
          return Center(
              child: IntentWidget(
                  snapshot.data!.where((e) => e.tag.contains(query)).toList()));
        } else {
          return const Center(child: Text('Intent not found'));
        }
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Container(); // No suggestions needed for this search delegate
  }
}
