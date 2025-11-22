import 'package:flutter/material.dart';

class AuthCustom extends StatelessWidget {
  final TextEditingController controllerr;
  final String name;
  final IconData Iconn;
  final String? Function(String?) validator;
  const AuthCustom({
    super.key,
    required this.controllerr,
    required this.name,
    required this.Iconn,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controllerr,
validator: validator,
      decoration: InputDecoration(
        label: Text(name),
        prefixIcon: Icon(Iconn),
        border: OutlineInputBorder(),
      ),
    );
  }
}
