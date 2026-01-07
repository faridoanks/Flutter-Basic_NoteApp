import 'package:flutter/material.dart';
import 'package:noteapp/pages/add_note.dart';
import 'package:noteapp/services/db_services.dart';
import 'package:noteapp/models/note.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailPage extends StatefulWidget {
  final Note note;
  const DetailPage({super.key, required this.note});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: ()async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddNote(note: widget.note)),
              );
              Navigator.pop(context);
              setState(() {});

            },
            icon: Icon(Icons.edit),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.note.title,
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: GoogleFonts.lato().fontFamily,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),
              Divider(color: Colors.grey.shade300, thickness: 1, height: 20),
              SizedBox(height: 15),
              Text(
                widget.note.content,
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 18,
                  fontFamily: GoogleFonts.lato().fontFamily,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
