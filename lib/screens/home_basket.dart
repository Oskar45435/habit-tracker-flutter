import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/providers/provider_screen1.dart';
import 'package:my_app/providers/shop_provide.dart';
import 'package:my_app/providers/provider_screen2.dart';
import 'package:provider/provider.dart';


class Screen2 extends StatefulWidget {
  const Screen2 ({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  @override
  Widget build(BuildContext context) {
      final provider = context.watch<ProviderScreen1>();
    final TextEditingController controller12 = TextEditingController();
    final TextEditingController controller13 = TextEditingController();
   


   
   
  return Scaffold( 



    body: CustomScrollView( 
      slivers: [ 
        SliverAppBar( 
          title: const Text('Habits'),

          
        ),
        SliverToBoxAdapter(
          child: const SizedBox(height: 12,),
        ),
        SliverToBoxAdapter( 
          child: Center(
            child: Column( 
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ 
              if (provider.treker.isEmpty)
              Text('Тут хранится история привычек')
            ],
            )
          ),
        ),
        if (provider.treker.isNotEmpty)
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
           subtitle: Text(provider.number[index].toString()),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [ 
            IconButton(onPressed: () {
            showModalBottomSheet(context: context, 
            builder: (BuildContext context) {
           
          return  Container( 
           height: 250,
              decoration: BoxDecoration( 
                color: Colors.white
              ),
              child: Center(
                child: Column(
                children: [
                  Container(
                   padding: EdgeInsets.all(8),
                    
                    decoration: BoxDecoration( 
                    borderRadius: BorderRadius.circular(8),
                     color: Colors.white.withValues(alpha: 0.4)
                    ),
                  child:TextField( 
                  controller: controller12,
              focusNode: FocusNode(),
           
                  decoration: InputDecoration( 
                     prefixIcon: Icon(Icons.list),
                     hintText: 'Поменяй привычку',
                    border: InputBorder.none,
                     enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12)
                  ),
                  ),
                  ),
                 Container(
                    padding: EdgeInsets.all(8),
                    
                    decoration: BoxDecoration( 
                    borderRadius: BorderRadius.circular(8),
                     color: Colors.white.withValues(alpha: 0.4),
                    ),  
            child:   TextField( 
                  controller: controller13,
                
                 
                     decoration: InputDecoration( 
                      prefixIcon: Icon(Icons.access_time),
                      hintText: 'Поменяй время',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12)
                  ),
                  ),
                 ),
                  const SizedBox(height: 12,),
                  ElevatedButton(onPressed: () {
                   context.read<ProviderScreen1>().isString(index,controller12.text);
                  context.read<ProviderScreen1>().isStrings(index,controller13.text);
                  Navigator.pop(context);
                  }, child: Text('Редактировать'))
                ],
              ),
              ) 
            );
            
            }
            
            );
            }, 
            icon: Icon(Icons.edit)),
            IconButton(onPressed: () {
              
               showDialog(context: context, builder: (BuildContext context) => AlertDialog(        
                  title: const Text('Вы хотите удалить эту историю?'),
                content: const Text('История будет удалена'),

                actions: [
                TextButton(onPressed: (
                  
                ) {
                  Navigator.pop(context); 
                  context.read<ProviderScreen1>().isRemove(index);}, child: const Text('Да')),
                
                 TextButton(onPressed: (
                 
                ) {  Navigator.pop(context);}, child: const Text('Нет')),
                ]
               )
               );
        
            }, icon: Icon(Icons.delete,color: Colors.red,))
              ]
          ),
           )
           );
        },),
      
      
      
      

      ],
    ),
  );
  }
}