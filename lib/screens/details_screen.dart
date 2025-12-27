import 'package:flutter/material.dart';
import '../widgets/edit_intent_form.dart';
import 'post_model.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen(this.intent, {super.key});
  // final Map dataMap;
  final User intent;
  //TODO ::get all data
  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool _isEditing = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.intent.tag),
        // title: Text("${widget.dataMap['tag']}"),
        actions: [
          IconButton(
            onPressed: () => setState(() {
              _isEditing = !_isEditing;
            }),
            icon: const Icon(Icons.edit),
          )
        ],
      ),
      body: _isEditing
          ? EditFAQCardForm(widget.intent)
          : Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.intent.context} FAQ',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Patterns:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final pattern in widget.intent.patterns)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text('- $pattern'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Responses:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(widget.intent.responses.join('-')),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tag: ${widget.intent.tag}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
