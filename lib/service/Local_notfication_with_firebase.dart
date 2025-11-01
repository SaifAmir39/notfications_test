import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotficationWithFirebase {

 static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
//اول حاجة خدت object من pakage 
 static void ontap(NotificationResponse detalies){} // ايه اللي مفروض يحصل لما يضغط على ال notfication



  static Future<void> inite() async {
    //تاني حاجة دالة تعمل inite لل notfication ## InitializationSettings عن طريق 
    // تاني حاجة دالة تعمل inite لل  seetings خاصة بي == ios&& android  
    
     
    InitializationSettings seettings = InitializationSettings(
      android: AndroidInitializationSettings("@mipmap/ic_launcher"),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      ),
    );
    flutterLocalNotificationsPlugin.initialize(
      seettings,

      onDidReceiveBackgroundNotificationResponse:ontap, 
           // دي اللي مفروض يحصل بتاع ال notfication و app في background
      onDidReceiveNotificationResponse: ontap,
      // دالة يحصل بتاع ال notfication و app في foreground
    );
  }
  
  
  static void showNotfications({required String title,required String body})async{
    // دي الدالة بتاع ال notfication نفسه
         
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "Saif amir",
        "frist local notfication",
        importance: Importance.max, // الاهمية عشان يظهر عادي 
        priority: Priority.high, //  الاهمية عشان يظهر فوق 
        
      ),
      //( NotificationDetails ) notification  دي بتاع الخاصة بال android
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),  
       //( NotificationDetails ) notification  دي بتاع الخاصة بال android
    );
 await flutterLocalNotificationsPlugin.show(1, title, body ,details );

      // دي notfication نسفها  

  }




}