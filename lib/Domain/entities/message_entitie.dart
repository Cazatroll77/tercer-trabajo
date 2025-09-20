enum Fromwh { mys, hers }

class Message {
  final String text;
  final String? imageUrl;
  final Fromwh fromwho;

  Message({required this.text, this.imageUrl, required this.fromwho});
}
