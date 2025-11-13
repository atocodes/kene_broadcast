import 'package:intl/intl.dart';

class AnouncementPostModel {
  String? title;
  String? footer_note;
  String body;
  List<String>? imgs;

  AnouncementPostModel({
    required this.body,
    this.title,
    this.footer_note,
    this.imgs,
  });

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "body": body,
      "footer_note": footer_note,
      "imgs": imgs,
    };
  }

  String toHtml() {
    final date = DateFormat('MMMM d, yyyy').format(DateTime.now());

    return """
${title != null ? '<b>${title}</b>\n\n' : ''}
${body}\n
${footer_note != null ? '\n———\n<i>${footer_note}</i>' : ''}
\n📅 <i>$date</i>
""";
  }
}
