import 'package:flutter_application_1/Domain/entities/message_entitie.dart';

class YesNoModel {
  final String answer; // NO - YES
  final bool forced; // TRUE -FALSE
  final String image; //

  YesNoModel({required this.answer, required this.forced, required this.image});

  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) => YesNoModel(
    answer: json["answer"],
    forced: json["forced"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "answer": answer,
    "forced": forced,
    "image": image,
  };

  Message toMessageEntity() => Message(
    text: answer == 'yes' ? 'Si' : 'No',
    fromwho: Fromwh.hers,
    imageUrl: image,
  );
}
