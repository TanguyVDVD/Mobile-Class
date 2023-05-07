import 'package:ex7/views/form.dart';
import 'package:ex7/views/form_number.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("SOS App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
                ElevatedButton(
                  onPressed: () async {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return FormPopUp();
                      },
                    );
                  },
                  child: const Text("Change SOS message"),
                ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return FormPopUpNumber();
                    },
                  );
                },
                child: const Text("Manage SOS recipients"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
