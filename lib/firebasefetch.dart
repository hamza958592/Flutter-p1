// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/widgets.dart';

// class fetchdata extends StatelessWidget {
//   const fetchdata({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(stream: FirebaseFirestore.instance.collection('User').snapshots(),
//      builder: (context, snapshot){
//       if(!snapshot.hasData){
//         return const Text("loading");
//       }
//       final datas = snapshot.data!.docs;
//       return ListView(
//         children: datas.map((data
//       ){
//         return Text(data['email']);
//       }).toList(),
//       );
//     }
//     );
//   }
// }



import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class fetchdata extends StatelessWidget {
  const fetchdata({super.key});

  @override
   Widget build(BuildContext context) {
   
 return Material(
 child:  StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('Adduser').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text("Error fetching data"));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final datas = snapshot.data!.docs;

        return ListView.builder(
          itemCount: datas.length,
          itemBuilder: (context, index) {
            final newdata = datas[index];
            final email = newdata['email'];
            return ListTile(
              title: Text(email),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      // Handle edit action
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      // Handle delete action
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    )
 )
  ;
  }
}