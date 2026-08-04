import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:get/get.dart';
import 'package:grocery_app/authentication/wrapper.dart';

class Otppage extends StatefulWidget {
  final String vid;
  final String pid;
  const Otppage({super.key,required this.vid,required this.pid});

  @override
  State<Otppage> createState() => _OtppageState();
}

class _OtppageState extends State<Otppage> {
  var code='';
  SignIn()async{
    PhoneAuthCredential credential =PhoneAuthProvider.credential(
      verificationId: widget.vid, 
      smsCode: code,
      );
     try{
      await FirebaseAuth.instance.signInWithCredential(credential).then((value){
        Get.offAll(Wrapper());
      });
     }on  FirebaseAuthException catch(e){
      Get.snackbar('Error Occured', "${e.code}\n${e.message}");
     }catch(e){
      Get.snackbar('Error Occured', e.toString());
     }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body:ListView(
        shrinkWrap: true,
        children: [
          Image.asset('assets/images/otp_image.jpg',height: 330,width: 330,),
          Center(child: Text('OTP verification',style: TextStyle(fontSize: 25,color: Colors.black),),),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 6),
            child: Text('Enter OTP send to +919316066133',textAlign: TextAlign.center,),
          ),
          SizedBox(height: 20,),
          textcode(),
          SizedBox(height: 80,),
          button(),
        ],
      )
    );
  }

  Widget button(){
    return ElevatedButton(onPressed: (){
SignIn();
    }, child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80),
      child: Text('Verify & Proceed',style: TextStyle(fontSize: 18.0,color: Colors.white,fontWeight: FontWeight.bold)),
    ),
    );
  }
  Widget textcode(){
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Pinput(
          length: 6,
          onChanged: (value){
            setState(() {
              code=value;
            });
          },
        ),
      ),
    ) ;
  }
}