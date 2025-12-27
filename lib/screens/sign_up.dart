// ignore_for_file: library_private_types_in_public_api, camel_case_types

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'operation.dart';

class Sign_up extends StatefulWidget {
  const Sign_up({super.key});

  @override
  _Sign_upState createState() => _Sign_upState();
}

class _Sign_upState extends State<Sign_up> {
  String? _email;
  String? _password;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 120, left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  'assets/aman.png',
                  width: 200,
                  height: 200,
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  'Email Address',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                    labelText: 'Email',
                    hintText: 'Enter your email address',
                  ),
                  onChanged: (value) {
                    _email = value;
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  'Password',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextField(
                  obscureText: true,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                    labelText: 'Password',
                    hintText: 'Enter your password',
                  ),
                  onChanged: (value) {
                    _password = value;
                  },
                ),
                const SizedBox(height: 32),
                MaterialButton(
                  color: Colors.blue,
                  textColor: Colors.white,
                  child: const Text('Create account'),
                  onPressed: () async {
                    // Try to create a new user account.
                    try {
                      final credential = await FirebaseAuth.instance
                          .createUserWithEmailAndPassword(
                        email: _email!,
                        password: _password!,
                      );

                      // Navigate to the "Operation" screen.
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Operation(),
                        ),
                      );
                    } on FirebaseAuthException catch (e) {
                      // Handle errors.
                      if (e.code == 'weak-password') {
                        // The password is too weak.
                        var snackBar = const SnackBar(
                          content: Text('The password provided is too weak.'),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        print('The password provided is too weak.');
                      } else if (e.code == 'email-already-in-use') {
                        // The account already exists for that email.
                        var snackBar = const SnackBar(
                          content: Text(
                              'The account already exists for that email.'),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        print('The account already exists for that email.');
                      }
                    } catch (e) {
                      // Handle other errors.
                      print(e);
                    }
                  },

                  // child: const Text('Create Account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
//********************************************************************************** */
