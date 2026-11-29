import 'package:flutter/material.dart';

class CreateNewTourWidget extends StatelessWidget {
  const CreateNewTourWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(child: Text('Create New Tour'))),
    );
  }
}
