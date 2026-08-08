import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeController extends StateNotifier<int> {
  HomeController() : super(0);

  void setBottomNavIndex(int index) {
    state = index;
  }
}
