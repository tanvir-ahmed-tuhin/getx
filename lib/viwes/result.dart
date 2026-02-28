import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FirebaseNotesController extends GetxController {
  final firestore = FirebaseFirestore.instance;

  addnotes (){
    firestore.collection('Notes').add({
      'name': 'Tanvir'
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Result')),
    );
  }
}
