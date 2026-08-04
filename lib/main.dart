import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/authentication/sign_in_page.dart';
import 'package:grocery_app/pages/HomePage.dart';
import 'package:flutter/services.dart';
import 'package:grocery_app/pages/itemPage.dart';
import 'package:grocery_app/pages/CartPage.dart';
import 'package:grocery_app/pages/OrderPage.dart';
import 'package:firebase_core/firebase_core.dart';
Future<void> main()async{
   WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp();

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );

  runApp(const Myapp());
}
class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
  @override
  void initState() {
   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
  return GetMaterialApp(
    theme:ThemeData(
      scaffoldBackgroundColor:Colors.white,
    ),
  debugShowCheckedModeBanner: false,
  routes: {
    "/":(context)=>const Login(),
     "homepage":(context)=>HomePage(),
     "itemPage":(context)=>Itempage(),
     "cartPage":(context)=>Cartpage(),
     "orderPage":(context)=>Orderpage(),
  },
  );
  }
}
