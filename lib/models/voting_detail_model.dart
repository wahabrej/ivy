class VotingDetailModel {
  int? id;
  String? title;
  String? createdAt;
  String? type;
  CreatedBy? createdBy;
  List<InvitedFriends>? invitedFriends;
  List<Options>? options;
  List<TimeSlots>? timeSlots;

  VotingDetailModel({
    this.id,
    this.title,
    this.createdAt,
    this.type,
    this.createdBy,
    this.invitedFriends,
    this.options,
    this.timeSlots,
  });

  VotingDetailModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    createdAt = json['createdAt'];
    type = json['type'];
    createdBy = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
    if (json['invitedFriends'] != null) {
      invitedFriends = <InvitedFriends>[];
      json['invitedFriends'].forEach((v) {
        invitedFriends!.add(InvitedFriends.fromJson(v));
      });
    }
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(Options.fromJson(v));
      });
    }
    if (json['timeSlots'] != null) {
      timeSlots = <TimeSlots>[];
      json['timeSlots'].forEach((v) {
        timeSlots!.add(TimeSlots.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['createdAt'] = createdAt;
    data['type'] = type;
    if (createdBy != null) {
      data['createdBy'] = createdBy?.toJson();
    }
    if (invitedFriends != null) {
      data['invitedFriends'] = invitedFriends?.map((v) => v.toJson()).toList();
    }
    if (options != null) {
      data['options'] = options?.map((v) => v.toJson()).toList();
    }
    if (timeSlots != null) {
      data['timeSlots'] = timeSlots?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CreatedBy {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? profilePictureUrl;
  String? dateOfBirth;
  String? gender;
  bool? isOnboarded;

  CreatedBy({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePictureUrl,
    this.dateOfBirth,
    this.gender,
    this.isOnboarded,
  });

  CreatedBy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    profilePictureUrl = json['profilePictureUrl'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
    isOnboarded = json['isOnboarded'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['email'] = email;
    data['profilePictureUrl'] = profilePictureUrl;
    data['dateOfBirth'] = dateOfBirth;
    data['gender'] = gender;
    data['isOnboarded'] = isOnboarded;
    return data;
  }
}

class InvitedFriends {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? profilePictureUrl;
  String? dateOfBirth;
  String? gender;
  bool? isOnboarded;

  InvitedFriends({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePictureUrl,
    this.dateOfBirth,
    this.gender,
    this.isOnboarded,
  });

  InvitedFriends.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    profilePictureUrl = json['profilePictureUrl'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
    isOnboarded = json['isOnboarded'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['email'] = email;
    data['profilePictureUrl'] = profilePictureUrl;
    data['dateOfBirth'] = dateOfBirth;
    data['gender'] = gender;
    data['isOnboarded'] = isOnboarded;
    return data;
  }
}

class Options {
  int? id;
  String? type;
  Restaurant? restaurant;
  dynamic event;
  int? voteCount;
  List<InvitedFriends>? voters;

  Options({
    this.id,
    this.type,
    this.restaurant,
    this.event,
    this.voteCount,
    this.voters,
  });

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    restaurant = json['restaurant'] != null
        ? Restaurant.fromJson(json['restaurant'])
        : null;
    event = json['event'];
    voteCount = json['voteCount'];
    if (json['voters'] != null) {
      voters = <InvitedFriends>[];
      json['voters'].forEach((v) {
        voters!.add(InvitedFriends.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    if (restaurant != null) {
      data['restaurant'] = restaurant?.toJson();
    }
    data['event'] = event;
    data['voteCount'] = voteCount;
    if (voters != null) {
      data['voters'] = voters?.map((v) => v.toJson()).toList();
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
  dynamic happyHour;
  int? noiseLevel;
  int? suitableBusiness;
  int? suitableDate;
  int? michelinStars;
  String? bookingLink;
  int? instagramFactor;
  List<String>? cuisines;
  List<String>? ambiences;
  List<String>? paymentOptions;
  List<dynamic>? specialFeatures;
  List<String>? images;
  List<dynamic>? menuItems;
  List<OpeningHours>? openingHours;
  List<SocialMediaLinks>? socialMediaLinks;
  dynamic description;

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
    this.happyHour,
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

  Restaurant.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'] != null ? Address.fromJson(json['address']) : null;
    phoneNumber = json['phoneNumber'];
    email = json['email'];
    website = json['website'];
    menuUrl = json['menuUrl']?.cast<String>();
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
    ambiences = json['ambiences']?.cast<String>();
    paymentOptions = json['paymentOptions']?.cast<String>();
    if (json['specialFeatures'] != null) {
      specialFeatures = json['specialFeatures'].cast<dynamic>();
    }
    images = json['images']?.cast<String>();
    if (json['menuItems'] != null) {
      menuItems = json['menuItems'].cast<dynamic>();
    }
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
    data['happyHour'] = happyHour;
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
      data['socialMediaLinks'] = socialMediaLinks?.map((v) => v.toJson()).toList();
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

class TimeSlots {
  int? id;
  String? proposedTime;
  int? voteCount;
  List<InvitedFriends>? voters;

  TimeSlots({this.id, this.proposedTime, this.voteCount, this.voters});

  TimeSlots.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    proposedTime = json['proposedTime'];
    voteCount = json['voteCount'];
    if (json['voters'] != null) {
      voters = <InvitedFriends>[];
      json['voters'].forEach((v) {
        voters!.add(InvitedFriends.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['proposedTime'] = proposedTime;
    data['voteCount'] = voteCount;
    if (voters != null) {
      data['voters'] = voters?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}