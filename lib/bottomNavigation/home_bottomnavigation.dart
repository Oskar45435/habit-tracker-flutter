import 'package:flutter/material.dart';
import 'package:my_app/providers/home_bottomnavigationbar.dart';
import 'package:provider/provider.dart';

import '../screens/home_chat.dart';
import '../screens/home_basket.dart';
import '../screens/home_profile.dart';
import '../screens/home_screen.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen ({super.key});
 
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeBottomnavigationbar>();
       final List<Widget> pages = [
    Screen1(),
    Screen2(),
    Screen3(),
    Screen4(),
    
   ];
    return Scaffold( 
      body: AnimatedSwitcher(duration: Duration(milliseconds: 300 
      ),
      child:pages[provider.currentindex],
      
      ),
      bottomNavigationBar: BottomNavigationBar(
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w700),

        selectedItemColor:Colors.blue,
      
       type: BottomNavigationBarType.fixed,
        currentIndex: provider.currentindex,
        onTap: (index) {
         context.read<HomeBottomnavigationbar>().bottomnavigationtask(index);
        },
        items:
         
      [
        BottomNavigationBarItem(icon: Icon(Icons.today),label: 'Today'),
         BottomNavigationBarItem(icon: Icon(Icons.history),label: 'Habits'),
          BottomNavigationBarItem(icon: Icon(Icons.numbers),label: 'Static'),
           BottomNavigationBarItem(icon: Icon(Icons.people),label: 'Profile'),
      ])
    );
  }
}
