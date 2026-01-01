import 'package:flutter/material.dart';
import 'package:map/screens/widget/inputs/input_field.dart';
import 'package:map/models/location_model.dart';

class AddLocationDialog extends StatelessWidget {
  AddLocationDialog({super.key});

  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final latCtrl = TextEditingController();
  final lngCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add Location"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InputField(
              controller: nameCtrl, 
            label: "Name"
            ),
            InputField(
              controller: descCtrl, 
            label: "Description"
            ),
            InputField(
              controller: latCtrl,
              label: "Latitude",
              type: TextInputType.number,
            ),
            InputField(
              controller: lngCtrl,
              label: "Longitude",
              type: TextInputType.number,
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(
              context,
              LocationModel(
                name: nameCtrl.text,
                description: descCtrl.text,
                lat: double.parse(latCtrl.text),
                lng: double.parse(lngCtrl.text),
              ),
            );
          },
          child: const Text("Submit"),
        ),
      ],
    );
  }
}
