import 'package:flutter/material.dart';
class Cartbottombar extends StatefulWidget {
  const Cartbottombar({super.key});

  @override
  State<Cartbottombar> createState() => _CartbottombarState();
}

class _CartbottombarState extends State<Cartbottombar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Color(0xffff5f9fd),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(padding: EdgeInsets.only(top: 10),
          child:Row(
            children: [
              Icon(Icons.discount,
              color: Color(0xFFFFB608),),
              Text('Use Promo Coupons',
              style: TextStyle(
                fontSize: 18,
                color: Color.fromARGB(162, 0, 0, 0),
              ),),
            ],
          ),),
          Divider(height: 25,thickness: 1,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Total',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color.fromARGB(162, 0, 0, 0),
                    fontWeight: FontWeight.bold,
                  ),),
                  SizedBox(height: 5,),
                  Text('\$120',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFFFB608),
                    fontWeight: FontWeight.bold,
                  ),),
                ],
              ),
              ElevatedButton(onPressed: (){
Navigator.pushNamed(context, 'orderPage');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFFB608),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                )
              ), child: Text('Check Out',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,

              ),),)
            ],
          )
        ],
      ),
    );
  }
}