import 'package:flutter/material.dart';
import 'package:todo_app/components/add_todo_sheet.dart';
import 'package:todo_app/data/local/db_helper.dart';
import 'package:todo_app/utils/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> allTodos = [];
  DbHelper? dbRef;

  @override
  void initState() {
    super.initState();
    dbRef = DbHelper.instance;

    getTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Todos')),
      //all todos appears here
      body: allTodos.isNotEmpty
          ? Padding(
              padding: EdgeInsets.all(11.0),
              child: ListView.builder(
                itemCount: allTodos.length,
                itemBuilder: (_, index) {
                  return Card(
                    child: ListTile(
                      title: Text(
                        allTodos[index][DbHelper.TODO_TITLE],
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      subtitle: Text(
                        allTodos[index][DbHelper.TODO_DESCRIPTION],
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.secondary,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.all(11.0),
                            ),
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                builder: (_) => AddTodoSheet(
                                  isUpdate: true,
                                  sno: allTodos[index][DbHelper.TODO_S_NO],
                                  dbRef: dbRef!,
                                  refreshList: getTodos,
                                  initialTitle:
                                      allTodos[index][DbHelper.TODO_TITLE],
                                  initialDesc:
                                      allTodos[index][DbHelper
                                          .TODO_DESCRIPTION],
                                ),
                              );
                            },
                          ),
                          SizedBox(width: 11),
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.all(11.0),
                            ),
                            icon: Icon(Icons.delete),
                            onPressed: () async {
                              bool check = await dbRef!.deleteTodo(
                                mSNo: allTodos[index][DbHelper.TODO_S_NO],
                              );
                              if (check) {
                                getTodos();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          : Center(
              child: Text(
                'No Todos added yet!',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => AddTodoSheet(dbRef: dbRef!, refreshList: getTodos),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  void getTodos() async {
    allTodos = await dbRef!.getAllTodos();
    setState(() {});
  }
}
