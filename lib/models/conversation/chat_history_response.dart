class ChatHistoryResponse {
  String? sender;
  String? messageText;
  String? timestamp;
  FullResponse? fullResponse;  // Changed to FullResponse

  ChatHistoryResponse({
    this.sender,
    this.messageText,
    this.timestamp,
    this.fullResponse,
  });

  ChatHistoryResponse.fromJson(Map<String, dynamic> json)
      : sender = json['sender'],
        messageText = json['messageText'],
        timestamp = json['timestamp'],
        fullResponse = json['fullResponse'] != null
            ? FullResponse.fromJson(json['fullResponse']) // Parsing FullResponse
            : null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['sender'] = sender;
    data['messageText'] = messageText;
    data['timestamp'] = timestamp;
    if (fullResponse != null) {
      data['fullResponse'] = fullResponse?.toJson(); // Serializing FullResponse
    }
    return data;
  }
}

class FullResponse {
  String? reply;
  List<Restaurant>? restaurants;
  List<dynamic>? events;
  List<dynamic>? films;
  LatestSearchDTO? latestSearchDTO;

  FullResponse({
    this.reply,
    this.restaurants,
    this.events,
    this.films,
    this.latestSearchDTO,
  });

  FullResponse.fromJson(Map<String, dynamic> json)
      : reply = json['reply'],
        restaurants = json['restaurants'] != null
            ? (json['restaurants'] as List)
            .map((v) => Restaurant.fromJson(v['restaurant']))
            .toList()
            : null,
        events = json['events'] ?? [],
        films = json['films'] ?? [],
        latestSearchDTO = json['latestSearchDTO'] != null
            ? LatestSearchDTO.fromJson(json['latestSearchDTO'])
            : null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['reply'] = reply;
    if (restaurants != null) {
      data['restaurants'] = restaurants?.map((v) => {'restaurant': v.toJson()}).toList();
    }
    data['events'] = events;
    data['films'] = films;
    if (latestSearchDTO != null) {
      data['latestSearchDTO'] = latestSearchDTO?.toJson();
    }
    return data;
  }
}

class Restaurant {
  int? id;
  String? name;
  Address? address;
  String? phoneNumber;
  String? email;
  String? website;
  List<String>? menuUrl;
  int? suitableVegetarian;
  int? suitableVegan;
  String? priceRange;
  bool? accessibility;
  bool? parkingInfo;
  bool? outdoorSeating;
  bool? dogsAllowed;
  bool? kidFriendly;
  int? noiseLevel;
  int? suitableBusiness;
  int? suitableDate;
  int? michelinStars;
  String? bookingLink;
  int? instagramFactor;
  List<String>? cuisines;
  List<String>? ambiences;
  List<String>? paymentOptions;
  List<String>? specialFeatures;
  List<String>? images;
  List<String>? menuItems;
  List<OpeningHours>? openingHours;
  List<SocialMediaLink>? socialMediaLinks;
  String? description;

  Restaurant({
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
    this.noiseLevel,
    this.suitableBusiness,
    this.suitableDate,
    this.michelinStars,
    this.bookingLink,
    this.instagramFactor,
    this.cuisines,
    this.ambiences,
    this.paymentOptions,
    this.specialFeatures,
    this.images,
    this.menuItems,
    this.openingHours,
    this.socialMediaLinks,
    this.description,
  });

