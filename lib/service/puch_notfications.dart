
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:notfications_test/service/Local_notfication_with_firebase.dart';

class PuchNotfications  {

 static FirebaseMessaging messaging = FirebaseMessaging.instance;
 

 static Future inite()  async {
    
  await messaging.requestPermission();
    
  String? token = await messaging.getToken() ;
    
 FirebaseMessaging.onBackgroundMessage(Onbackgroud);
 FirebaseMessaging.onMessage.listen(

     (RemoteMessage reemotemassage)async{
      LocalNotficationWithFirebase.showNotfications(title:reemotemassage. notification!.title ?? "null" , body: reemotemassage.notification?.body ?? "null");
     }
 );

 log(token??"null");
         
       
     
 }
 static Future<void>Onbackgroud(RemoteMessage reemotemassage)async{
    
    await Firebase.initializeApp();
        log(reemotemassage.notification?.title ??"null");

 }







}