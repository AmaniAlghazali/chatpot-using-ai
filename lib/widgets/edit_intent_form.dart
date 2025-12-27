// ignore_for_file: use_build_context_synchronously

import 'package:connect_api/controller.dart';
import 'package:flutter/material.dart';

import '../screens/post_model.dart';
// import 'intent_details.dart';

class EditFAQCardForm extends StatefulWidget {
  final User intent;

  const EditFAQCardForm(this.intent, {Key? key}) : super(key: key);

  @override
  _EditFAQCardFormState createState() => _EditFAQCardFormState();
}

class _EditFAQCardFormState extends State<EditFAQCardForm> {
  final _formKey = GlobalKey<FormState>();
  late List<String> _context;
  late List<String> _patterns;
  late List<String> _responses;
  late String _tag;

  bool _isUpdated = false;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _context = widget.intent.context;
    _patterns = widget.intent.patterns;
    _responses = widget.intent.responses;
    _tag = widget.intent.tag;
  }

  Future<void> _submitForm() async {
    final updatedIntent = User(
      context: _context,
      patterns: _patterns,
      responses: _responses,
      tag: _tag,
    );
    setState(() {
      _isUpdating = true;
    });
    final _updated = await Controller.updateIntent(updatedIntent);

    setState(() {
      _isUpdated = _updated;
      _isUpdating = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _updated ? 'Intent updated succesfully!' : 'Error updating',
        ),
      ),
    );
    // Call API function to update intent with updatedCard.
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                initialValue: widget.intent.context[0],
                decoration: InputDecoration(labelText: 'Context'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a context.';
                  }
                  return null;
                },
                onSaved: (value) => _context[0] = value!,
              ),
              TextFormField(
                initialValue: widget.intent.patterns.join(','),
                decoration: InputDecoration(
                  labelText: 'Patterns (one per line)',
                ),
                maxLines: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter at least one pattern.';
                  }
                  return null;
                },
                onSaved: (value) => _patterns = value!.split(','),
              ),
              TextFormField(
                initialValue: widget.intent.responses.join(','),
                decoration: InputDecoration(
                  labelText: 'Responses (one per line)',
                ),
                maxLines: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter at least one response.';
                  }
                  return null;
                },
                onSaved: (value) => _responses = value!.split('n'),
              ),
              TextFormField(
                initialValue: widget.intent.tag,
                decoration: InputDecoration(labelText: 'Tag'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a tag.';
                  }
                  return null;
                },
                onSaved: (value) => _tag = value!,
              ),
              SizedBox(height: 16),
              FutureBuilder<bool>(
                builder: (context, snap) {
                  return ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        _submitForm();
                      }
                    },
                    style: ButtonStyle(
                      fixedSize: MaterialStatePropertyAll(
                        Size(double.infinity, 50),
                      ),
                      backgroundColor: MaterialStatePropertyAll(
                        _isUpdated ? Colors.green : Colors.blue,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _isUpdated
                            ? Icon(Icons.check)
                            : _isUpdating
                            ? CircularProgressIndicator(color: Colors.white)
                            : SizedBox(),
                        SizedBox(width: 10),
                        Text('Update Intent'),
                      ],
                    ),
                  );
                }, future: null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
