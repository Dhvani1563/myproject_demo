import 'package:flutter/material.dart';
class CartItemSamples extends StatefulWidget {
  const CartItemSamples({super.key});

  @override
  State<CartItemSamples> createState() => _CartItemSamplesState();
}

class _CartItemSamplesState extends State<CartItemSamples> {
  bool checkValue=false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for(int i=1; i<4;i++)
        Container(
          margin: EdgeInsets.symmetric(vertical: 5,horizontal: 12),
          child: Column(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: checkValue, 
                        onChanged: (newValue)
                        {
                          setState(() {
                            checkValue=newValue!;
                          });
                        }),
                        Container(
                          height: 70,
                          width: 70,
                          padding: EdgeInsets.all(5),
                          margin: EdgeInsets.only(left: 5),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 255, 230, 177),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                               color: Colors.black12,
                                blurRadius: 1,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Image.asset('assets/images/fruit$i.png',
                          fit: BoxFit.contain,),
                        ),
                        Padding(
                          padding:EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                            children: [
                              Text('Item Name',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(162, 0, 0, 0),
                              ),),
                              SizedBox(height: 12,),
                              Row(
                                children: [
                                  Text('\$50',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFFFB608),
                                  ),),
                                  SizedBox(width: 5,),
                                  Text('/ 5KG',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Color(0xFFFFB608),
                                  ),), 
                                ],
                              ),
                            ],), ),
                            Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Icon(Icons.delete,
                                      color: Colors.redAccent,),
                                      SizedBox(height: 10,),
                                      Row(
                                        children: [
                                          Container(
                                            height: 25,
                                            width:25,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color:Color(0xFFFFB608),
                                              borderRadius: BorderRadius.circular(5),
                                            ),
                                            child: Text('-',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 28,
                                            ),),
                                          ),
                                          Container(
                                            margin: EdgeInsets.symmetric(horizontal: 10),
                                            child: Text('1',style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Color.fromARGB(162, 0, 0, 0),
                                            ),),
                                          ),
                                          Container(
                                            height: 25,
                                            width:25,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color:Color(0xFFFFB608),
                                              borderRadius: BorderRadius.circular(5),
                                            ),
                                            child: Text('+',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 22,
                                            ),),
                                          ),
                                        ],
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 20,),
        Divider(thickness: 1,),
                ],
              ),
        
        
        
                        ],), 
                        
                        
                        
                        ),
      ],
    );

           

  }
}