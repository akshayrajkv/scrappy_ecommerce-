import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:scrapyapp/SplashScreen.dart';
import 'package:scrapyapp/controller/provider/authProvider.dart';
import 'package:scrapyapp/controller/provider/homeProvider.dart';
import 'package:scrapyapp/controller/provider/userProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), 
      minTextAdapt: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
              ChangeNotifierProvider(
              create: (context) => AuthProvider(),
            ),
            
            ChangeNotifierProvider(
              create: (context) => HomeProvider(),
            ),
              ChangeNotifierProvider(
              create: (context) => UserProvider(),
            ),
          ],
          child: const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: SplashScreen(),
          ),
        );
      },
    );
  }

  
}




