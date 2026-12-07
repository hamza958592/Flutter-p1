import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';

class fetchdata extends StatelessWidget {
  const fetchdata({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(stream: FirebaseFirestore.instance.collection('User').snapshots(),
     builder: (context, snapshot){
      if(!snapshot.hasData){
        return const Text("loading");
      }
      final datas = snapshot.data!.docs;
      return ListView(
        children: datas.map((data
      ){
        return Text(data['email']);
      }).toList(),
      );
    }
    );
  }
}