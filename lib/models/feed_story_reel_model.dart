class FeedStoryReelModel {
  final String videoUrl;
  final String caption;
  final Restaurant? restaurant;
  final dynamic event;

  const FeedStoryReelModel({
    required this.videoUrl,
    required this.caption,
    this.restaurant,
    this.event,
  });

  factory FeedStoryReelModel.fromJson(Map<String, dynamic> json) {
    final r = json['restaurant'];
    return FeedStoryReelModel(
      videoUrl: json['videoUrl'] ?? '',
      caption: json['caption'] ?? '',
      restaurant: (r is Map<String, dynamic>) ? Restaurant.fromJson(r) : null,
      event: json['event'],
    );
  }

  static List<FeedStoryReelModel> listFromJson(dynamic raw) {
    final list = (raw is List) ? raw : <dynamic>[];
    return list
        .whereType<Map<String, dynamic>>()
        .map(FeedStoryReelModel.fromJson)
        .toList();
  }

  bool get hasRestaurant => restaurant != null;
}

class Restaurant {
  final int id;
  final String name;
  final Address address; // keep required when restaurant exists
  final String phoneNumber;
  final String email;
  final String website;
  final List<String> menuUrl;

  final int? suitableVegetarian;
  final int? suitableVegan;
  final String priceRange;
  final bool accessibility;
  final bool parkingInfo;
  final bool outdoorSeating;
  final bool dogsAllowed;
  final bool kidFriendly;
  final int? happyHour;
  final int? noiseLevel;
  final int? suitableBusiness;
  final int? suitableDate;
  final int? michelinStars;
  final String bookingLink;
  final int? instagramFactor;

  final List<String> cuisines;
  final List<String> ambiences;
  final List<String> paymentOptions;
  final List<String> specialFeatures;
  final List<String> images;
  final List<dynamic> menuItems;
  final List<OpeningHour> openingHours;
  final List<SocialMediaLink> socialMediaLinks;
  final String? description;

  const Restaurant({
    required this.id,
    required this.name,
    required this.address,
    required this.phoneNumber,
    required this.email,
    required this.website,
    required this.menuUrl,
    this.suitableVegetarian,
    this.suitableVegan,
    required this.priceRange,
    required this.accessibility,
    required this.parkingInfo,
    required this.outdoorSeating,
    required this.dogsAllowed,
    required this.kidFriendly,
    this.happyHour,
    this.noiseLevel,
    this.suitableBusiness,
    this.suitableDate,
    this.michelinStars,
    required this.bookingLink,
    this.instagramFactor,
    required this.cuisines,
    required this.ambiences,
    required this.paymentOptions,
    required this.specialFeatures,
    required this.images,
    required this.menuItems,
    required this.openingHours,
    required this.socialMediaLinks,
    this.description,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    List<String> _strList(dynamic v) =>
        (v is List) ? v.map((e) => e?.toString() ?? '').where((s) => s.isNotEmpty).toList() : <String>[];

    final addr = json['address'];
    if (addr is! Map<String, dynamic>) {
      // If restaurant exists but address is malformed/missing, decide a policy:
      // 1) throw, or 2) use a harmless fallback.
      // Here we choose to throw to surface bad data early.
      throw const FormatException('restaurant.address is missing or not an object');
    }

    return Restaurant(
      id: (json['id'] ?? 0),
      name: (json['name'] ?? ''),
      address: Address.fromJson(addr),
      phoneNumber: (json['phoneNumber'] ?? ''),
      email: (json['email'] ?? ''),
      website: (json['website'] ?? ''),
      menuUrl: _strList(json['menuUrl']),
      suitableVegetarian: json['suitableVegetarian'],
      suitableVegan: json['suitableVegan'],
      priceRange: (json['priceRange'] ?? ''),
      accessibility: (json['accessibility'] ?? false),
      parkingInfo: (json['parkingInfo'] ?? false),
      outdoorSeating: (json['outdoorSeating'] ?? false),
      dogsAllowed: (json['dogsAllowed'] ?? false),
      kidFriendly: (json['kidFriendly'] ?? false),
      happyHour: json['happyHour'],
      noiseLevel: json['noiseLevel'],
      suitableBusiness: json['suitableBusiness'],
      suitableDate: json['suitableDate'],
      michelinStars: json['michelinStars'],
      bookingLink: (json['bookingLink'] ?? ''),
      instagramFactor: json['instagramFactor'],
      cuisines: _strList(json['cuisines']),
      ambiences: _strList(json['ambiences']),
      paymentOptions: _strList(json['paymentOptions']),
      specialFeatures: _strList(json['specialFeatures']),
      images: _strList(json['images']),
      menuItems: (json['menuItems'] is List) ? (json['menuItems'] as List).toList() : const [],
      openingHours: ((json['openingHours'] is List) ? json['openingHours'] as List : const [])
          .whereType<Map<String, dynamic>>()
          .map(OpeningHour.fromJson)
          .toList(),
      socialMediaLinks: ((json['socialMediaLinks'] is List) ? json['socialMediaLinks'] as List : const [])
          .whereType<Map<String, dynamic>>()
          .map(SocialMediaLink.fromJson)
          .toList(),
      description: json['description'],
    );
  }
}

class Address {
  final String street;
  final String houseNumber;
  final String? addressLine2;
  final String postalCode;
  final String city;
  final String district;
  final double latitude;
  final double longitude;

  const Address({
    required this.street,
    required this.houseNumber,
    this.addressLine2,
    required this.postalCode,
    required this.city,
    required this.district,
    required this.latitude,
    required this.longitude,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    double _d(dynamic v) =>
        (v is num) ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0.0;

    return Address(
      street: (json['street'] ?? ''),
      houseNumber: (json['houseNumber'] ?? ''),
      addressLine2: json['addressLine2'],
      postalCode: (json['postalCode'] ?? ''),
      city: (json['city'] ?? ''),
      district: (json['district'] ?? ''),
      latitude: _d(json['latitude']),
      longitude: _d(json['longitude']),
    );
  }
}

class OpeningHour {
  final String dayOfWeek;
  final String? openTime;
  final String? closeTime;
  final String? openTime2;
  final String? closeTime2;

  const OpeningHour({
    required this.dayOfWeek,
    this.openTime,
    this.closeTime,
    this.openTime2,
    this.closeTime2,
  });

  factory OpeningHour.fromJson(Map<String, dynamic> json) => OpeningHour(
    dayOfWeek: (json['dayOfWeek'] ?? ''),
    openTime: json['openTime'],
    closeTime: json['closeTime'],
    openTime2: json['openTime2'],
    closeTime2: json['closeTime2'],
  );
}

class SocialMediaLink {
  final String platform;
  final String url;

  const SocialMediaLink({required this.platform, required this.url});

  factory SocialMediaLink.fromJson(Map<String, dynamic> json) => SocialMediaLink(
    platform: (json['platform'] ?? ''),
    url: (json['url'] ?? ''),
  );
}
