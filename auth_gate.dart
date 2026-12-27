import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sign_up/screens/to_do_screen.dart';
import 'package:sign_up/screens/welcome_screen.dart';

class AuthGate extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream:FirebaseAuth.instance.authStateChanges(),
      builder:(context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return const Scaffold(
            body:Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        return snapshot.hasData? ToDoScreen() : WelcomeScreen();
      } ,
    );
  }
}