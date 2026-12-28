import 'package:flutter/material.dart';
import 'package:my_app/notification/notification.dart';
import 'package:my_app/providers/provider_Authorization_screen.dart';
import 'package:my_app/app_Go_router/app_gorouter.dart';
import 'package:my_app/providers/provider_screen2.dart';
import 'package:provider/provider.dart';
import './providers/shop_provide.dart';

import 'package:firebase_core/firebase_core.dart';
import 'providers/home_bottomnavigationbar.dart';
import 'providers/provider_screen1.dart';



void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await HabitNotifications.init();
    runApp(
      MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) =>
      MyClass()),
      ChangeNotifierProvider(create: (context) => HomeBottomnavigationbar(),
      
      ),
      ChangeNotifierProvider(create: (context) => ProviderAuthorizationscreen()),
        ChangeNotifierProvider(create: (context) => ProviderScreen1()),
      ChangeNotifierProvider(create: (context) => ProviderScreen1()),
         ChangeNotifierProvider(create: (context) => ProviderScreen2()),
      
      ],
      
      child: MyApp(),
    ),
    
    );
}

class MyApp extends StatelessWidget {
    const MyApp ({super.key});
    @override
  Widget build(BuildContext context) {
  final provider = context.watch<ProviderScreen1>();
    return MaterialApp( 
        debugShowCheckedModeBanner: false,
         
        
         home: MaterialApp.router( 
          routerConfig: appRouter,
      theme: ThemeData(
            useMaterial3: true,

          scaffoldBackgroundColor: 
           Color(0xFFF0F1F3) ,
           
            
             appBarTheme: const AppBarTheme(centerTitle: true,),
            textTheme: TextTheme(bodyLarge: TextStyle(color:Colors.black,fontWeight: FontWeight.w600,fontSize: 20 ),
             bodySmall: TextStyle(
              color:  Colors.red ),
            bodyMedium: TextStyle(color: Colors.black,  fontSize: 20,fontWeight: FontWeight.w600),
          
            
            ),
            
            floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: Colors.blue),
          
         ),
         
         
       
        
        
    )
    );
  }
}


