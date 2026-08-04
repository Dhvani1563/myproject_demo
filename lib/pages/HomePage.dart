import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/HomeBottomBar.dart';
import 'package:grocery_app/widgets/HomePagePosts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: ListView(
      padding: EdgeInsets.zero,
      children: [
        SizedBox(height:250,
        child: PageView.builder(itemBuilder: (context, index) {
          return Image.asset('assets/images/all${index+1}.png',
          width:double.infinity,
          fit: BoxFit.cover,);
        },
        itemCount: 3,
        ),
        ),
        SizedBox(height: 20,),
        Container(
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color:Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
        ),
        child:GridView.count(
        padding:EdgeInsets.zero ,
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount:4,
        childAspectRatio: 1,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        shrinkWrap: true,
        children: [
          for(int i=1;i<9;i++)
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 240, 226, 196),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
            ),
            child: Image.asset('assets/images/fruit$i.png',
            
            fit: BoxFit.cover,),
          ),
        ],
        ),
        ),
        Homepageposts(),
      ],
    ),
   bottomNavigationBar: Homebottombar(),
    );
  }
}