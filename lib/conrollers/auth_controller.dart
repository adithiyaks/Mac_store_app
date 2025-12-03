
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mac_store_app/global_variables.dart';
import 'package:mac_store_app/models/user.dart';
import 'package:http/http.dart' as http;
import 'package:mac_store_app/services/manage_http_response.dart';
import 'package:mac_store_app/views/screens/authentication_screens/login_screen.dart';
import 'package:mac_store_app/views/screens/main_screen.dart';


class AuthController {
  Future<void> signUpUsers({
    required context,
    required String email,
    required String fullname,
    required String password,
  }) async {
    // Implement sign-up logic here
    try{
      User user = User(id:'', fullname: fullname, email: email, city: '', state: '', locality: '', password: password, token: '');
      // print(user.toJson());
      // print('$uri/api/signup');
      http.Response response = await http.post(Uri.parse('$uri/api/signup'),
        body: user.toJson(),
        headers: <String, String>{'Content-Type': 'application/json; charset=UTF-8',},
      );
      // print('Response status: ${response.statusCode}');

    manageHttpResponse(response: response, context: context,onSuccess: (){
      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
      showSnackbar(context, 'Account created successfully');
    });
    }
    catch (e) {
      print('Signup error: $e');
      showSnackbar(context, 'Signup failed. Please try again.');
}}
  

// Singnin API end point
  Future<void> signInUsers({
    required context,
    required String email,
    required String password,
  }) async {
    // Implement sign-in logic here

    try {
      
      http.Response res = await http.post(Uri.parse('$uri/api/signin'),
        body: jsonEncode({'email': email, 'password': password}),
        headers: <String, String>{'Content-Type': 'application/json; charset=UTF-8',},
      );
      // print('Response status: ${res.statusCode}');

      manageHttpResponse(response: res, context: context, onSuccess: () {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const MainScreen()), (route) => false);
        showSnackbar(context, 'Signin successful');
      
      });
    } catch (e) {
      print('Signin error: $e');
      showSnackbar(context, 'Signin failed. Please try again.');
    }
}
}