  Restaurant.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        name = json['name'],
        address = json['address'] != null
            ? Address.fromJson(json['address'])
            : null,
        phoneNumber = json['phoneNumber'],
        email = json['email'],
        website = json['website'],
        menuUrl = json['menuUrl']?.cast<String>(),
        suitableVegetarian = json['suitableVegetarian'],
        suitableVegan = json['suitableVegan'],
        priceRange = json['priceRange'],
        accessibility = json['accessibility'],
        parkingInfo = json['parkingInfo'],
        outdoorSeating = json['outdoorSeating'],
        dogsAllowed = json['dogsAllowed'],
        kidFriendly = json['kidFriendly'],
        noiseLevel = json['noiseLevel'],
        suitableBusiness = json['suitableBusiness'],
        suitableDate = json['suitableDate'],
        michelinStars = json['michelinStars'],
        bookingLink = json['bookingLink'],
        instagramFactor = json['instagramFactor'],
        cuisines = json['cuisines']?.cast<String>(),
        ambiences = json['ambiences']?.cast<String>(),
        paymentOptions = json['paymentOptions']?.cast<String>(),
        specialFeatures = json['specialFeatures']?.cast<String>(),
        images = json['images']?.cast<String>(),
        menuItems = json['menuItems']?.cast<String>(),
        openingHours = json['openingHours'] != null
            ? (json['openingHours'] as List)
            .map((v) => OpeningHours.fromJson(v))
            .toList()
            : null,
        socialMediaLinks = json['socialMediaLinks'] != null
            ? (json['socialMediaLinks'] as List)
            .map((v) => SocialMediaLink.fromJson(v))
            .toList()
            : null,
        description = json['description'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    if (address != null) {
      data['address'] = address?.toJson();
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
    data['noiseLevel'] = noiseLevel;
    data['suitableBusiness'] = suitableBusiness;
    data['suitableDate'] = suitableDate;
    data['michelinStars'] = michelinStars;
    data['bookingLink'] = bookingLink;
    data['instagramFactor'] = instagramFactor;
    data['cuisines'] = cuisines;
    data['ambiences'] = ambiences;
    data['paymentOptions'] = paymentOptions;
    data['specialFeatures'] = specialFeatures;
    data['images'] = images;
    data['menuItems'] = menuItems;
    if (openingHours != null) {
      data['openingHours'] = openingHours?.map((v) => v.toJson()).toList();
    }
    if (socialMediaLinks != null) {
      data['socialMediaLinks'] =
          socialMediaLinks?.map((v) => v.toJson()).toList();
    }
    data['description'] = description;
    return data;
  }
}

class Address {
  String? street;
  String? houseNumber;
  String? addressLine2;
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

  Address.fromJson(Map<String, dynamic> json)
      : street = json['street'],
        houseNumber = json['houseNumber'],
        addressLine2 = json['addressLine2'],
        postalCode = json['postalCode'],
        city = json['city'],
        district = json['district'],
        latitude = json['latitude'],
        longitude = json['longitude'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
  String? openTime2;
  String? closeTime2;

  OpeningHours({
    this.dayOfWeek,
    this.openTime,
    this.closeTime,
    this.openTime2,
    this.closeTime2,
  });

  OpeningHours.fromJson(Map<String, dynamic> json)
      : dayOfWeek = json['dayOfWeek'],
        openTime = json['openTime'],
        closeTime = json['closeTime'],
        openTime2 = json['openTime2'],
        closeTime2 = json['closeTime2'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['dayOfWeek'] = dayOfWeek;
    data['openTime'] = openTime;
    data['closeTime'] = closeTime;
    data['openTime2'] = openTime2;
    data['closeTime2'] = closeTime2;
    return data;
  }
}

class SocialMediaLink {
  String? platform;
  String? url;

  SocialMediaLink({
    this.platform,
    this.url,
  });

  SocialMediaLink.fromJson(Map<String, dynamic> json)
      : platform = json['platform'],
        url = json['url'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['platform'] = platform;
    data['url'] = url;
    return data;
  }
}

class LatestSearchDTO {
  String? searchType;
  RestaurantSearchDTO? restaurantSearchDTO;
  dynamic eventSearchDTO;
  dynamic cinemaSearchDTO;

  LatestSearchDTO({
    this.searchType,
    this.restaurantSearchDTO,
    this.eventSearchDTO,
    this.cinemaSearchDTO,
  });

  LatestSearchDTO.fromJson(Map<String, dynamic> json)
      : searchType = json['searchType'],
        restaurantSearchDTO = json['restaurantSearchDTO'] != null
            ? RestaurantSearchDTO.fromJson(json['restaurantSearchDTO'])
            : null,
        eventSearchDTO = json['eventSearchDTO'],
        cinemaSearchDTO = json['cinemaSearchDTO'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['searchType'] = searchType;
    if (restaurantSearchDTO != null) {
      data['restaurantSearchDTO'] = restaurantSearchDTO?.toJson();
    }
    data['eventSearchDTO'] = eventSearchDTO;
    data['cinemaSearchDTO'] = cinemaSearchDTO;
    return data;
  }
}

class RestaurantSearchDTO {
  String? district;
  bool? closeBy;
  String? priceRange;
  List<String>? cuisineTags;

  RestaurantSearchDTO({
    this.district,
    this.closeBy,
    this.priceRange,
    this.cuisineTags,
  });

  RestaurantSearchDTO.fromJson(Map<String, dynamic> json)
      : district = json['district'],
        closeBy = json['closeBy'],
        priceRange = json['priceRange'],
        cuisineTags = json['cuisineTags']?.cast<String>();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['district'] = district;
    data['closeBy'] = closeBy;
    data['priceRange'] = priceRange;
    data['cuisineTags'] = cuisineTags;
    return data;
  }
}