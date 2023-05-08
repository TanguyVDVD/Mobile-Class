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

    final controller = TextEditingController();

    final viewModel = Provider.of<SOSViewModel>(
      context,
      listen: false,
    );

    @override
    void dispose() {
      controller.dispose();
      super.dispose();
    }

    return AlertDialog(
      title: const Text('Manage SOS recipients'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < viewModel.numbers.length; i++)
              ListTile(
                title: Text(viewModel.numbers.elementAt(i)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_forever),
                  onPressed: () {
                    setState(() {
                      viewModel.removeInList(i);
                      Navigator.pop(context);
                    });
                  },
                ),
              ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: 'New recipient phone number',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    var numberNew = controller.text;
                    if (numberNew.isNotEmpty) {
                      setState(() {
                        viewModel.addInList(numberNew);
                        Navigator.pop(context);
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
          onPressed: () => Navigator.pop(context)
        ),
      ],
    );
  }
}