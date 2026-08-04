import 'package:flutter/material.dart';
class Homepageposts extends StatelessWidget {
  const Homepageposts({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:EdgeInsets.all(15),
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color:Colors.grey.shade300,
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ]
     
      ),
      child: Column(
        children: [
          Container(
            alignment:Alignment.centerLeft,
            child:Text('Flash Sale',
            style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
            ),
            ),
            ),
            SizedBox(height: 15,),
            GridView.count(
            crossAxisCount:2,
            padding: EdgeInsets.zero,
            childAspectRatio: 0.7,
            physics: NeverScrollableScrollPhysics(),
            crossAxisSpacing: 15,
            mainAxisSpacing:15,
            shrinkWrap: true,
            children: [
              for(int i=1;i<9;i++)
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                color:Color(0xFFF7F5F8),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color:Colors.grey.shade300,
                    spreadRadius: 1,
                    blurRadius: 5,
                  ),
                ],
                ),
                child:Column(
                  children: [
                    InkWell(onTap:(){
                      Navigator.pushNamed(context, "itemPage");
                    } ,
                    child:Image.asset('assets/images/fruit$i.png',
                    fit: BoxFit.contain,
                    height: 100,
                    width: 200,
                    )),
                    SizedBox(height: 35,),
                    Container(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        children: [
                          Text("Item Name",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),),
                          SizedBox(height: 5,),
                      Row(
                        children: [Text('\$50',
                        style:TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFB608),
                        )),
                        SizedBox(width: 5,),
                        Text('/ 1KG',
                        style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                        ),),
                        Spacer(),
                        Icon(Icons.favorite_border,
                        color: Color(0xFFFFB608),
                        size: 25,)
                        
                        ],
                      )
                        ],
                      ),
                    )
                  ],
                )
              )
            ],
            ),
        ],
      ),
    );
  }
}