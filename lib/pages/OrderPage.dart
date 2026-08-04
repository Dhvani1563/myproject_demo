import 'package:flutter/material.dart';
class Orderpage extends StatefulWidget {
  const Orderpage({super.key});

  @override
  State<Orderpage> createState() => _OrderpageState();
}

class _OrderpageState extends State<Orderpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:ListView(
        children: [
          Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.all(20),
            child: InkWell(
              onTap: (){
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back,
              size:28),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(left:15,top: 20),
                alignment: Alignment.centerLeft,
                child:Text('Fill Order Details',
                style: TextStyle(
                  fontSize: 25,
                  color: Color.fromARGB(162,0, 0, 0),
                  fontWeight: FontWeight.bold,
                ),) ,
              ),
              Container(
                margin: EdgeInsets.only(left: 15,top: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                width:370 ,
                decoration: BoxDecoration(
                  color:Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'First Name',
                    hintStyle: TextStyle(
                      fontSize:20,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 15,top: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                width:370 ,
                decoration: BoxDecoration(
                  color:Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Last Name',
                    hintStyle: TextStyle(
                      fontSize:20,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 15,top: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                width:370 ,
                decoration: BoxDecoration(
                  color:Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Mobile Number',
                    hintStyle: TextStyle(
                      fontSize:20,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 15,top: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                width:370 ,
                decoration: BoxDecoration(
                  color:Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Email',
                    hintStyle: TextStyle(
                      fontSize:20,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 15,top: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                width:370 ,
                decoration: BoxDecoration(
                  color:Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Address',
                    hintStyle: TextStyle(
                      fontSize:20,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 15,top: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                width:370 ,
                decoration: BoxDecoration(
                  color:Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'City',
                    hintStyle: TextStyle(
                      fontSize:20,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 15,top: 20),
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                width:370 ,
                decoration: BoxDecoration(
                  color:Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Postal/Zip Code',
                    hintStyle: TextStyle(
                      fontSize:20,
                    ),
                  ),
                ),
              ),
              SizedBox(height:50,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton(onPressed: (){
                  Navigator.pushNamed(context, 'orderPage');
                  },
                  style: ElevatedButton.styleFrom(
                  
                    backgroundColor: Color(0xFFFFB608),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ), child: Text('Order Now',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  
                  ),),
                  ),
                ),
              )
            ],
          )
        ],
      )
    );
  }
}