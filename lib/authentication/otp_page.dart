
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:grocery_app/authentication/otp_verification.dart';
class Otp extends StatefulWidget {
  const Otp({super.key});

  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  TextEditingController phonenumber = TextEditingController();

  sendcode() async{
    try{
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: '+91${phonenumber.text}',
      verificationCompleted: (PhoneAuthCredential credential){}, 
      verificationFailed: (FirebaseAuthException e){
        Get.snackbar('Error Occured',e.code);
      }, 
      codeSent: (String vid,int? token){
        Get.to(Otppage(vid: vid,pid:vid),);
      },
      codeAutoRetrievalTimeout: (vid){}
      );
    }
    on FirebaseAuthException catch(e){
      Get.snackbar('Error Occured', e.code);
    }catch(e){
      Get.snackbar('Error Occured', e.toString());
    }
  
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: ListView(
  shrinkWrap: true,
  children: [
    Image.asset('assets/images/otp_image.jpg',height: 330,width: 330,),
    Center(child: Text('Your Phone !', style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),)),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 6),
      child: Text('We will send you an one time password on this mobile number'),
    ),
    SizedBox(height: 20,),
    phonetext(),
    SizedBox(height: 50,),
    button(),

  ],
),
    );
  }
Widget button(){
  return ElevatedButton(onPressed: (){
sendcode();
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.lightBlue.shade100,
    padding: EdgeInsets.all(16.0),
  ),
  
   child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 90),
    child: Text('Receive otp',style: TextStyle(fontSize: 11,fontStyle: FontStyle.italic),),
  ));
}      
Widget phonetext(){
  return Padding(padding: EdgeInsets.symmetric(horizontal: 50),
  child: TextField(
    controller: phonenumber,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(
      prefix: Text('+91'),
      prefixIcon: Icon(Icons.phone),
      labelText: 'Enter Phone Number',
      hintStyle: TextStyle(color: Colors.grey),
      labelStyle: TextStyle(color: Colors.grey),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: Colors.black,
        ),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: Colors.blue,
        ),
      ),
    ),
  ),
  
  );
}
}