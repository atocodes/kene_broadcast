class AcceptedGiftTypes {
  final bool limitedGifts;
  final bool premiumSubscription;
  final bool uniqueGifts;
  final bool unlimitedGifts;

  AcceptedGiftTypes({
    required this.limitedGifts,
    required this.premiumSubscription,
    required this.uniqueGifts,
    required this.unlimitedGifts,
  });

  factory AcceptedGiftTypes.fromJson(Map<String, dynamic> json) {
    return AcceptedGiftTypes(
      limitedGifts: json['limited_gifts'],
      premiumSubscription: json['premium_subscription'],
      uniqueGifts: json['unique_gifts'],
      unlimitedGifts: json['unlimited_gifts'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'limited_gifts': limitedGifts,
      'premium_subscription': premiumSubscription,
      'unique_gifts': uniqueGifts,
      'unlimited_gifts': unlimitedGifts,
    };
  }

  factory AcceptedGiftTypes.empty() {
    return AcceptedGiftTypes(
      limitedGifts: false,
      premiumSubscription: false,
      uniqueGifts: false,
      unlimitedGifts: false,
    );
  }
}
