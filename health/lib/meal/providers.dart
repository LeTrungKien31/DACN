import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/meal_service.dart';

final mealServiceProvider = Provider((ref) => MealService());

final todayMealKcalProvider = FutureProvider<int>((ref) async {
  return ref.watch(mealServiceProvider).todayKcal();
});
