import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/notification/notification.dart';
import 'package:my_app/providers/provider_screen1.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class Screen4 extends StatefulWidget {
  const Screen4 ({super.key});

  @override
  State<Screen4> createState() => _Screen4State();
}

class _Screen4State extends State<Screen4> {
 final String? email = FirebaseAuth.instance.currentUser?.email;

 final uid = FirebaseAuth.instance.currentUser?.emailVerified ?? false;

  @override
  Widget build(BuildContext context) {
  return Scaffold( 
    appBar: AppBar( 
      title: Text('Настройки'),
    ),
    body: CustomScrollView( 

      slivers: [
        SliverToBoxAdapter( 
          child: const SizedBox(height: 8,),
          
        ),
        SliverToBoxAdapter(
          child: Padding(padding: EdgeInsets.symmetric(horizontal: 8),
        child:   Container(
           padding: EdgeInsets.symmetric(vertical: 8,horizontal: 8),
          width: double.infinity,
          
            decoration: BoxDecoration( 
              color: Colors.white,
              borderRadius: BorderRadius.circular(12)    
            ),
            child: ListTile( 
              leading: CircleAvatar(radius: 25,  child: Icon(Icons.people,size: 30),),
              title: Text(FirebaseAuth.instance.currentUser?.email ?? 'Почта не найдено'),
              subtitle:  Text(FirebaseAuth.instance.currentUser?.emailVerified == true ? 'Почты нет' : 'Почта есть' )
            ),
          ),
      ),
        ),
        SliverToBoxAdapter( 
          child: const SizedBox(height: 12,),
        ),
        
       DeleteScreen(),
        SliverToBoxAdapter( 
          child: const SizedBox(height: 12,),
        ),
        SliverToBoxAdapter( 
          child: const SizedBox(height: 4,),
        ),
        ThemeScreen(),
          SliverToBoxAdapter( 
            child: const SizedBox(height: 12,),
          ),
         Notificationscreen(),
          SliverToBoxAdapter( 
            child: const SizedBox(height: 12,),
          ),
          SupportScreen(),
          SliverToBoxAdapter( 
            child: const SizedBox(height: 12,),
          ),
      
        SliverToBoxAdapter( 
          child: Padding(padding: EdgeInsets.symmetric(horizontal: 16), 
           child: Container(
                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                     
                     width: double.infinity,
       
          decoration: BoxDecoration( 
            
            color: Colors.white,
             borderRadius: BorderRadius.circular(8)
          ),
         child:  Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
           Text('Выход из аккаунта',style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600),),
             IconButton(onPressed: () {
                final screenContext = context;
              showDialog(context: context, builder: (BuildContext context) => AlertDialog( 
                title: const Text('Вы хотите выйти из аккаунта?'),
                content: const Text('Если что сможете зайти по авторизации'),
                actions: [ 
                  TextButton(onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  Navigator.pop(context);
                  if (!context.mounted) return;
             
                 
                  screenContext.go('/register');
                   
                  }, child: const Text('Да')
                  ),
                     TextButton(onPressed: () {
                      Navigator.pop(context);
                     }, child: const Text('нет')),
                     
                ],
              )
              );
              
              
             
              
              
              
              
              
              }, 
                     icon:  Icon(Icons.logout)
              ),
           ]
          ),
        )
      
    )
  ),


      ]
    )
  );
  
  

        
        
     
    
    
 
  
  

  
  }
}


class DeleteScreen extends StatelessWidget {
  const DeleteScreen ({super.key});

  @override
  Widget build(BuildContext context) {
  return SliverToBoxAdapter( 
          child: Padding(padding: EdgeInsets.symmetric(horizontal: 16), 
          
          
        child:   Container( 
            padding: EdgeInsets.symmetric(vertical: 8,horizontal: 8),
           width: double.infinity,
            decoration: BoxDecoration( 
              color: Colors.white,
              borderRadius: BorderRadius.circular(8)
              
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, 
              children: [ 
               const Text('Очистить историю'),
               IconButton(onPressed: () {
                showDialog(context: context, builder: (BuildContext context) => AlertDialog( 
                title: const Text('Вы хотите очистить историю?'),
                content: const Text('Вся история будет удалена'),
                actions: [ 
                  TextButton(onPressed: () {
                    context.read<ProviderScreen1>().isClear();
                    Navigator.pop(context);
                  }, child: const Text('Да')
                  ),
                  TextButton(onPressed: () {
                    Navigator.pop(context);
                  }, child: const Text('Нет')
                  ),
                ],
                ),
                
                );
               }, icon: Icon(Icons.delete,color: Colors.red,))
              ],
            ),
          ),
          )

        );
  }
}




