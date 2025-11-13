class SocialPost<T> {
  final T content;
  final SocialPlatform platform; // enum

  SocialPost({
    required this.content,
    required this.platform,
  });
}

enum SocialPlatform {
  telegram,
  instagram,
  tiktok,
  twitter,
  all,
}
