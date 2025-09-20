import 'package:flutter/material.dart';
import 'package:flutter_application_1/Domain/entities/message_entitie.dart';
import 'package:flutter_application_1/presentacion/providers/chat_provider.dart';
import 'package:flutter_application_1/presentacion/widget/message_ella.dart';
import 'package:flutter_application_1/presentacion/widget/my_message.dart';
import 'package:flutter_application_1/presentacion/widget/shared/message_field_box.dart';
import 'package:provider/provider.dart';

class Chat extends StatelessWidget {
  const Chat({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.all(5.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://media.istockphoto.com/id/1413735503/es/foto/redes-sociales-social-medios-marketing-tailandia-redes-sociales-compromiso-post-estructura.jpg?s=1024x1024&w=is&k=20&c=KenA_63Odltn9Gs5vf1kI_FDiomv3VSUuZqcw6JL4yI=',
            ),
          ),
        ),
        title: Text("Chat del amor"),
        centerTitle: true,
      ),
      body: View(),
    );
  }
}

class View extends StatelessWidget {
  const View({super.key});

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            //widget chat - mensajes
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  return (message.fromwho == Fromwh.hers)
                      ? MessageElla(messageElla: message)
                      : Mymessage(messageMio: message);
                },
              ),
            ),
            // Wiget caja de texto
            MessageBox(onValue: (value) => chatProvider.sendMenssge(value)),
          ],
        ),
      ),
    );
  }
}
