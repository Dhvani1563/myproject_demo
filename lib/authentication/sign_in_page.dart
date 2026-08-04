import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:grocery_app/authentication/otp_page.dart';
import 'package:grocery_app/authentication/sign_up_page.dart';
import 'package:grocery_app/authentication/wrapper.dart';
import 'package:sign_in_button/sign_in_button.dart';
import 'package:grocery_app/pages/HomePage.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}
class _LoginState extends State<Login> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  
  signIn()async{
  try{
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.text, 
      password: password.text);
      Get.offAll(HomePage());
  }catch(e){
    Get.snackbar('Log In Failed', e.toString());
  }
}
 
Future<void> signInWithGoogle() async {
  try {
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize(
      serverClientId:
          '379665360042-jmjkibrh1vrro5m1as12a6ub2g55obg2.apps.googleusercontent.com',
    );

    final GoogleSignInAccount googleUser =
        await googleSignIn.authenticate();

    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
      
    );

    await FirebaseAuth.instance.signInWithCredential(credential);
  } catch (e) {
    print(e);
  }
  Get.offAll(Wrapper());
}
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  title: Text('Login'),
),
body: Container(
  height: double.infinity,
  width: double.infinity,
  color: Colors.lightBlue.shade100,
  child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
          backgroundImage: AssetImage('assets/images/sign in.jpg'),
          radius: 30,
          ),
        ),
      ),

        Padding(
          padding:EdgeInsets.symmetric(horizontal: 20),
          child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               SizedBox(height: 10,),
               Text('Sign in to your\nAccount',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
               SizedBox(height:15 ,),
               Text('Enter your email and password to log in',style: TextStyle(fontSize: 11,color: Colors.black), ),
                SizedBox(height:18 ,),
                Text('Email'), 
                TextField( controller: email,
                decoration: InputDecoration(
                  suffixText:'Enter Your EmailID',
                  suffixStyle: TextStyle(color:Colors.black,fontSize: 7),
                  suffixIcon: Icon(Icons.email,color: Colors.black,),
                   focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                      color: Colors.black,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                      color: Colors.grey,
                    )
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                      color: Colors.black,
                      width:3,
                    )
                  ),
                ),
               ),
               SizedBox(height: 15,),
               Text('Password'),
               TextField( 
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  suffixText:'Enter Your Password',
                  suffixStyle: TextStyle(color: Colors.black,fontSize: 7),
                  suffixIcon: Icon(Icons.remove_red_eye,color: Colors.black,),
                   focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                      color: Colors.black,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                      color: Colors.grey,
                    )
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                      color: Colors.black,
                      width:3,
                    )
                  ),
                ),
               ),
               SizedBox(height: 15,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                            onPressed:(){
                    signIn();
                            } ,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.black,
                              elevation: 5,
                            ), 
                            child: Text('Sign In'),
                            
                            ),
                ),
              SizedBox(height: 11,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: Colors.grey,
                      ),
                    ),
                    Padding
                    (
                      padding: EdgeInsets.symmetric(horizontal: 11),
                      child: Text('Or')),
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                  ),
              ),
              SizedBox(height: 11,),
              SizedBox(
                width: double.infinity,
                child: SignInButton(
                      Buttons.google,
                      text: 'Continue with Google', 
                      elevation: 5,
                      shape: StadiumBorder(),
                      onPressed: (){
                        signInWithGoogle();
                      }),
              ),
              SizedBox(height: 11,),
              SizedBox(
                width: double.infinity,
                child: SignInButton(
                  elevation: 5,
                  shape: 
                  StadiumBorder(),
                  Buttons.facebook, 
                  onPressed: (){}
                  ),
              ),
              SizedBox(height: 11,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: (){
                Get.to(Otp());
                 },
                 style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  
                 ), child: Text('Sign In with OTP',style: TextStyle(color: Colors.black),),
                 ),
              ),
               Center(
                 child: RichText(text: TextSpan(
                  style: TextStyle(color: Colors.black),
                  children: [
                    TextSpan(
                      text: 'Do not have an account?',
                    ),
                    TextSpan(
                      text: 'Sign Up',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()
                      ..onTap = () {
                    Get.to(() => const Signuppage());
                  },
                      
                    ),
                  ]
                 ),
                               ),
               ),
            ],
          ),
        ),
    ],
  ),
),
    );
  }
}



