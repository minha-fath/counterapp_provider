import 'package:counterapp_provider/countmodel.dart';
import 'package:flutter/material.dart';

class Countcontroller extends ChangeNotifier{
  final Countmodel _count=Countmodel(count: 0);
  Countmodel get count=>_count;
  void increment(){
    _count.count++;
    notifyListeners();
  }
  void decrement(){
    _count.count--;
    notifyListeners();
  }
}