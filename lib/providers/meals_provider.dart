import 'package:meals/data/dummy_data.dart';
import 'package:riverpod/riverpod.dart';

final meals_provider =Provider((ref){
  return dummyMeals;
});