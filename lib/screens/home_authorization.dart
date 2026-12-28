import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../providers/provider_Authorization_screen.dart';

class AuthorizationScreen extends StatelessWidget {
   AuthorizationScreen ({super.key});

final _formpey = GlobalKey<FormState>();

 final TextEditingController controller4 = TextEditingController();

      final TextEditingController controller5 = TextEditingController();

  @override
  Widget build(BuildContext context) {
   
       final screens = context.watch<ProviderAuthorizationscreen>();
    return Scaffold( 
      
      appBar: AppBar( 
        title: const Text('Авторизация'),
      centerTitle: true,
      ),
      body: Padding(padding: EdgeInsets.all(16),
      child: Form(
        key: _formpey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [ 
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration( 
             color: Colors.white,
             
              ),
          child:TextFormField( 
            controller: controller4,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.email), 
              hintText: 'Введи почту',
              suffixIcon: IconButton(onPressed: () {
                controller4.clear();
              }, icon: Icon(Icons.close)),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 12)
            ),
            onChanged:(value) => screens.isEmails(value),

            validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Поле не может быть пустым';
            } 
            if (!value.contains('@'))  {
              return 'Введи @';
            }
            if (value.startsWith(RegExp(r'[0-9]'))) {
              return 'Не вводи вначале цифры';
            }
            return null;
            },
            
          )
            ),
            const SizedBox(height: 8,),
            Container(
              padding: EdgeInsets.all(8), 
              decoration: BoxDecoration( 
                color: Colors.white,

              ),
              child: TextFormField( 
                controller: controller5,
                obscureText: screens.isPassword ,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.password),
                  hintText: 'Введи пароль',
                  suffixIcon: IconButton(onPressed: () {
                    context.read<ProviderAuthorizationscreen>().isPasswords();
                  }, icon: screens.isPassword ? Icon(Icons.visibility_off) : Icon(Icons.visibility)),
                  contentPadding: EdgeInsets.symmetric(vertical: 12), 
                  border: InputBorder.none
                ),
                onChanged: (value) => screens.isEmails(value),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Поле не должно быть пустым';
                  } 
                  if (value.length < 6) {
                    return 'Нельзя вводить пароль меньше 6';
                  }
                  if (value.startsWith(RegExp('r[0-9]'))) {
                    return 'Не вводи вначале цифры строго буквы';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 8,),
            ElevatedButton(onPressed: () async {
            if(_formpey.currentState!.validate()) {
               

              try {
             await FirebaseAuth.instance.signInWithEmailAndPassword(email: controller4.text.trim() , password: controller5.text);
        
           
            
           
            
             if (!context.mounted) return;
             
            
             ScaffoldMessenger.of(context).
             showSnackBar(SnackBar(content:  Text('Авторизация прошла успешно',textAlign: TextAlign.center,),
             ),
             
             );
             if (_formpey.currentState!.validate()) {
             context.go('/home');
               
              
              
             }

             } 
             
             
             on FirebaseAuthException catch(e) {
                
               if(!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:  Text(e.message ?? 'Такого аккаунта нету')));
           
                
         
              } 
              
             
              
            

            }
              
            },
            
  
                    
              
              
            
            
      
            
              
              

            
             child:  Text('Войти'))
          ],
        )
        ),
      ),
    );
  }
}