import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Chat App", home: Iskele());
  }
}

class Iskele extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CApp")),
      body: AnaEkran(),
    );
  }
}

class AnaEkran extends StatefulWidget {
  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  TextEditingController t1 = TextEditingController();
  List<MessageBallon> messagesList = [];
  String name = "user1";

  listAdd(in_message) {
    setState(() {
      MessageBallon messageObject = MessageBallon(name, message: in_message);
      messagesList.insert(0, messageObject);
      t1.clear();
    });
  }

  Widget textInput() {
    return Row(
      children: <Widget>[
        Flexible(
          child: TextField(
            controller: t1,
            onSubmitted: (value) => listAdd(value),
          ),
        ),
        IconButton(
          onPressed: () => listAdd(t1.text),
          icon: Icon(Icons.send),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: <Widget>[
          Flexible(
            child: ListView.builder(
              reverse: true,
              itemCount: messagesList.length,
              itemBuilder: (context, index) {
                return messagesList[index];
              },
            ),
          ),
          Divider(thickness: 1),
          textInput(),
        ],
      ),
    );
  }
}

class MessageBallon extends StatelessWidget {
  String name;
  String message;

  MessageBallon(this.name, {required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // ekledik
        children: <Widget>[
          CircleAvatar(
            child: Text(name[0]),
          ),
          SizedBox(width: 8), // avatar ile mesaj arası boşluk
          Column(
            crossAxisAlignment: CrossAxisAlignment.start, // ekledik
            children: <Widget>[
              Text(name),
              Text(message),
            ],
          ),
        ],
      ),
    );
  }
}