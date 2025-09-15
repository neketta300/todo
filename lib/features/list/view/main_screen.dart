import 'package:flutter/material.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, item) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: TodoNode(text: "asd"),
          );
        },
      ),
    );
  }
}

class TodoNode extends StatelessWidget {
  String text;
  TodoNode({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    bool isChecked = false;

    return Row(
      children: [
        Text(text, style: TextStyle(color: Colors.black, fontSize: 20)),
        Spacer(),
        Checkbox(value: isChecked, onChanged: (value) => null),
      ],
    );
  }
}
