import 'package:flutter/material.dart';
import 'package:todo_app/utils/colors.dart';

class AddTodoSheet extends StatefulWidget {
  final dynamic dbRef;
  final VoidCallback refreshList;
  final bool isUpdate;
  final int? sno;
  final String? initialTitle;
  final String? initialDesc;

  const AddTodoSheet({
    super.key,
    required this.dbRef,
    required this.refreshList,
    this.isUpdate = false,
    this.sno,
    this.initialTitle,
    this.initialDesc,
  });

  @override
  State<AddTodoSheet> createState() => _AddTodoSheetState();
}

class _AddTodoSheetState extends State<AddTodoSheet> {
  String errorMsg = "";
  late TextEditingController titleController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.initialTitle ?? '');
    descController = TextEditingController(text: widget.initialDesc ?? '');
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).viewInsets.top,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(11),
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.isUpdate ? 'Update Todo..' : 'Add Todo..',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                SizedBox(height: 21),
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'Enter todo title here..',
                    label: Text('Title *'),
                  ),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                SizedBox(height: 11),
                TextField(
                  maxLines: 4,
                  controller: descController,
                  decoration: InputDecoration(
                    hintText: 'Enter todo description here..',
                    label: Text('Description *'),
                  ),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                SizedBox(height: 21),
                Row(
                  children: [
                    SizedBox(width: 11),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: AppColors.primary,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        onPressed: () async {
                          FocusScope.of(context).unfocus();
                          String title = titleController.text.trim();
                          String desc = descController.text.trim();

                          if (title.isNotEmpty && desc.isNotEmpty) {
                            bool check = widget.isUpdate
                                ? await widget.dbRef.updateTodo(
                                    mSNo: widget.sno,
                                    mTitle: title,
                                    mDesc: desc,
                                  )
                                : await widget.dbRef.addTodo(
                                    mTitle: title,
                                    mDesc: desc,
                                  );
                            if (check) {
                              widget.refreshList();
                              Navigator.pop(context);
                            } else {
                              setState(() {
                                errorMsg = "*Something went wrong!";
                              });
                            }
                          } else {
                            setState(() {
                              errorMsg = "*All fields are required!";
                            });
                          }
                        },
                        child: Text(widget.isUpdate ? 'Update' : 'Add'),
                      ),
                    ),
                    SizedBox(width: 11),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: AppColors.primary,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          titleController.clear();
                          descController.clear();
                        },
                        child: Text('Cancel'),
                      ),
                    ),
                    SizedBox(width: 11),
                  ],
                ),
                SizedBox(height: 21),
                Text(
                  errorMsg,
                  style: TextStyle(color: Colors.red, fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
