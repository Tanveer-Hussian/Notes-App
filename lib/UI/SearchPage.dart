import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes/UI/DetailsPage.dart';
import 'package:notes/UI/HomePage.dart';
import 'package:notes/data/GetHelper.dart';

class SearchPage extends StatelessWidget{

   final searchController = TextEditingController();

   @override
  Widget build(BuildContext context) {

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    GetHelper noteHelper = Get.put(GetHelper());

     return Obx(()=>
       Scaffold(
         backgroundColor: noteHelper.iconColor.value?Colors.white:Colors.black,
         body: Padding(
           padding: EdgeInsets.only(top: screenHeight*0.05, left: screenWidth*0.04, right: screenWidth*0.04),
           child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(onPressed: (){Get.to(()=>HomePage());}, icon: Icon(Icons.arrow_back, color: noteHelper.iconColor.value?Colors.black87:Colors.white70,)),
                  SizedBox(
                    width: screenWidth*0.75,
                    height: screenHeight*0.05,
                    child: TextFormField(
                      controller: searchController,
                      style: TextStyle(color: noteHelper.iconColor.value?Colors.black:Colors.white),
                      onChanged: (value){
                         noteHelper.searchText.value = value;
                      },
                      decoration: InputDecoration(
                         hintText: 'Search',
                         hintStyle: TextStyle(color: noteHelper.iconColor.value?Colors.black:Colors.white),
                         focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: noteHelper.iconColor.value?Colors.black87:Colors.white),
                          ),
                         border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(10),
                           borderSide: BorderSide(color: noteHelper.iconColor.value?Colors.black87:Colors.white),
                         )
                      ),
                    ),
                  ),
                ],
              ),
             
          //    SizedBox(height: screenHeight*0.1),
       
            Expanded(
              child: Obx((){
                  final filtered = noteHelper.filteredNotes;
                 if(searchController.text.isNotEmpty){
                    if(filtered.isEmpty){
                       return Center(child: Text('Not matching Note found', style: TextStyle(color: noteHelper.iconColor.value?Colors.black:Colors.white),));
                    }else{
                       return ListView.builder(
                         itemCount: filtered.length,
                         itemBuilder: (context,index){
                           return NoteCardWidget(index, noteHelper);
                       });
                    } 
                  } else {
                   return const SizedBox.shrink(); 
                }}),
             ),
       
           ],
          ),),
       ),
     );
  }

  Widget NoteCardWidget(int index, dynamic noteHelper) {
    final note = noteHelper.filteredNotes[index];
     return GestureDetector(
       onTap: (){Get.to(()=>DetailsPage(noteTitle: note['title'], noteDescription: note['description'], sno: note['sno']));},
       child: Card(
             elevation: 0,
             color: noteHelper.iconColor.value? Colors.grey[200]:const Color.fromARGB(255, 7, 35, 48),
             child: ListTile(
                 leading: CircleAvatar(child: Text('${index+1}'), backgroundColor: noteHelper.iconColor.value?const Color.fromARGB(255, 230, 175, 240):const Color.fromARGB(255, 143, 112, 196)),
                 title: Text(noteHelper.filteredNotes[index]['title'], style: TextStyle(fontWeight: FontWeight.w500, color: noteHelper.iconColor.value?Colors.black : Colors.white),),
                 subtitle: Text(noteHelper.filteredNotes[index]['description'], maxLines: 1, style: TextStyle(color: noteHelper.iconColor.value ? Colors.black : Colors.white70)),
          
              ),
        ),
     );
   }

 }

