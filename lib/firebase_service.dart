import 'package:material_ui/material_ui.dart';
// import 'package:flutter/widgets.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';



class storedata extends StatelessWidget {
  const new({super.key});

 Future<void> senddata() async{
 final user= FirebaseFirestore.instance;
 await user.collection('Adduser').add({
  'name':'ali',
  'email':'ali@gmail.com'
 });
 }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed:senddata, child: Text('Submit data'));
  }
}