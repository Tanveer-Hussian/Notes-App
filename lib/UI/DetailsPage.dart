import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:notes/UI/HomePage.dart';
import 'package:notes/data/GetHelper.dart';

class DetailsPage extends StatefulWidget{

    DetailsPage({
      super.key, required this.noteTitle, required this.noteDescription, required this.sno
    }); 
    
   final noteTitle;
   final noteDescription;
   int sno;

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {

   final descriptionController = TextEditingController();
   final titleController = TextEditingController();
   GetHelper noteHelper = Get.put(GetHelper());
   
   @override
  void initState() {
     super.initState();
     descriptionController.text= widget.noteDescription;
     titleController.text = widget.noteTitle;

     titleController.addListener((){
        if(titleController.text!=widget.noteTitle){
            noteHelper.showOkIcon.value = true;
        }else{
            noteHelper.showOkIcon.value = false;
        }
     });
     
     descriptionController.addListener((){
         if(descriptionController.text!= widget.noteDescription){
            noteHelper.showOkIcon.value = true;
         }else{
          noteHelper.showOkIcon.value = false;
         }
      });
   }
  
  void updateNote(){
     noteHelper.updateNotes(titleController.text.toString(), descriptionController.text.toString(), widget.sno);
     Get.snackbar('Updated', 'Note has been updated', colorText: noteHelper.iconColor.value? Colors.black : Colors.black87, backgroundColor:noteHelper.iconColor.value?  const Color.fromARGB(26, 120, 118, 118):Colors.white70 );
     noteHelper.showOkIcon.value = false;
  } 

   @override 
   Widget build(BuildContext context){

      final screenHeight = MediaQuery.of(context).size.height;
      final screenWidth = MediaQuery.of(context).size.width;
      
    return Obx(()=>
       Scaffold(
         backgroundColor: noteHelper.iconColor.value?Colors.white:Colors.black,
         appBar: AppBar(
           backgroundColor: noteHelper.iconColor.value?Colors.white:Colors.black,
           leading: IconButton(onPressed: (){Get.to(()=>HomePage());}, icon: Icon(Icons.arrow_back,color: noteHelper.iconColor.value?Colors.black:Colors.white70,)),
           title: Text('Notes', style: TextStyle(fontSize: 20, color: noteHelper.iconColor.value?Colors.black:Colors.white,)),
           actions: [
              Obx(()
                => noteHelper.showOkIcon.value? IconButton(onPressed: (){updateNote();}, icon: Icon(Icons.done,color: noteHelper.iconColor.value?Colors.black:Colors.white,))
               : const SizedBox.shrink()),
           ],
         ),
         body: Padding(
           padding: EdgeInsets.only(top: screenHeight*0.03, left: screenWidth*0.07, right: screenWidth*0.08),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.start,
             children: [
       
                TextFormField(
                  controller: titleController, 
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: noteHelper.iconColor.value?Colors.black:Colors.white,),
                  decoration: const InputDecoration(
                     border: InputBorder.none
                   ),
                 ),
       
                const Divider(thickness: 2),
                SizedBox(height: screenHeight*0.03),
       
                Expanded(
                  child: TextFormField(
                     controller: descriptionController,
                     style: TextStyle(fontSize: 17, color: noteHelper.iconColor.value?Colors.black:Colors.white70),
                     maxLines: 100,
                     decoration: const InputDecoration(
                       border: InputBorder.none
                     ),
                     
                   ),
                ),
           
             ],
           ),
         ),
       ),
     );
   }
}
