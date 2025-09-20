import 'package:flutter/material.dart';
import 'package:flutter_application_1/Domain/entities/message_entitie.dart';

class Mymessage extends StatelessWidget {
  final Message messageMio;

  const Mymessage({ 
    super.key,
    required this.messageMio
    });


  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              messageMio.text,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        SizedBox(height: 5),
      ],
    );
  }
}