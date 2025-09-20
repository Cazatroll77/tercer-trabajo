import 'package:flutter/material.dart';
import 'package:flutter_application_1/Domain/entities/message_entitie.dart';
import 'package:flutter_application_1/config/helpers/get_yes_no_answer.dart';

class ChatProvider extends ChangeNotifier {
  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();

  List<Message> messageList = [
    Message(text: 'Bienvenido al chat', fromwho: Fromwh.mys),
    Message(text: 'Te encuentras bien?', fromwho: Fromwh.mys),
  ];

  Future<void> sendMenssge(String text) async {
    if (text.isEmpty) return;

    final newMenssage = Message(text: text, fromwho: Fromwh.mys);

    messageList.add(newMenssage);

    if (text.endsWith('?')) {
      await herReply();
    }

    notifyListeners();
    movelScrollToBotton();

    await herReply();
  }

  Future<void> herReply() async {
    final herMessage = await getYesNoAnswer.getAnswer();
    messageList.add(herMessage);
    notifyListeners();
    movelScrollToBotton();
  }

  Future<void> movelScrollToBotton() async {
    await Future.delayed(const Duration(microseconds: 100));
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(microseconds: 250),
      curve: Curves.easeInExpo,
    );
  }
}
