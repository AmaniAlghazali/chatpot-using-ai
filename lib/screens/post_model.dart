class User {
  final String tag;
  final List<String> patterns;
  final List<String> responses;
  final List<String> context;

  // final String? title, body;

  User({
    required this.tag,
    required this.patterns,
    required this.responses,
    required this.context,
    // this.body,
    // this.title
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      tag: json['tag'] as String,
      patterns: List<String>.from(json['patterns']),
      responses: List<String>.from(json['responses']),
      context: List<String>.from(json['context']),
      // title: json['title'] ?? 'NoTitle',
      // body: json['body'] ?? 'no body',
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'tag': tag,
      'patterns': List<dynamic>.from(patterns),
      'responses': List<dynamic>.from(responses),
      'context': List<dynamic>.from(context),
      // 'title': title,
      // 'body': body,
    };
    return data;
  }
}
