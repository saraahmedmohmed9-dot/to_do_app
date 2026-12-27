import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sign_up/app_colors.dart';
import 'package:sign_up/screens/to_do_screen.dart';

class CreateAccount extends StatelessWidget {
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.primaryColor,
      body:Column(
        crossAxisAlignment: .start,
            children: [
              SizedBox(height:90,),
              Padding(
                padding: const EdgeInsets.only(left:20),
                child: Text("Create \naccount",style:TextStyle(
                  fontSize:50,color:AppColors.textsAndElevatedBottonColor,fontWeight:FontWeight.bold
                ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:20),
                child: Container(
                  height:300,
                  width:300,
                  decoration:BoxDecoration(
                    color:Colors.white,borderRadius:BorderRadius.circular(30),
                  ),child:Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                    crossAxisAlignment:.start,
                    children: [
                      Text("Email"),
                      TextField(
                        controller:emailController ,
                        decoration:InputDecoration(
                          hintText:"you@example.com",
                           hintStyle:TextStyle(color:AppColors.textsAndElevatedBottonColor) ,
                          enabledBorder:UnderlineInputBorder(
                            borderSide:BorderSide(color:Colors.black,width:2)
                          ),
                          focusedBorder:UnderlineInputBorder(
                            borderSide:BorderSide(color:Colors.black,width:2)
                          ),contentPadding: EdgeInsets.symmetric(vertical:30)

                        ),
                      ),Text("Password"),
                        TextField(
                          controller:passwordController ,
                          decoration:InputDecoration(
                              hintText:"At least 6 characters",
                              hintStyle:TextStyle(color:AppColors.textsAndElevatedBottonColor) ,
                              enabledBorder:UnderlineInputBorder(
                                  borderSide:BorderSide(color:Colors.black,width:2)
                              ),
                              focusedBorder:UnderlineInputBorder(
                                  borderSide:BorderSide(color:Colors.black,width:2)
                              ),contentPadding: EdgeInsets.symmetric(vertical:30)

                          ),)
                    ],
                                    ),
                  ),
                ),
              ),
              SizedBox(height:100,),
              Padding(
                padding: const EdgeInsets.only(left:20),
                child: ElevatedButton(onPressed: ()async{
                  try{
                  await FirebaseAuth.instance.createUserWithEmailAndPassword(email:emailController.text.trim(), password: passwordController.text.trim());
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(backgroundColor:AppColors.snackBarGreenColor
                    ,content:Text("Account created successfully"))
                  );
                  if(!context.mounted)return;
                  Navigator.push(context,MaterialPageRoute(builder:(context) =>ToDoScreen(),));
                }on FirebaseAuthException catch(e){
                  if(!context.mounted)return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(backgroundColor:AppColors.snackBarRedColor,content:Text(e.message??e.code))
                  );
                  }
                }
                    ,style:ElevatedButton.styleFrom(
                      backgroundColor:AppColors.textsAndElevatedBottonColor,minimumSize:Size(.200,90)
                    ),child:Text("Sign up",style: TextStyle(
                      color:Colors.white,fontSize:30
                    ),)),
              )
            ],
      )
    );
  }
}
