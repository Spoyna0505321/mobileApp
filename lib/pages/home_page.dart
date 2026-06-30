import 'package:flutter/material.dart';
import "package:firebase_auth/firebase_auth.dart";
import "package:car_mobile_app/auth.dart";

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final User? user = Auth().currentUser;
  Future<void> signOut() async {
    Auth().signOut();
  }

  Widget _userUID() {
    return Text(user?.email ?? 'User email');
  }

  Widget signOutButton() {
    return ElevatedButton(onPressed: signOut, child: Text("sign out"));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[_userUID(), signOutButton()],
          ),
        ),
      ),
    );
  }
}
