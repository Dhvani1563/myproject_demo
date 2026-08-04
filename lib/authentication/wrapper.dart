import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/authentication/sign_in_page.dart';
import 'package:grocery_app/authentication/verify_email.dart';
import 'package:grocery_app/pages/HomePage.dart';
class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder:(context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if(!snapshot.hasData){
          return const Login();
          }
          final user = snapshot.data!;
          final provider=user.providerData.first.providerId;
           if(provider == 'phone'){
            return const HomePage();
           }
           if(provider == 'google.com'){
            return const HomePage();
           }
           if(provider == 'password'){
            if(user.emailVerified){
              return const HomePage();
            }else{
              return const Verify();
            }
           }
           return const Login();
          
        },) ,
    );
  }
}
