const data = {
  "business_title": "Example Business",
  "full_name": "John Doe",
  "user_name": "johndoe123",
  "phone_number": "+251911223344",
  "total": 1500.00,
};

class DynamicPostBodyModel {
  final String busuness_title;
  final String full_name;
  final String user_name;
  final String phone_number;
  final double total;
  final List<String> img_path;

  DynamicPostBodyModel({
    required this.busuness_title,
    required this.full_name,
    required this.user_name,
    required this.phone_number,
    required this.total,
    required this.img_path,
  });

  Map<String, dynamic> toMap() {
    return {
      "business_title": busuness_title,
      "full_name": full_name,
      "user_name": user_name,
      "phone_number": phone_number,
      "total": total,
    };
  }

  String toHtml() {
    return """
${busuness_title != null ? '<b>${busuness_title}</b>\n' : ''}
<b>Full Name:</b> ${full_name}
<b>Username:</b> @${user_name}
<b>Phone Number:</b> ${phone_number}
<b>Total:</b> ${total.toStringAsFixed(2)} Br
""";
  }
}
