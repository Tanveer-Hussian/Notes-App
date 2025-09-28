import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:notes/UI/DetailsPage.dart';
import 'package:notes/UI/SearchPage.dart';
import 'package:notes/data/GetHelper.dart';
import 'CreateNotePage.dart';


class HomePage extends StatelessWidget{

   GetHelper noteHelper = Get.put(GetHelper());
   final searchController = TextEditingController();

   @override
  Widget build(BuildContext context) {
     final screenHeight = MediaQuery.of(context).size.height;
     final screenWidth = MediaQuery.of(context).size.width;
    return Obx(()=>
      Scaffold(
         backgroundColor: noteHelper.iconColor.value? Colors.white : Colors.black,
         appBar: AppBar(
            backgroundColor: noteHelper.iconColor.value? Colors.white : Colors.black,
            title: Text('Notes', style: TextStyle(fontSize: 24,fontWeight: FontWeight.w500,color: noteHelper.iconColor.value?Colors.black:Colors.white),), 
            centerTitle: true, 
            automaticallyImplyLeading: false,
            actions: [
              Obx(()=> 
                 IconButton(onPressed:(){noteHelper.iconColor.value = !noteHelper.iconColor.value;}, 
                           icon: noteHelper.iconColor.value==true? const Icon(Icons.light_mode) : const Icon(Icons.dark_mode) , color: noteHelper.iconColor.value ? Colors.amber : const Color.fromARGB(255, 163, 85, 175) , iconSize: 32),
              ),
              SizedBox(width: screenWidth*0.05)
            ],
          ),
         body: Obx(()
             => noteHelper.allNotes.isNotEmpty
                 ?
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Column(
                   children: [
       
                     GestureDetector(
                       onTap: (){Get.to(()=>SearchPage());},
                       child: Container(
                          width: screenWidth*0.85,
                          height: screenHeight*0.055,
                          decoration: BoxDecoration(
                             border: Border.all(color: noteHelper.iconColor.value?Colors.black : Colors.white60 ),
                             borderRadius: BorderRadius.circular(10),
                           ),
                           child: Padding(
                             padding: EdgeInsets.only(left: screenWidth*0.05, top: screenHeight*0.01, bottom: screenHeight*0.01),
                             child: Text('Search',style: TextStyle(fontSize: 16,color: noteHelper.iconColor.value?Colors.black : Colors.white)),
                           ),
                        )),
                     
                     SizedBox(height: screenHeight*0.02),
                     Expanded(
                       child: ListView.builder(
                         itemCount: noteHelper.allNotes.length,
                         itemBuilder: (context,index){
                         return GestureDetector(
                           onLongPress: (){
                              int sno = noteHelper.allNotes[index]['sno'];
                              Get.dialog(
                                AlertDialog(
                                   content: const Text('Are you sure you want to delete the Note'),    
                                   actions: [
                                      TextButton(onPressed:(){Get.back();}, child: const Text('Cancel')),
                                      TextButton(onPressed: (){noteHelper.deleteNotes(sno); Get.back();}, child: const Text('Delete'))
                                   ],
                               ));                   
                            },         
                           onTap: (){
                             Get.to(()=>DetailsPage(
                                    noteTitle: noteHelper.allNotes[index]['title'], 
                                    noteDescription: noteHelper.allNotes[index]['description'],
                                    sno: noteHelper.allNotes[index]['sno'],
                                ));
                            },
                           child: NoteCardWidget(index),
                         );
                       }),
                     ),
                   ],
                 ),
             ) 
                :
              const Center(child: Text('No Note added yet!'),),
           ),
       
       
        floatingActionButton: FloatingActionButton(
           shape: const CircleBorder(),
           backgroundColor: noteHelper.iconColor.value? Color.fromARGB(255, 223, 164, 234):Color.fromARGB(255, 183, 103, 198),
           onPressed: (){Get.to((CreateNotePage()));},
           child: Icon(Icons.add, color: noteHelper.iconColor.value?Colors.black:Colors.white60),
         ),
       
       
       ),
     );
   }

   Card NoteCardWidget(int index) {
     return Card(
           elevation: 0,
           color: noteHelper.iconColor.value? Colors.grey[200]:const Color.fromARGB(255, 8, 40, 58),
           child: ListTile(
               leading: CircleAvatar(child: Text('${index+1}'), backgroundColor: noteHelper.iconColor.value?const Color.fromARGB(255, 230, 175, 240):const Color.fromARGB(255, 143, 112, 196)),
               title: Text(noteHelper.allNotes[index]['title'], style: TextStyle(fontWeight: FontWeight.w500, color: noteHelper.iconColor.value?Colors.black : Colors.white),),
               subtitle: Text(noteHelper.allNotes[index]['description'],style: TextStyle(color: noteHelper.iconColor.value ? Colors.black : Colors.white70), maxLines: 1),
            ),
      );
   }

   
 }
