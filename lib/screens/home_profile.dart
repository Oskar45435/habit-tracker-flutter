import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/providers/home_bottomnavigationbar.dart';
import 'package:my_app/providers/provider_screen1.dart';
import 'package:my_app/providers/provider_screen2.dart';
import 'package:my_app/providers/shop_provide.dart';

import 'package:provider/provider.dart';

class Screen3 extends StatelessWidget {
  const Screen3 ({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderScreen1>();
  return Scaffold( 
    body: CustomScrollView(
      slivers: [
     SliverAppBar( 
        title: const Text('Static'),
      ),
      SliverToBoxAdapter( 
        child: Column( 
          children: [ 
            
            Container( 
              width: double.infinity,
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 20),
              decoration: BoxDecoration( 
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column( 
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [ 
                  const Text('total number',style: TextStyle(fontSize: 18),),

                  const SizedBox(height: 12,),
                   
                   if (provider.treker.isEmpty) 
                   Text('Тут будет статистика'),
                    if (provider.treker.isNotEmpty) 
                   Text('${provider.treker.length} кол.привычек   (${provider.treker.length } %) ',style: TextStyle(fontSize: 24), ),

                  const SizedBox(height: 8,),
                   LinearProgressIndicator( 
                    
                  
                    value: provider.treker.length.toDouble() / 100
                   
                   ),

                   const SizedBox(height: 8,),

                 Text('Good job today',style: TextStyle(fontSize: 20,),)
                ],
              ),
      )
      ]
  )
  ),

  SliverToBoxAdapter( 
    child: const SizedBox(height: 16,),
  ),
  SliverToBoxAdapter( 
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        
       Text('My habit '),
     
      ]    )
  ),
  SliverToBoxAdapter( 
    child: const SizedBox(height: 8,),
  ),
  SliverList.builder(
    itemCount:provider.treker.length ,
    itemBuilder:(context, index) {
        
    return Container( 
          width: double.infinity,
          margin: EdgeInsets.all(10),
         
          decoration: BoxDecoration( 
          color: Colors.white,
          borderRadius: BorderRadius.circular(8)
          ),
          child: ListTile(
           title: Text(                                      
           provider.treker[index]   ),                      
        subtitle: Text(provider.number[index].toString(),),


      trailing:   Text( provider.isCheck[index] ?
            'сделанно'  : 'не сделано',style: TextStyle(fontSize: 16),),
    ),
    
          
    );
  },
  )
          ]
    )
  );

  
  }
}