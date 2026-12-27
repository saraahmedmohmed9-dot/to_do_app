import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sign_up/app_colors.dart';
class ToDoScreen extends StatefulWidget{
  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  TextEditingController taskController=TextEditingController();
  final box=Hive.box("Tasks");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor:AppColors.primaryColor,
        actions: [
          IconButton(onPressed: ()async{
            Navigator.of(context).popUntil((route) => route.isFirst,);
            await FirebaseAuth.instance.signOut();
          }, icon:Icon(Icons.logout))
        ],
      ),
      backgroundColor:AppColors.primaryColor,
      body:Column(
        mainAxisAlignment:.start,
        children: [
          SizedBox(height:20,),
          Text(" MY TASKS",style:TextStyle(color:AppColors.textsAndElevatedBottonColor,fontSize:50,letterSpacing:5,
          fontStyle:FontStyle.italic),),
          SizedBox(height:40,),
                    Row(
                      children: [
                        Expanded(
                            child: TextField(
                              controller:taskController ,
                              decoration:InputDecoration(
                                hintText:"Add a new task",
                                enabled:true,
                                enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(40)),
                                focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(40)),
                                fillColor:AppColors.textFieldColor,
                                filled:true
                              ),
                            ),
                          ),

                           Padding(
                             padding: const EdgeInsets.all(8.0),
                             child: ElevatedButton(onPressed: (){
                               final title=taskController.text.trim();
                               if(title.isEmpty)return;
                               box.add(title);
                               taskController.clear();
                               setState(() {
                                                              });
                             },style:ElevatedButton.styleFrom(
                              shape:CircleBorder(),backgroundColor:AppColors.textsAndElevatedBottonColor,
                              minimumSize: Size(50, 50)),
                                child:Icon(
                                    Icons.add,color:Colors.white,size:30,
                                )),
                           ),

                      ],
                    ),
                                Expanded(

                                    child: ListView.builder(
                                      itemCount:box.length
                                    ,itemBuilder:(context, index) {
                                      return Container(margin:EdgeInsets.symmetric(horizontal: 13,vertical:8),
                                        decoration:BoxDecoration(
                                          color:Colors.white,borderRadius:BorderRadius.circular(40)
                                        ),
                                        child: ListTile(title:Text(box.getAt(index).toString()),
                                        trailing:IconButton(onPressed: (){
                                          box.deleteAt(index);
                                          setState(() {
                                          });
                                        }, icon:Icon(
                                          Icons.delete,color:AppColors.deleteIconColor
                                        )),),
                                      );

                                    },),
                                  ),


            ],
          )



      );

  }
}