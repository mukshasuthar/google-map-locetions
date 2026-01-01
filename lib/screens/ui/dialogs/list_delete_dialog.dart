import 'package:flutter/material.dart';

class DeleteConfirmDialog extends StatelessWidget {
  const DeleteConfirmDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Confirm Delete"),
      content: const Text("Are you sure you want to delete?"),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context, false); 
          },
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
          onPressed: () {
            Navigator.pop(context, true); 
          },
          child: const Text("Delete", style: TextStyle(color: Colors.white),),
        ),
      ],
    );
  }
}
