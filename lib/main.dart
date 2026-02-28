import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/viwes/count.dart';
import 'package:getx/viwes/result.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyAVUgTqKL2r6x86VwflymSQgdLsTLccnbk",
      appId: "1:458011843597:web:46e508d51139b8f534c944",
      messagingSenderId:  "458011843597",
      projectId: "pw-notes-bd6b4""pw-notes-bd6b4" ,
    ),
  );
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(title: Text('Counter app')),
      body: Padding(
        padding: const EdgeInsets.all(50),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(
                () => Text(
                  controller.counter.value.toString(),
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    style: IconButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () {
                      controller.decrement();
                    },
                    icon: Icon(
                      Icons.remove_circle_outline,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    style: IconButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () {
                      controller.increment();
                    },
                    icon: Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Get.snackbar('Complete', 'Your deta succesfully cleaned');
                  controller.reset();
                },
                child: Text('Reset'),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
