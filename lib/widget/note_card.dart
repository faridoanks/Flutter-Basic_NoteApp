import 'package:flutter/material.dart';
import 'package:noteapp/models/note.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:noteapp/pages/detail_page.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(note: note)),
        );
      },
      child: Container(
        margin: EdgeInsets.all(8.0),
        padding: EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
      
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${note.title}",
              style: GoogleFonts.lora(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 4),
            Text(
              "${note.dateTime}",
              style: GoogleFonts.lato(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey
              ),
              ),
            SizedBox(height: 6),
            Text(
              "${note.content}",
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                color: Colors.blueGrey,
                fontSize: 12,
              ),
              ),
          ],
        ),
      ),
    );
  }
}