class ThemeScreen extends StatelessWidget {
const ThemeScreen ({super.key});

@override
  Widget build(BuildContext context) {
final provider = context.watch<ProviderScreen1>();
final _formhey = GlobalKey<FormState>();
return SliverToBoxAdapter( 
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 16),
        child: Container( 
          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
          width: double.infinity,
          decoration: BoxDecoration( 
            color: Colors.white,
            borderRadius: BorderRadius.circular(8)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, 
            children: [ 
           const Text('Оставить отзыв'),
            IconButton(onPressed: () {
              showModalBottomSheet(
                context: context,isScrollControlled: false, builder: (BuildContext context) => 
                 
                    Container( 
                  
                    margin: EdgeInsets.all(8),
                      decoration: BoxDecoration( 
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8)
                      ),
                      child: Form(
                        
                        key: _formhey,
                        
                        child: Column(
                            children: [
                              

                              TextFormField(
                                
                                decoration: InputDecoration(
                                 prefixIcon: Icon(Icons.text_format), 
                                  hintText: 'Напиши отзыв',
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                 onChanged: (value) => provider.isForm(value) ,
                                  validator: (value) {
                                    
                                  
                                   if (value == null || value.isEmpty) {
                                    return 'Поле не должен быть пустым';
                                   }
                                   return null;
                                  }
                              ),
                              
                             const SizedBox(height: 8,),
                             ElevatedButton(onPressed: () {
                              if(_formhey.currentState!.validate());
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Спасибо за отзыв',),duration: Duration(seconds: 1),));
                             }, child: const Text('Отправить отзыв'))
                            ]
                        ),
                      )
            
                    )
              );
              
            }, icon: Icon(Icons.people))
            ],
          ),
        ),
        ),
          );
}
}

class Notificationscreen extends StatelessWidget {
  const Notificationscreen ({super.key});
@override
  Widget build(BuildContext context) {
    
  

return  SliverToBoxAdapter( 
          child: 
        
        
       Padding(padding: EdgeInsets.symmetric(horizontal: 16),
        child: Container( 
          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
          width: double.infinity,
          decoration: BoxDecoration( 
            color: Colors.white,
            borderRadius: BorderRadius.circular(8)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, 
            children: [ 
           const Text('Разрешить уведомление'),
          ElevatedButton(onPressed: () async {
              await HabitNotifications.showNotification();
          }, child: const Text('Уведомление'))
            ],
          ),
        ),
        ),
          );
}
}


class SupportScreen extends StatelessWidget {
   const SupportScreen ({super.key});
Future<void> _openTelegram(BuildContext context) async {
  final uri = Uri.parse('https://t.me/Habithelp_bot');

  try {
    final launched = await launchUrl( 
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Не удалось открыть телеграмм')));

      
    } 

    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка с соединением')));
      }
  }
}

Future<void> _openEmail(BuildContext context) async {
  final uri = Uri(
    scheme: 'mailto',
    path: 'support@habittracker.app', 
    queryParameters: {
      'subject': 'Поддержка Habit Tracker',
    },
  );

  try {
    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не удалось открыть почтовое приложение')),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ошибка при открытии почты')),
      );
    }
  }
}
   @override
  Widget build(BuildContext context) {
    return   SliverToBoxAdapter( 
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 16),
        child: Container( 
          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
          width: double.infinity,
          decoration: BoxDecoration( 
            color: Colors.white,
            borderRadius: BorderRadius.circular(8)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, 
            children: [ 
           const Text('Поддержка'),
           IconButton(onPressed: () {
            showCupertinoDialog(context: context, builder: (BuildContext context) => CupertinoActionSheet( 
              title: Text('Telegram',style: TextStyle(fontSize: 20),),
              message: Text('Email'),
            actions: [ 
              TextButton(onPressed: () {
                Navigator.pop(context);
                _openTelegram(context);
              }, child: const Text('Написать телеграмм')),
                TextButton(onPressed: () {
                  _openEmail(context);
                  Navigator.pop(context);
                }, child: const Text('Написать email',style: TextStyle(fontSize: 16),)),
            ],  
            ),
            
            );
           }, icon: Icon(Icons.message))
            ],
          ),
        ),
        ),
          );
  }
}