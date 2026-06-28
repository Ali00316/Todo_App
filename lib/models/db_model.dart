import 'package:path/path.dart';
import 'package:simple_todo_app/models/todo_model.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseConnect{

  late Database _dataBase;

  // we will create getter function
Future<Database> get database async {
  // location of data base on our device
  final dbPath = await getDatabasesPath();
  // name of database on our device
  const dbname = 'todo.db';
  // path of database
  final path = join(dbPath, dbname);
  // opening the connection to database
  _dataBase = await openDatabase(path, version: 1, onCreate: _onCreate);
  return _dataBase;
}
Future<void> _onCreate(Database db, int version) async {
  await db.execute('''
  CREATE TABLE todo(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT,
    creationDate TEXT,
    isChecked INTEGER
  )
  
  ''');

}
// function to add data into our database
Future<void> insertTodo(Todo todo) async {
  final db = await database;
  await db.insert('todo', todo.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace // this will replace duplicate entry
  );
}
// function to delete data from our database
Future<void> deleteTodo(int id) async {
  final db = await database;
  await db.delete('todo', // name of our table
      where: 'id = ?', //
      whereArgs: [id]);
}
// function to fetch all data from our database
Future<List<Todo>> getTodo() async {
  final db = await database;
  final List<Map<String, dynamic>> items = await db.query('todo', orderBy: 'id DESC');
  return List.generate(items.length, (index) {
    return Todo(
      id: items[index]['id'],
      title: items[index]['title'],
      creationDate: DateTime.parse(items[index]['creationDate']),
      isChecked: items[index]['isChecked'] == 1 ? true : false,
    );
  });
}



}
