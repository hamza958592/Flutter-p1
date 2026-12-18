import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen ({super.key});
  @override
  State<SignUpScreen> createState() => _SignupScreenstate();
}
class _SignupScreenstate extends State<SignUpScreen> {
  final emailcontroller = TextEditingController();
   final passcontroller = TextEditingController();
  void signup() async{
    final email = emailcontroller.text.trim();
     final pass = passcontroller.text.trim();
    try{
    final credit= await FirebaseAuth.instance.createUserWithEmailAndPassword(
       email: email,password: pass );

       await FirebaseFirestore.instance.collection('Adduser').doc(credit.user!.uid).set({
        'email':email
       })   ;
    }
    catch(error){
     print(error);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body:SafeArea(
        child:Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.blue,
                  ),
                  SizedBox(height: 10),
                const Text(
                    'Create  Account ',
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 10),
               TextField(
                controller: emailcontroller,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'Enter email',
                  border: OutlineInputBorder()
                ),
               ),
               SizedBox(height: 10),
               

         TextField(
                controller: passcontroller,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'Enter password',
                  border: OutlineInputBorder()
                ),
               ),
               SizedBox(height: 10),

               ElevatedButton(onPressed: (){
                   signup();
               }, child: Text("Add user"))
                ],
              ),
            ),
        )) 
       
    );
  }
}