import 'package:flutter/material.dart';

class ErrorCard extends StatelessWidget {
  final Icon leading;
  final Text title;
  final Text subtitle;
  final IconButton trailing;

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