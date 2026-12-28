import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/shop_provide.dart';







class RegisterScreen extends StatelessWidget {
     RegisterScreen ({super.key});

 
   final _formKey = GlobalKey<FormState>();
   final TextEditingController controller1 = TextEditingController();
     final TextEditingController controller2 = TextEditingController();
   final TextEditingController controller3 = TextEditingController();
    @override
  Widget build(BuildContext context) {
  
  
   final screen = context.watch<MyClass>();
   
    return Scaffold( 
       appBar: AppBar( 
        
        title: Text('Регистрация'),
        centerTitle: true,
       ),
        body: Padding(padding: EdgeInsets.all(16) ,
        child: Form(
          
          key: _formKey,
          
          child: Column( 
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ 
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration( 
                 
                 color: Colors.white
              
                ),
                
                child: 
              TextFormField(
                controller: controller1,
                decoration: InputDecoration(
                
                prefixIcon: Icon(Icons.mail),
                hintText: 'Введите email',
                suffixIcon: IconButton(onPressed: () {
                 
               
                controller1.clear();
                }, 
                icon: Icon(Icons.close)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12)
                
                ),
              
           onChanged: (value) => screen.setEmail(value),
            
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Поле не может быть пустым';
                }
                if (!value.contains('@') ) {
                  return 'Введите корректный email (нужна собачка @)';
                }
                if(value.startsWith(RegExp(r'[0-9]'))) {
                  return 'Вводи нормальный email';
                }
               
                
                
                return null;
              },
              ),
              ),
              const SizedBox(height: 12,),
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration( 
                 
                 color: Colors.white
              
                ),
                child: TextFormField( 
                  controller: controller2,
                 obscureText:screen.ispassword,
                  decoration: InputDecoration( 
                    prefixIcon: Icon(Icons.password),
                    hintText: 'Введи пароль',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                    suffixIcon: IconButton(onPressed: () {
                    context.read<MyClass>().isPassword();
                    }, icon: screen.ispassword ? 
                    Icon(Icons.visibility_off) : Icon(Icons.visibility))
                    
           
               
                
                 
                  ),
                  onChanged: (value) => screen.setEmail(value),
                  
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Поле не может быть пустым';
                    }
                    if (value.length < 6) {
                    
                      return 'Пароль не может быть короче 6 слов';
                    }
                     if(value.startsWith(RegExp(r'[0-9]'))) {
                      return 'Буквы вводи';
                     }
                    return null;
                  },
                ),

                ),
                const SizedBox(height: 12,),
                 Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration( 
                 
                 color: Colors.white
              
                ),
                child: TextFormField( 
                controller: controller3,
                  decoration: InputDecoration( 
                    prefixIcon: Icon(Icons.phone),
                    hintText: 'Введи номер',
                     border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                    suffixIcon: IconButton(onPressed: () {
                    
             
                controller3.clear();
                }, 
                icon: const Icon(Icons.close),
                    ),
                  ),
                  onChanged: (value) => screen.setEmail(value),
                    keyboardType: TextInputType.number,
                  validator: (value) {
                     
                    if (value == null || value.isEmpty) {
                      return 'Поле не должно быть пустым';
                    }
                    if(value.contains(RegExp(r'[a-zA-Z]'))) {
                     
                      return 'Вводи цифру';
                    
                    }
                    if (value.length > 20) {
                      return 'Цифры не должны превышать 12 цифр';
                    }
                    return null;
                  },
                ),
                 ),
             const SizedBox(height: 20,),
             ElevatedButton(onPressed: () { 
              context.push('/login');
             }, 
             child: const Text('Войти')),
             const SizedBox(height: 8,),
             ElevatedButton(onPressed: ()  async {
              if(_formKey.currentState!.validate()) {
              
                try {
                  await FirebaseAuth.instance.createUserWithEmailAndPassword(email: controller1.text.trim(), password: controller2.text);
                
              
               
               
            
              
                if (!context.mounted) return; 
                 ScaffoldMessenger.of(context).
                 
                 showSnackBar(SnackBar(content: Text('Регистрация успешно прошло',textAlign: TextAlign.center,),duration: Duration(seconds: 1),
                 ),
                 );
              
              } on FirebaseAuthException catch (e) {
               if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? 'Ошибка регистрации')));
              }
             
              
              }
               if(_formKey.currentState!.validate()) {
               context.go('/home');
               }
             }, 
             
             
             child: Text('Зарегаться'),
             
             ),
            
                    
            ],
  
          )
          ),
        )
        
       
      
    );
    
    
  }
}



