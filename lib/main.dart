import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:learning/cryptoscreen.dart';
import 'package:learning/models/meal_model.dart';
import 'package:learning/to-do.dart';
import 'package:learning/providider/pro.dart';

void main(){


  runApp(
    ProviderScope(
      child: MyApp()
      )
    );
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     home: TodoPage(),
    );
  }
}

class MyHomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final helloWorld = ref.watch(helloworlprovider);
    // final counterprovider =ref.watch(counterstateprovider);
    AsyncValue<meal> mealdata =ref.watch(mealprovider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.refresh(mealprovider.future);
        },
        child: ListView(
          children: [
            Center(
              child: mealdata.when(data: (data){
                return Column(
                  children: [
                    Text('Meal Name: ${data.strMeal}'),
                    Text('Category: ${data.strCategory}'),
                    Text('Area: ${data.strArea}'),
                  ],
        
                );
        
              }, error: (error,stk){
                return Text('Error: $error');
              }, loading: (){
                return CircularProgressIndicator();
              }),
             
            ),
           
          ],
        ),
      ),
     
      
    );
  }
  
}