import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class DBHelper{
        // Singleton 
  // because we need to create only 1 instance of DataBase and which can be called only from this class.
    DBHelper._();

    static final DBHelper getInstance = DBHelper._();

    Database? myDb;

    final String Table_Note = 'note';
    final String Column_Note_SNO = 'sno';
    final String Column_Note_Title = 'title';
    final String Column_Note_Description = 'description';

  // open db (check if path exists then open the db else create the db)

    Future<Database> getDb()async{
        if(myDb!=null){
           return myDb!;
        }else{
           myDb = await openDb();
           return myDb!;
        }
     }

    Future<Database> openDb() async{
        Directory appDir = await getApplicationDocumentsDirectory();
        String dbPath = join(appDir.path,'noteDB.db');

      return await openDatabase(dbPath, onCreate: (Database db,version){
           //  create all tables here
          db.execute('create table $Table_Note ($Column_Note_SNO integer primary key autoIncrement, $Column_Note_Title text, $Column_Note_Description text)');
       }, version: 1 );

     }


  // --- all queries on db --- \\

   // insert column(columns) in db
    Future<bool> addNote(String? title , String? description) async{
       var db = await getDb();

     int rowsEffected = await db.insert(Table_Note,{
          Column_Note_Title: title,
          Column_Note_Description: description,
        });

      return rowsEffected>0;  
    } 
  
   // get all the data from table
   Future<List<Map<String,dynamic>>> getAllNotes()async{
      var db = await getDb();
        // select * from table;
      List<Map<String,dynamic>> dataList = await db.query(Table_Note);

      return dataList;
   }

   // update column (columns) in db
   Future<bool> updateNote(String title, String description, int sno) async{
      var db = await getDb();
     
     int rowsEffected = await db.update(Table_Note, {
           Column_Note_Title: title,
           Column_Note_Description: description,
       }, where: '$Column_Note_SNO = ?', whereArgs: [sno]);

     return rowsEffected>0;  
   }

   // delete column (columns) in db
   Future<bool> deleteNote(int sno) async{
      var db = await getDb();

      int rowsEffected = await db.delete(Table_Note, where: '$Column_Note_SNO = ?', whereArgs: [sno]);

      return rowsEffected>0;
   }


 }
