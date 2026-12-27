import 'package:material_ui/material_ui.dart';
import 'package:sign_up/screens/create_account.dart';
import 'package:sign_up/screens/sign_in_screen.dart';


class WelcomeScreen extends StatefulWidget {
  @override
  State<WelcomeScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<WelcomeScreen> {
  @override
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(children: [
        Image.asset("assets/ToDoSplashScreen.jpeg",fit:BoxFit.cover,
            height:MediaQuery.of(context).size.height,),
            Positioned(bottom:160,left:20,right:20,child:
            Column(
              children: [
                ElevatedButton(onPressed:(){
                  Navigator.push(context,MaterialPageRoute(builder: (context) => CreateAccount(),));
                  },
                style:ElevatedButton.styleFrom(minimumSize:Size(double.infinity, 90),
                backgroundColor:Color(0xffcbacd5),shape:BeveledRectangleBorder(borderRadius:BorderRadiusGeometry.circular(10)),
                ) ,child:Row(
                  children: [
                    Text("Get Started",style:TextStyle(
                     color:Colors.black,fontSize:30,fontWeight:FontWeight.bold
                    ),
                    )
                  ],
                )
                ),SizedBox(height:15,),
              Row(
                children: [
                  Text("Already have an account?",style:TextStyle(
                    fontSize:23,color:Colors.black
                  ),),
                  TextButton(onPressed: (){
                   Navigator.push(context,MaterialPageRoute(builder:(context) =>SignInScreen(),));
                  }, child:Text("Sign in",style:TextStyle(
                    fontSize:23,color:Colors.black
                  ),))
                ],
              )],
            ),


            ),
          ],
        )


      );

  }
}





