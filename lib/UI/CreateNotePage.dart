import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes/UI/HomePage.dart';
import 'package:notes/data/GetHelper.dart';


class CreateNotePage extends StatelessWidget {

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  GetHelper noteHelper = Get.put(GetHelper());

  CreateNotePage({super.key});

  @override
  Widget build(BuildContext context) {
     return Obx(()=>
       Scaffold(
         backgroundColor: noteHelper.iconColor.value?Colors.white:Colors.black,
       
         appBar: AppBar(
           backgroundColor: noteHelper.iconColor.value?Colors.white:Colors.black,
           title: Text('Create Note', style: TextStyle(color: noteHelper.iconColor.value?Colors.black:Colors.white,),),
           centerTitle: true,
           leading: IconButton(onPressed: (){Get.to(()=>HomePage());}, icon: Icon(Icons.arrow_back, color: noteHelper.iconColor.value?Colors.black:Colors.white,)),
           actions: [
             titleController.text.trim().isEmpty|| descriptionController.text.trim().isEmpty? const SizedBox.shrink():IconButton(
                 onPressed: (){
                     if(titleController.text.trim().isEmpty|| descriptionController.text.trim().isEmpty){
                         Get.snackbar('Error', 'Title and description can not be empty',colorText: noteHelper.iconColor.value? Colors.black : Colors.black87, backgroundColor:noteHelper.iconColor.value?  const Color.fromARGB(26, 120, 118, 118):Colors.white70);
                         return;
                      }
                     noteHelper.addNotes(titleController.text.toString(), descriptionController.text.toString());
                     Get.back();
                   },
                 icon: Icon(Icons.save,color: noteHelper.iconColor.value?Colors.black:Colors.white,),
              ),         
             const SizedBox(width: 20)
           ],
          ),
       
         body: SingleChildScrollView(
           child: Padding(
             padding: EdgeInsets.all(MediaQuery.of(context).size.width*0.1),
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width*0.8,
                  child: TextFormField(
                     controller: titleController,
                     style: TextStyle(color: noteHelper.iconColor.value?Colors.black:Colors.white),
                     decoration: const InputDecoration(
                       hintText: 'Title here',
                       hintStyle: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 19),
                       border: InputBorder.none
                     ),
                  ),
                 ),
                SizedBox(height: MediaQuery.of(context).size.height*0.04),
                TextFormField(
                  controller: descriptionController,
                  style: TextStyle(color: noteHelper.iconColor.value?Colors.black:Colors.white),
                  maxLines: 20,      
                  decoration: const InputDecoration(
                     hintText: 'Description here',
                     hintStyle: TextStyle(color: Colors.grey, fontWeight: FontWeight.w400, fontSize: 16),
                     border: InputBorder.none
                  ),
                ),
               ],
             ),
           ),
         ),
       ),
     );
  }
}
