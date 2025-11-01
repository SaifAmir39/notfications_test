import 'package:flutter/material.dart';
import 'package:notfications_test/service/Locale_notfications.dart';

class homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Home Page"),
      ),

     
 body: Center(
   child: Container(
   
   
   child: ListTile(
   leading: GestureDetector(
    onTap: (){

      LocaleNotfications.showNotfications();



    },
     child: Icon(
      Icons.add_alert_rounded,
      color: Colors.indigoAccent,
     ),
   ),
   
   title: Text(
    "Basic Notification",
    style: TextStyle(
      color: Colors.black,
      fontSize: 20,
    ),
   
   ),
   trailing: GestureDetector(
    onTap: (){},
     child: Icon(
      Icons.cancel_outlined,
      color: Colors.red,
     ),
   ),
   
   ),
   
   ),
 ),
 
    );
  }
  



}