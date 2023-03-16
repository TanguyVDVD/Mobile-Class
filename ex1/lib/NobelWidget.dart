import 'package:flutter/material.dart';

class NobelWidget extends StatelessWidget {
  final String? firstname;
  final String? surname;
  final String motivation;

  const NobelWidget({Key? key, this.firstname = "", this.surname = "", required this.motivation})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      margin: const EdgeInsets.only(top: 50),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    motivation,
                  ),),
                Text("${firstname} ${surname}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
