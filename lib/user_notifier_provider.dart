import 'package:flutter/material.dart';
import 'dart:async';
import "package:firebase_auth/firebase_auth.dart";

class UserProvider extends ChangeNotifier {
  String email = "example@gmail.com";
  String password = "******";
  String name = "example";
}
