import 'package:ex3/my_form.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'my_note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int indexNumber = 0;

  late MyNote note;

  List<MyNote> notes = [...defaultNotes];

  @override
  Widget build(BuildContext context) {
    onPressed() {
      setState(() {
        defaultNotes.removeAt(indexNumber);
      });
    }
    
    return MaterialApp(
      title: "Notes",
      home: Scaffold(
        appBar: AppBar(title: const Text("Notes")),
        body:
          Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: notes.length,
                  itemBuilder: (BuildContext context,int index){
                    return SizedBox(
                      child:
                      Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(notes[index].title),
                              Row(
                                children: [
                                  Text(notes[index].text),
                                  IconButton(
                                    icon: const Icon(Icons.delete),
                                    color: Colors.black,
                                    onPressed: () =>
                                      setState(() {
                                        notes.removeAt(index);
                                      }),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                      ),
                    );
                  }, separatorBuilder: (BuildContext context, int index) {
                  return const Divider();
                }, ),
              ),
              MyForm(onADDNote : (note) => setState((){
                notes.add(note);
              })),
            ],
          ),
        ),
    );
  }
}



