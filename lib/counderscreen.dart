import 'package:counterapp_provider/countcontroller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Counderscreen extends StatelessWidget {
  const Counderscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<Countcontroller>().count.count;
    return Scaffold(
      appBar: AppBar(title: const Text("Counter App")),
      body: Center(
        child: Container(
          width: 220,
          height: 380,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 216, 243, 65),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(color: const Color.fromARGB(255, 209, 220, 3)),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("$count"),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: () {context.read<Countcontroller>().increment();}, child: Text("+")),SizedBox(width: 30,),

                  ElevatedButton(onPressed: () {context.read<Countcontroller>().decrement();
                  }, child: Text("-")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
