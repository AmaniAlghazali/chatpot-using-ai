import 'package:flutter/material.dart';

import '../screens/post_model.dart';
import 'edit_intent_form.dart';

class IntentDetails extends StatefulWidget {
  final User intent;

  const IntentDetails(this.intent, {Key? key}) : super(key: key);

  @override
  State<IntentDetails> createState() => _IntentDetailsState();
}

class _IntentDetailsState extends State<IntentDetails> {
  final bool _isEditing = false;
  @override
  Widget build(BuildContext context) {
    return _isEditing
        ? EditFAQCardForm(widget.intent)
        : Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    //  crossAxisAlignment: CrossAxisAlignment.start,
                    shrinkWrap: true,
                    // physics: const NeverScrollableScrollPhysics(),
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
                        child: Text(widget.intent.responses.join('\n')),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tag: ${widget.intent.tag}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
  }
}
