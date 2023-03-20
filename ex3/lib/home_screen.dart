import 'package:flutter/material.dart';

import 'my_note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int indexNumber = 0;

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
        body: ListView.separated(
          itemCount: defaultNotes.length,
          itemBuilder: (BuildContext context,int index){
            return SizedBox(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(defaultNotes[index].title),
                    Row(
                      children: [
                        Text(defaultNotes[index].text),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          color: Colors.black,
                          onPressed: () {
                            indexNumber = index;
                            onPressed();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }, separatorBuilder: (BuildContext context, int index) {
          return const Divider();
        }, ),
      ),
    );
  }
}

