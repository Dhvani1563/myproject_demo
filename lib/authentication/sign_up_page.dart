import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/authentication/wrapper.dart';
class Signuppage extends StatefulWidget {
  const Signuppage({super.key}); 

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  signUp()async
  {
    try{    
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email.text, 
      password: password.text);
      Get.offAll(Wrapper());
    }on FirebaseAuthException catch (e) {
    Get.snackbar(
      "Signup Failed",
      e.message ?? "Something went wrong",
    );
  } catch (e) {
    Get.snackbar(
      "Error",
      e.toString(),
    );
  }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text('Signup'),
),
body: Center(
  child: Padding(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      children: [
        TextField(
          controller: email,
          decoration: InputDecoration(
            hintText: 'Enter email',
          ),
        ),
        TextField(
          controller: password,
          decoration: InputDecoration(
            hintText: 'Enter Password',
          ),
        ),
        ElevatedButton(
          onPressed:(){
  signUp();
          } , 
          child: Text('Signup')),
          
      ],
    ),
  ),
),
    );
  }
}

