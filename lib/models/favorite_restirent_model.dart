class FavoriteResturentModel {
  int? id;
  String? name;
  Address? address;
  String? phoneNumber;
  String? email;
  String? website;
  dynamic menuUrl;
  int? suitableVegetarian;
  int? suitableVegan;
  String? priceRange;
  bool? accessibility;
  bool? parkingInfo;
  bool? outdoorSeating;
  bool? dogsAllowed;
  bool? kidFriendly;
  dynamic happyHour;
  int? noiseLevel;
  int? suitableBusiness;
  int? suitableDate;
  int? michelinStars;
  String? bookingLink;
  int? instagramFactor;
  List<String>? cuisines;
  List<String>? images;
  List<String>? ambiences;
  List<String>? paymentOptions;
  List<dynamic>? specialFeatures;
  List<dynamic>? menuItems;
  List<OpeningHours>? openingHours;
  List<SocialMediaLinks>? socialMediaLinks;
  dynamic description;

  FavoriteResturentModel({
    this.id,
    this.name,
    this.address,
    this.phoneNumber,
    this.email,
    this.website,
    this.menuUrl,
    this.suitableVegetarian,
    this.suitableVegan,
    this.priceRange,
    this.accessibility,
    this.parkingInfo,
    this.outdoorSeating,
    this.dogsAllowed,
    this.kidFriendly,
    this.happyHour,
    this.noiseLevel,
    this.suitableBusiness,
    this.suitableDate,
    this.michelinStars,
    this.bookingLink,
    this.instagramFactor,
    this.cuisines,
    this.images,
    this.ambiences,
    this.paymentOptions,
    this.specialFeatures,
    this.menuItems,
    this.openingHours,
    this.socialMediaLinks,
    this.description,
  });
  FavoriteResturentModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address =
        json['address'] != null ? Address.fromJson(json['address']) : null;
    phoneNumber = json['phoneNumber'];
    email = json['email'];
    website = json['website'];
    menuUrl = json['menuUrl'];
    suitableVegetarian = json['suitableVegetarian'];
    suitableVegan = json['suitableVegan'];
    priceRange = json['priceRange'];
    accessibility = json['accessibility'];
    parkingInfo = json['parkingInfo'];
    outdoorSeating = json['outdoorSeating'];
    dogsAllowed = json['dogsAllowed'];
    kidFriendly = json['kidFriendly'];
    happyHour = json['happyHour'];
    noiseLevel = json['noiseLevel'];
    suitableBusiness = json['suitableBusiness'];
    suitableDate = json['suitableDate'];
    michelinStars = json['michelinStars'];
    bookingLink = json['bookingLink'];
    instagramFactor = json['instagramFactor'];
    cuisines = json['cuisines']?.cast<String>();
    images = json['images']?.cast<String>();
    ambiences = json['ambiences']?.cast<String>();
    paymentOptions = json['paymentOptions']?.cast<String>();
    specialFeatures = json['specialFeatures'];
    menuItems = json['menuItems'];
    if (json['openingHours'] != null) {
      openingHours = <OpeningHours>[];
      json['openingHours'].forEach((v) {
        openingHours!.add(OpeningHours.fromJson(v));
      });
    }
    if (json['socialMediaLinks'] != null) {
      socialMediaLinks = <SocialMediaLinks>[];
      json['socialMediaLinks'].forEach((v) {
        socialMediaLinks!.add(SocialMediaLinks.fromJson(v));
      });
    }
    description = json['description'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (address != null) {
      data['address'] = address!.toJson();
    }
    data['phoneNumber'] = phoneNumber;
    data['email'] = email;
    data['website'] = website;
    data['menuUrl'] = menuUrl;
    data['suitableVegetarian'] = suitableVegetarian;
    data['suitableVegan'] = suitableVegan;
    data['priceRange'] = priceRange;
    data['accessibility'] = accessibility;
    data['parkingInfo'] = parkingInfo;
    data['outdoorSeating'] = outdoorSeating;
    data['dogsAllowed'] = dogsAllowed;
    data['kidFriendly'] = kidFriendly;
    data['happyHour'] = happyHour;
    data['noiseLevel'] = noiseLevel;
    data['suitableBusiness'] = suitableBusiness;
    data['suitableDate'] = suitableDate;
    data['michelinStars'] = michelinStars;
    data['bookingLink'] = bookingLink;
    data['instagramFactor'] = instagramFactor;
    data['cuisines'] = cuisines;
    data['images'] = images;
    data['ambiences'] = ambiences;
    data['paymentOptions'] = paymentOptions;
    data['specialFeatures'] = specialFeatures;
    data['menuItems'] = menuItems;
    if (openingHours != null) {
      data['openingHours'] = openingHours!.map((v) => v.toJson()).toList();
    }
    if (socialMediaLinks != null) {
      data['socialMediaLinks'] =
          socialMediaLinks!.map((v) => v.toJson()).toList();
    }
    data['description'] = description;
    return data;
  }
}

class Address {
  String? street;
  String? houseNumber;
  dynamic addressLine2;
  String? postalCode;
  String? city;
  String? district;
  double? latitude;
  double? longitude;
  Address({
    this.street,
    this.houseNumber,
    this.addressLine2,
    this.postalCode,
    this.city,
    this.district,
    this.latitude,
    this.longitude,
  });
  Address.fromJson(Map<String, dynamic> json) {
    street = json['street'];
    houseNumber = json['houseNumber'];
    addressLine2 = json['addressLine2'];
    postalCode = json['postalCode'];
    city = json['city'];
    district = json['district'];
    latitude = json['latitude'];
    longitude = json['longitude'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['street'] = street;
    data['houseNumber'] = houseNumber;
    data['addressLine2'] = addressLine2;
    data['postalCode'] = postalCode;
    data['city'] = city;
    data['district'] = district;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}

class OpeningHours {
  String? dayOfWeek;
  String? openTime;
  String? closeTime;
  dynamic openTime2;
  dynamic closeTime2;
  OpeningHours({
    this.dayOfWeek,
    this.openTime,
    this.closeTime,
    this.openTime2,
    this.closeTime2,
  });
  OpeningHours.fromJson(Map<String, dynamic> json) {
    dayOfWeek = json['dayOfWeek'];
    openTime = json['openTime'];
    closeTime = json['closeTime'];
    openTime2 = json['openTime2'];
    closeTime2 = json['closeTime2'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['dayOfWeek'] = dayOfWeek;
    data['openTime'] = openTime;
    data['closeTime'] = closeTime;
    data['openTime2'] = openTime2;
    data['closeTime2'] = closeTime2;
    return data;
  }
}

class SocialMediaLinks {
  String? platform;
  String? url;
  SocialMediaLinks({this.platform, this.url});
  SocialMediaLinks.fromJson(Map<String, dynamic> json) {
    platform = json['platform'];
    url = json['url'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['platform'] = platform;
    data['url'] = url;
    return data;
  }
}
