import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/bottomNavigation/home_bottomnavigation.dart';
import 'package:my_app/screens/home_chat.dart';
import 'package:my_app/screens/register_screen.dart';
import 'package:my_app/screens/home_authorization.dart';
import 'package:firebase_auth/firebase_auth.dart';


final GoRouter appRouter = GoRouter(
  initialLocation: FirebaseAuth.instance.currentUser != null ? '/home' : '/register',
  routes: [ 
  GoRoute(path: '/register',builder: (context, state) => RegisterScreen(),),
 GoRoute(path: '/login',builder: (context, state) => AuthorizationScreen(),),
 GoRoute(path: '/home',builder: (context, state) => HomeScreen(),),

  ]
  );