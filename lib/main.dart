// import 'package:myapp/firebase_service.dart';
// import 'package:myapp/main.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myapp/firebasefetch.dart';
import 'firebase_options.dart';
// import 'package:myapp/Signup.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  
  options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
  print('firebaseconnected:${Firebase.app().name}');
  print('firebase connected:${Firebase.app().options.projectId}');
}
class MainApp extends StatelessWidget {
  const MainApp({super.key}); 
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: fetchdata(),
    );
  }
}