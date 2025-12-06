import 'package:flutter/material.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text("The Z0ne", style: TextStyle(fontSize: 35))), backgroundColor: Theme.of(context).colorScheme.primary),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: const [
          Text("This is 'The Z0ne'. \n \n We aim to help your focus and through strategically placed reminders and alarms to remind you to do things. \n Whoever you are and whatever you do we hope this can help you to have a better time and work more productively. \n Bellow are some settings so you can chose what elements you would like to include: ", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
          Divider(),

        ],
      ),
    );
  }
}
