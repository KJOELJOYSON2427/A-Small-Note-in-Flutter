import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

typedef DialogOptionBuilder<T> =Map<String, T?> Function();
Future<T?> showGenericDialog<T>({
  required BuildContext context,
  required String title,
  required String content,
  required DialogOptionBuilder<T> optionBuilder,
}) {
  final options = optionBuilder(); // Get the button options

  return showDialog<T?>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: options.keys.map((optionTitle) {
          final value = options[optionTitle]; // Get the value for each button

          return TextButton(
            onPressed: () {
              if (value != null) {
                Navigator.of(context).pop(value); // Return the value
              } else {
                Navigator.of(context).pop(); // Just close the dialog
              }
            },
            child: Text(optionTitle),
          );
        }).toList(),
      );
    },
  );
}
