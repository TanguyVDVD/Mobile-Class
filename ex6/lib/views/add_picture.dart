import 'package:ex6/view_model/picture_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({Key? key}) : super(key: key);

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final titleController = TextEditingController();
  final urlController = TextEditingController();

  final key = GlobalKey<FormState>();

  @override
  void dispose() {
    titleController.dispose();
    urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New picture"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Form(
          key: key,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Picture title"),
                validator: (value) => (value == null || value == "")
                    ? "Title can't be empty"
                    : null,
              ),
              TextFormField(
                controller: urlController,
                decoration: const InputDecoration(labelText: "Picture url"),
                validator: (value) => (value == null || value == "")
                    ? "Url can't be empty"
                    : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                child: const Text("Create picture"),
                onPressed: () {
                  if (key.currentState!.validate()) {
                    final viewModel = Provider.of<PictureViewModel>(
                      context,
                      listen: false,
                    );
                    viewModel.addPicture(titleController.text, urlController.text);
                    Navigator.pop(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
