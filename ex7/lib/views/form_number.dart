import 'package:ex7/view_model/sos_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FormPopUpNumber extends StatefulWidget {
  const FormPopUpNumber({Key? key}) : super(key: key);
  @override
  _FormPopupNumberState createState() => _FormPopupNumberState();
}

class _FormPopupNumberState extends State<FormPopUpNumber> {

  @override
  Widget build(BuildContext context) {

    final _controller = TextEditingController();

    final viewModel = Provider.of<SOSViewModel>(
      context,
      listen: false,
    );

    @override
    void dispose() {
      _controller.dispose();
      super.dispose();
    }

    return AlertDialog(
      title: const Text('Manage SOS recipients'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < viewModel.number.length; i++)
              ListTile(
                title: Text(viewModel.number.elementAt(i)),
                trailing: IconButton(
                  icon: const Icon(Icons.restore_from_trash),
                  onPressed: () {
                    setState(() {
                      viewModel.removeInList(i);
                      Navigator.of(context).pop();
                    });
                  },
                ),
              ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'New recipient phone number',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    final newContact = _controller.text.trim();
                    if (newContact.isNotEmpty) {
                      setState(() {
                        viewModel.addInList(newContact);
                        Navigator.of(context).pop();
                      });
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          child: const Text('Cancel'),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}