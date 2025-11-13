class SocialProfile {
  String? title;
  String? bio;
  String? imgPath;
  String oldTitle;
  String oldBio;

  SocialProfile({
    this.title,
    this.bio,
    this.imgPath,
    required this.oldBio,
    required this.oldTitle,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'bio': bio,
      'imgPath': imgPath,
    };
  }
}
