import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:noteapp/models/note.dart';
import 'package:noteapp/main.dart';
import 'package:noteapp/pages/add_note.dart';
import 'package:noteapp/pages/detail_page.dart';
import 'package:noteapp/services/db_services.dart';
import 'package:noteapp/widget/note_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNote(note: null)),
          );
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: DatabaseServices().readNote(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text("Ada kesalahan seperti berikut : ${snapshot.error}"),
            );
          }

          if (snapshot.data!.isEmpty) {
            return Center(child: Text("Tidak ada catatan"));
          }

          if (snapshot.hasData) {}
          final notes = snapshot.data;

          return MasonryGridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            itemCount: notes!.length,
            itemBuilder: (context, index) {
              final note = notes[index];

              return GestureDetector(
                onTap: ()async{
                  await Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(note: note)));
                  setState(() {
                    
                  });
                },
                onLongPress: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Hapus Catatan"),
                        content: Text(
                          "Apakah anda yakin untuk menghapus item?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () async {
                              await DatabaseServices().deleteNote(note);
                              setState(() {});
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("data berhasil dihapus"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            child: Text("Ya"),
                            style: ButtonStyle(),
                          ),
                          TextButton(
                            onPressed: ()async {
                              Navigator.pop(context);
                              
                            },
                            child: Text("Tidak"),
                            style: ButtonStyle(),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: NoteCard(note: note),
              );
            },
          );
        },
      ),
    );
  }
}
