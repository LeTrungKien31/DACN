import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/activity_service.dart';

final activityServiceProvider = Provider((ref) => ActivityService());

final todayKcalOutProvider = FutureProvider<int>((ref) async {
  return ref.watch(activityServiceProvider).todayKcalOut();
});
