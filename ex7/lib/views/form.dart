import 'package:ex7/view_model/sos_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FormPopUp extends StatefulWidget {
  const FormPopUp({Key? key}) : super(key: key);
  @override
  _FormPopupState createState() => _FormPopupState();
}

class _FormPopupState extends State<FormPopUp> {
  final textController = TextEditingController();


  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final viewModel = Provider.of<SOSViewModel>(
      context,
      listen: false,
    );

    return AlertDialog(
      title: Column(
        children: const [
          Text('Update SOS Message'),
          Text('Write your new SOS message. You can fill in your actual location using: @loc',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
      content: TextFormField(
        controller: textController,
        decoration: InputDecoration(
          labelText: 'New Message',
          hintText: viewModel.message,
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            if (textController.text.isEmpty) textController.text= viewModel.SOSMessage;
            viewModel.setMessage(textController.text);
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ],
    );
    }
}