// final helloworlprovider = Provider((_) => 'Hello World from Riverpod!');
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:learning/models/meal_model.dart';

final counterstateprovider = StateProvider<int>((ref) {
  int counter = 0;
  return counter;
});

final mealprovider = FutureProvider<meal>((ref) async{
  final dio= Dio();
  final response = await dio.get('https://www.themealdb.com/api/json/v1/1/random.php');
  

return meal.fromjson(response.data['meals'][0]);


});

   