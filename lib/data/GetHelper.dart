import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes/data/dbHelper.dart';

class GetHelper extends GetxController{
   var allNotes = <Map<String,dynamic>>[].obs;
   final DBHelper dbRef = DBHelper.getInstance;
   RxBool showOkIcon = false.obs;
   RxString searchText = ''.obs;
   RxBool iconColor = true.obs;

   @override  
   void onInit(){
      super.onInit();
      fetchNotes();
    }

   void fetchNotes()async{
      var notes = await dbRef.getAllNotes();
      allNotes.assignAll(notes);
    }

   Future<void> addNotes(String title, String description)async{
       await dbRef.addNote(title, description);
       fetchNotes();
    }
   Future<void> deleteNotes(int sno)async{
        await dbRef.deleteNote(sno);
        fetchNotes();
    }

   Future<void> updateNotes(final title, final description, int sno) async{
       await dbRef.updateNote(title, description, sno);
       fetchNotes();
    } 

   List<Map<String, dynamic>> get filteredNotes{
       if(searchText.isEmpty){ 
          return [];
        }
       else{
         return allNotes.where((note)=>
            note['title'].toString().toLowerCase().contains(
               searchText.value.toLowerCase())
           ).toList();      
       } 
   }  

 }
