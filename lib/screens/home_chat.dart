import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/providers/home_bottomnavigationbar.dart';
import 'package:my_app/providers/provider_screen1.dart';
import 'package:my_app/providers/provider_screen2.dart';
import 'package:my_app/providers/shop_provide.dart';

import 'package:provider/provider.dart';


class Screen1 extends StatelessWidget {
  const Screen1 ({super.key});

  @override
  Widget build(BuildContext context) {
 final provider = context.watch<ProviderScreen1>();
 final TextEditingController controller1 = TextEditingController();
 final TextEditingController controller2 = TextEditingController();
  final _formjey = GlobalKey<FormState>();

  return Scaffold( 
    floatingActionButton: FloatingActionButton(onPressed: () {
      showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return SizedBox(
                height: 300,
                child: Container( 
                  decoration: BoxDecoration( 
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12)

                  ),
                  child: Form(
                  key:_formjey,
                                      
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center, 
                      children: [ 

                      ListTile( 
                        trailing: Icon(Icons.close),
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                        
                      TextFormField( 
                        controller: controller1,
                      decoration: InputDecoration( 
                       prefixIcon: Icon(Icons.person_outline),
                        hintText: 'Введи привычку',

                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                         focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none
                      ),
                     onChanged: (value) => provider.isTexts(value),

                     validator: (value) {
                       
                     
                       if (value == null || value.isEmpty) {
                        return 'Поле обязательно нужно заполнять';
                       }
                       return null;
                     },
                    
                      
                      
                      ),
                        
                      const SizedBox(height: 12),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        controller: controller2,
                        
                        decoration: InputDecoration( 
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.looks_one_outlined),
                        hintText: 'Введи время',
                        focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none
                      ),
                       onChanged: (value) => provider.isTexts(value),

                     validator: (value) {
                       
                     
                       if (value == null || value.isEmpty) {
                        return 'Поле обязательно нужно заполнять';
                       }
                       return null;
                     },
                      ),
                      const SizedBox(height: 24,),
                      ElevatedButton(onPressed: () { 
                        if (_formjey.currentState!.validate()) {
                        context.read<ProviderScreen1>().isTreker(controller1.text);
                        context.read<ProviderScreen1>().isTrekers(controller2.text);
                        provider.isCheck.add(false);
                        
                      
                      
                      
                          Navigator.pop(context);
                        }
                    
                        
                      }, child: const Text('Добавить'))
                      ],
                    ),
                  ),
                ),
              );
            }
      );
    },
    
    child: Icon(Icons.add,color: Colors.white,),),


  body: CustomScrollView(
    slivers: [
      SliverAppBar( 
        title: const Text('Today'),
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
                  const Text('Your Progress',style: TextStyle(fontSize: 18),),

                  const SizedBox(height: 12,),
               
              
                Text('Today you did it: ${provider.treker.length} and (${provider.treker.length }%) ',style: TextStyle(fontSize: 24), ),

                   const SizedBox(height: 12,),

                   LinearProgressIndicator( 
                    value: provider.treker.length.toDouble() / 100
                   ),

                  const SizedBox(height: 12,),

                 Text('Keep the streak alive! You re doing great',style: TextStyle(fontSize: 18,),)
                ],
              ),
            )
          ],
        ),
      ),
      SliverToBoxAdapter( 
        child: const SizedBox(height: 8,),
      ),
      
    SliverToBoxAdapter( 

  child: Center(
      child: Column(
        children: [
        
        if (provider.treker.isEmpty) 
        Text('Напиши свою привычку')
        ]
      )
  ),
),
  
  
   if (provider.treker.isNotEmpty)
      SliverList.builder(
        itemCount:provider.treker.length,
        itemBuilder:(context, index) {
         return Container( 
          width: double.infinity,
          margin: EdgeInsets.all(10),
         
          decoration: BoxDecoration( 
          color: Colors.white,
          borderRadius: BorderRadius.circular(8)
          ),
          child: CheckboxListTile(
            
            title: Text('${provider.treker[index]}',
            style: 
            TextStyle(fontSize: 20, decoration: provider.isCheck[index] ? TextDecoration.none : TextDecoration.lineThrough
              ),),
            subtitle: Text(provider.isCheck[index] ?
              provider.number[index].toString() : 'Не выполнено',style: TextStyle(fontSize: 16),),
              
            value: provider.isCheck[index], 
            onChanged:(value) {
            
            
            provider.treker.length;
            context.read<ProviderScreen1>().isChecking(index);
           
          },
          ),
         );
      
      },),
    
      ]
    )
);
    
      
   
      
     

  }
}
