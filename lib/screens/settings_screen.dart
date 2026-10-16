import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({ super.key });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Localisations"),
        ),
      body: Card(
        child: ListTile(
          title: Text("Saint-Etienne"),
          subtitle: Text("42.34, 3.44"),
          trailing: Icon(Icons.delete),
        )
      )
    );
  }
}