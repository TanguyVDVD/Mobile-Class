import 'dart:io';

import 'package:ex7/views/form.dart';
import 'package:ex7/views/form_number.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sms/flutter_sms.dart';
import 'package:provider/provider.dart';

import '../view_model/sos_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    String platform;

    if (kIsWeb) {
      platform = "Web";
    } else if (Platform.isAndroid) {
      platform = "Android";
    } else if (Platform.isIOS) {
      platform = "iOS";
    } else if (Platform.isWindows) {
      platform = "Windows";
    } else if (Platform.isMacOS) {
      platform = "macOS";
    } else if (Platform.isLinux) {
      platform = "Linux";
    } else {
      platform = "Unknown";
    }

    final viewModel = Provider.of<SOSViewModel>(
      context,
      listen: false,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("SOS App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              SizedBox(
                width: 150,
                height: 150,

                child:
                ElevatedButton(
                  onPressed: () async {
                    if (["Web", "Android", "iOS"].contains(platform)) {
                      await sendSMS(
                      message: viewModel.SOSMessage,
                      recipients: viewModel.number,
                      );
                    } else {
                      showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return const AlertDialog(
                            title : Text("Your platform doesn't allow you to send SMS…")
                        );
                      },
                      );
                    }
                  },
                  child: const Text("SOS"),
                  style: ElevatedButton.styleFrom(
                    primary: Colors.red,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(24),
                  ),
                ),
              ),
              const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const FormPopUp(),
                    );
                  },
                  child: const Text("Change SOS message"),
                ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const FormPopUpNumber(),
                  );
                },
                child: const Text("Manage SOS recipients"),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
