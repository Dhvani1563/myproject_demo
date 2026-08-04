import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/authentication/wrapper.dart';
class Verify extends StatefulWidget {
  const Verify({super.key});

  @override
  State<Verify> createState() => _VerifyState();
}

class _VerifyState extends State<Verify> {
  Future<void> sendVerifyLink() async {
  try {
   
    final user = FirebaseAuth.instance.currentUser!;
print(user.emailVerified);
    await user.sendEmailVerification();

    Get.snackbar(
      "Success",
      "Verification email sent.",
      
    );
    reload();
  } on FirebaseAuthException catch (e) {
    Get.snackbar(
      "Error",
      e.message ?? "Something went wrong",
    );
  }
}
  Future<void> reload() async {
  await FirebaseAuth.instance.currentUser!.reload();

  final user = FirebaseAuth.instance.currentUser!;

  if (user.emailVerified) {
    Get.offAll(() => Wrapper());
  } else {
    Get.snackbar(
      "Not Verified",
      "Please verify your email first.",
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(
        children: [
          Text('Open your mail and check on the link provided to verify email & reload this page'),
          ElevatedButton(onPressed: (){
            sendVerifyLink();
          }, child: Text('Send an email'),),
         
        ],
      ),),
      
    );
  }
}

