import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:noteapp/models/note.dart';
import 'package:noteapp/pages/detail_page.dart';
import 'package:noteapp/services/db_services.dart';
import 'package:intl/intl.dart';

class AddNote extends StatefulWidget {
  final Note? note;
  const AddNote({super.key, required this.note});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (widget.note != null) {
      titleController.text = widget.note!.title;
      contentController.text = widget.note!.content;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();

    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () async {
              final services = DatabaseServices();
              if (titleController.text == "" || contentController.text == "") {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Please write your note..",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                );
                return;
              }
              final note = Note(
                id: widget.note?.id,
                title: titleController.text,
                content: contentController.text,
                dateTime: DateFormat(
                  'EEEE, d MMMM, yyyy',
                ).format(DateTime.now()).toString(),
              );

              widget.note != null
                  ? await services.updateNote(note)
                  : await services.insertNote(note);

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: contentController.text != ""
                      ? Text("Catatan berhasil ditambahkan")
                      : Text("Tidak berhasil menambahkan catatan"),
                ),
              );
            },
            icon: Icon(Icons.check),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              style: TextStyle(fontSize: 24),
              decoration: InputDecoration(
                hintText: "Write the title of your note...",
                border: InputBorder.none,
              ),
            ),
            TextField(
              controller: contentController,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: "write your note...",
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
