import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  bool allowAlarm = true;
  bool aiOn = true;
  bool notificationsOn = false;
  bool addQuote = true;
  TextEditingController quote = TextEditingController();

  void saveValues() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("allowAlarm", allowAlarm);
    prefs.setBool("aiOn", aiOn);
    prefs.setBool("notificationsOn", notificationsOn);
    prefs.setBool("addQuote", addQuote);
    prefs.setString("quote", quote.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text("The Z0ne", style: TextStyle(fontSize: 35))), backgroundColor: Theme.of(context).colorScheme.primary),
      body: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(8.0),
        children: [
          const Text("This is 'The Z0ne'. \n \n We aim to help your focus and through strategically placed reminders and alarms to remind you to do things this means  \n Whoever you are and whatever you do we hope this can help you to have a better time and work more productively. \n Bellow are some settings so you can chose what elements you would like to include \n \n If you select yes on any of these then it will ask for any permissions needed later.", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
          // Following this is multiple of these boxes

          /*
          const Divider(),
          const Text("TitleText", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const Text("TextHere", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
          Switch(value: myValue, onChanged: (value) {
            setState(() {
              myValue = value;
            });
          })
           */
          const Divider(),
          const Text("Allow alarms ", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const Text("This will allow an alarm to be opened above your screen.", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),

          Switch(value: allowAlarm, onChanged: (value) {
            setState(() {
              allowAlarm = value;
            });
            if (kDebugMode) {
              print("Value: $value, allowAlarm: $allowAlarm");
            }
          }),

          const Divider(),
          const Text("Allow Ai Persuade", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const Text("This means you have to explain to a basic Ai that will help you and persuade you to stick to the parameters you have set. \n \n So the ai might tell you to take a break or alternatively to remind you to do some work.", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
          Switch(value: aiOn, onChanged: (value) {
            setState(() {
              aiOn = value;
            });
          }),

          const Divider(),
          const Text("Allow Reminder Notifications", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const Text("This will allow notifications to remind you to if you have to do something soon.", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
          Switch(value: notificationsOn, onChanged: (value) {
            setState(() {
              notificationsOn = value;
            });
          }),

          const Divider(),
          const Text("Add a Motivational Saying", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const Text("Add a motivational quote or moto", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
          Switch(value: addQuote, onChanged: (value) {
            setState(() {
              addQuote = value;
            });
          }),

          addQuote ? Column(
            children: [
              const Text("Enter quote.", style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
              TextField(controller: quote, decoration: InputDecoration(
                hintText: "Be strong and of good courage. Do not be afraid because of them, for the LORD your God goes with you; he will never leave you nor forsake you. - The bible",
                contentPadding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Theme.of(context).primaryColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade600),
              ),),
            ],
          ) : Container(),
          
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextButton(onPressed: () {}, child: const Text("Next", style: TextStyle(fontSize: 20), textAlign: TextAlign.center)),
          )
        ],
      ),
    );
  }
}

