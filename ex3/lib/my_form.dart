import 'package:ex3/my_note.dart';
import 'package:flutter/material.dart';

class MyForm extends StatefulWidget {
  final void Function(MyNote) onADDNote;

  const MyForm({required this.onADDNote, Key? key}) : super(key: key);

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final controller = TextEditingController();
  final controller2 = TextEditingController();
  final key = GlobalKey<FormState>();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
             SizedBox(
               width: 200,
               height: 120,
              child:
                Column(
                  children: [
                    TextFormField(
                      controller: controller,
                      decoration: const InputDecoration(labelText: "Note titles",
                        border: OutlineInputBorder(),),
                      validator: (value) =>
                      (value == null || value.isEmpty) ? "Title cant be empty" : null,
                    ),
                    TextFormField(
                      controller: controller2,
                      decoration: const InputDecoration(labelText: "Note context",
                          border: OutlineInputBorder(),),
                      validator: (value) =>
                      (value == null || value.isEmpty) ? "Context cant be empty" : null,
                    ),
                  ],
                ),
            ),

          const SizedBox(width: 32.0),
          ElevatedButton(
            child: const Text("Create Note"),
            onPressed: () {
              if (key.currentState!.validate()) {
                widget.onADDNote(MyNote(title: controller.text, text: controller2.text ), );
                //widget.onADDNote(defaultNotes.add(MyNote(title: controller.text, text: controller2.text)));
              }
            },
          )
        ],
      ),
    );
  }
}
