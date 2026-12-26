import 'package:flutter/material.dart';
import 'package:supabase_project/note.dart';
import 'package:supabase_project/note_database.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  //notes db
  final notesDatabase = NoteDatabase();
  //text controller
  final noteController = TextEditingController();
  // add new  note
  void addNewNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Note'),
        content: TextField(controller: noteController),
        actions: [
          //cancel
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Cancel'),
          ),
          //save
          TextButton(
            onPressed: () {
              final newNote = Note(content: noteController.text);
              //save db
              notesDatabase.createNote(newNote);
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // update notes
  void updateNote(Note note) {
    noteController.text = note.content;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Note'),
        content: TextField(controller: noteController),
        actions: [
          //cancel
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Cancel'),
          ),
          //save
          TextButton(
            onPressed: ()  {
              //save db
               notesDatabase.updateNote(note, noteController.text);
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // delete note
  void deleteNote(Note note) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Note'),
        actions: [
          //cancel
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Cancel'),
          ),
          //save
          TextButton(
            onPressed: () {
              //save db
              notesDatabase.deleteNote(note);
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notes')),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewNote,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: notesDatabase.Stream,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          //loaded
          final notes = snapshot.data!;
          //List  of notes UI
          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];

              return ListTile(
                title: Text(note.content),
                trailing: SizedBox(
                  width: 100,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => updateNote(note),
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () => deleteNote(note),
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
