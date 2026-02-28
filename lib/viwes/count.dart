import 'package:get/get.dart';

class CounterController extends GetxController {
  var counter = 0.obs;

  increment() {
    counter.value++;
  }

  decrement() {
    counter.value--;
  }
  reset(){
    counter.value=0;
  }
}
