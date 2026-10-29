import 'package:flutter/material.dart';

// The ErrorCard widget is a reusable component that displays an error message in a card format.
class ErrorCard extends StatelessWidget {
  final Icon leading;
  final Text title;
  final Text subtitle;
  final Widget trailing;

  const ErrorCard({ super.key, required this.leading, required this.title, required this.subtitle, required this.trailing });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListTile(
          leading: leading,
          title: title,
          subtitle: subtitle,
          trailing: trailing,
        ),
      ),
    );
  }

}