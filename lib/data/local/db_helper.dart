import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  //singleton
  DbHelper._();

  static final DbHelper _instance = DbHelper._();
  static DbHelper get instance => _instance;

  // table todo
  static final String TABLE_TODO = "todo";
  static final String TODO_S_NO = "s_no";
  static final String TODO_TITLE = "title";
  static final String TODO_DESCRIPTION = "description";

  Database? myDb;

  // db open (path -> if exits then open else create db)
  Future<Database> getDb() async {
    myDb ??= await openDb();
    return myDb!;
  }

  Future<Database> openDb() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, 'todoDb.db');

    return await openDatabase(
      dbPath,
      onCreate: (db, version) {
        //create all your tables here

        db.execute(
          "create table $TABLE_TODO ($TODO_S_NO integer primary key autoincrement, $TODO_TITLE text, $TODO_DESCRIPTION text )",
        );
        //// can create multiple tables here with unique name
      },
      version: 1,
    );
  }

  // all queries

  //insertion
  Future<bool> addTodo({required String mTitle, required String mDesc}) async {
    var db = await getDb();
    int rowsEffected = await db.insert(TABLE_TODO, {
      TODO_TITLE: mTitle,
      TODO_DESCRIPTION: mDesc,
    });

    return rowsEffected > 0;
  }

  // reading all data
  Future<List<Map<String, dynamic>>> getAllTodos() async {
    var db = await getDb();
    // Select * from todo
    List<Map<String, dynamic>> mData = await db.query(TABLE_TODO);

    return mData;
  }

  //update
  Future<bool> updateTodo({
    required int mSNo,
    required String mTitle,
    required String mDesc,
  }) async {
    var db = await getDb();
    int rowsEffected = await db.update(TABLE_TODO, {
      TODO_TITLE: mTitle,
      TODO_DESCRIPTION: mDesc,
    }, where: "$TODO_S_NO = $mSNo");

    return rowsEffected > 0;
  }

  //delete
  Future<bool> deleteTodo({required int mSNo}) async {
    var db = await getDb();
    int rowsEffected = await db.delete(
      TABLE_TODO,
      where: "$TODO_S_NO = ?",
      whereArgs: ['$mSNo'],
    );

    return rowsEffected > 0;
  }
}
