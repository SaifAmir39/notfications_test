import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notfications_test/firebase_options.dart';
import 'package:notfications_test/pages/home_page.dart';
import 'package:notfications_test/service/Locale_notfications.dart';
import 'package:notfications_test/service/puch_notfications.dart';

void main()async {

 await WidgetsFlutterBinding.ensureInitialized();
   await LocaleNotfications.inite();
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
 await PuchNotfications.inite();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home: homepage(),
    );
  }}
