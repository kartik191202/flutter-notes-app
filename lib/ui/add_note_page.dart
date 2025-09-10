import 'package:flutter/material.dart';
import 'package:mefn_note_app/ui/widgets/common/common.dart';
import 'package:mefn_note_app/ui/widgets/custom_button.dart';
import 'package:mefn_note_app/ui/widgets/custom_text_field.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {

  TextEditingController _titleController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Add New Note"),
      ),
      body: Container(
        margin: EdgeInsets.all(15),
        child: Column(
          children: [
            CustomTextField(
              hint: "title",
              controller: _titleController,
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                  color: Colors.black.withOpacity(.1),
                  borderRadius: BorderRadius.circular(10)),
              child: TextField(
                maxLines: 10,
                controller: _descriptionController,
                decoration: InputDecoration(
                  hintText: "Description",
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            CustomButton(
              title: "Add Note",
              onTap: _addNewNote,
            )
          ],
        ),
      ),
    );
  }

  void _addNewNote() {
    showSnackBarMessage("New Node Added Successfully", context);
  }
}
