import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/CartBottomBar.dart';
import 'package:grocery_app/widgets/CartItemSamples.dart';
class Cartpage extends StatefulWidget {
  const Cartpage({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  bool checkValue=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
Padding(padding:EdgeInsets.symmetric(vertical: 15,horizontal: 15),
child: Row(
  children: [
    InkWell(
      onTap: (){
        Navigator.pop(context);
      },
      child: Icon(Icons.arrow_back,
      size:28,
      ),
    ),
    SizedBox(width: 15,),
    Text('My Cart',
    style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Color(0xFFFFB608),
    ),),
    Spacer(),
    Container(
      padding:EdgeInsets.all(8)  ,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            spreadRadius: 1,
            blurRadius: 1,
          ),
        ],
      ),
      child: Icon(Icons.notifications,
      size:30,
      color: Color(0xFFFFB608),
      ),
      ),
  ],
),
),
Container(
  padding: EdgeInsets.only(top: 10,),
  color: Colors.grey.shade200,
  child: Column(
    children: [
      CheckboxListTile(
        activeColor:Color(0xFFFFB608) ,
        title: Text('Select all items',
        style: TextStyle(
          fontSize: 18,

        ),),
        value:checkValue , 
        onChanged:(newValue){
          setState(() {
            checkValue=newValue!;
          });
        },
        controlAffinity: ListTileControlAffinity.leading, ),
        Divider(height: 30,thickness: 1,),
        CartItemSamples(),
        Container(
          margin: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Sub Total:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(162, 0, 0, 0),
                  ),),
                  Text('\$100',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(162, 0, 0, 0),
                  ),)
                ],
              ),
              Divider(height: 20,thickness: 1,),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Delivery Fee:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(162, 0, 0, 0),
                  ),),
                  Text('\$20',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(162, 0, 0, 0),
                  ),)
                ],
              ),
              Divider(height: 20,thickness: 1,),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Discount:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(162, 0, 0, 0),
                  ),),
                  Text('-10',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(162, 0, 0, 0),
                  ),)
                ],
              )
            ],),
        )
    ],
  ),
)
        ],
      ),
      bottomNavigationBar: Cartbottombar(),
    );
  }
}