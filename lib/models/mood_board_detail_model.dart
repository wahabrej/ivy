class MoodBoardDetailModel {
  List<Restaurant>? restaurants;
  List<Events>? events;

  MoodBoardDetailModel({this.restaurants, this.events});

  MoodBoardDetailModel.fromJson(Map<String, dynamic> json) {
    if (json['restaurants'] != null) {
      restaurants = <Restaurant>[];
      json['restaurants'].forEach((v) {
        restaurants!.add(Restaurant.fromJson(v));
      });
    }
    if (json['events'] != null) {
      events = <Events>[];
      json['events'].forEach((v) {
        events!.add(Events.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (restaurants != null) {
      data['restaurants'] = restaurants!.map((v) => v.toJson()).toList();
    }
    if (events != null) {
      data['events'] = events!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Restaurant {
  int? id;
  String? name;

  Restaurant({this.id, this.name});

  Restaurant.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}

class Events {
  Event? event;
  List<Dates>? dates;
  List<Categories>? categories;
  List<Criteria>? criteria;
  List<Languages>? languages;
  List<Media>? media;
  List<Pricing>? pricing;

  Events({
    this.event,
    this.dates,
    this.categories,
    this.criteria,
    this.languages,
    this.media,
    this.pricing,
  });

  Events.fromJson(Map<String, dynamic> json) {
    event = json['event'] != null ? Event.fromJson(json['event']) : null;
    if (json['dates'] != null) {
      dates = <Dates>[];
      json['dates'].forEach((v) {
        dates!.add(Dates.fromJson(v));
      });
    }
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
    if (json['criteria'] != null) {
      criteria = <Criteria>[];
      json['criteria'].forEach((v) {
        criteria!.add(Criteria.fromJson(v));
      });
    }
    if (json['languages'] != null) {
      languages = <Languages>[];
      json['languages'].forEach((v) {
        languages!.add(Languages.fromJson(v));
      });
    }
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
    if (json['pricing'] != null) {
      pricing = <Pricing>[];
      json['pricing'].forEach((v) {
        pricing!.add(Pricing.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (event != null) {
      data['event'] = event!.toJson();
    }
    if (dates != null) {
      data['dates'] = dates!.map((v) => v.toJson()).toList();
    }
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    if (criteria != null) {
      data['criteria'] = criteria!.map((v) => v.toJson()).toList();
    }
    if (languages != null) {
      data['languages'] = languages!.map((v) => v.toJson()).toList();
    }
    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }
    if (pricing != null) {
      data['pricing'] = pricing!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Event {
  int? id;
  String? title;
  String? shortDescription;
  String? link;
  String? bookingLink;
  String? clientName;
  GeoInfo? geoInfo;

  Event({
    this.id,
    this.title,
    this.shortDescription,
    this.link,
    this.bookingLink,
    this.clientName,
    this.geoInfo,
  });

  Event.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    shortDescription = json['shortDescription'];
    link = json['link'];
    bookingLink = json['bookingLink'];
    clientName = json['clientName'];
    geoInfo = json['geoInfo'] != null ? GeoInfo.fromJson(json['geoInfo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['shortDescription'] = shortDescription;
    data['link'] = link;
    data['bookingLink'] = bookingLink;
    data['clientName'] = clientName;
    if (geoInfo != null) {
      data['geoInfo'] = geoInfo!.toJson();
    }
    return data;
  }
}

class GeoInfo {
  String? city;
  String? street;
  String? streetNo;
  String? postalCode;
  double? latitude;
  double? longitude;
  AddressBase? addressBase;

  GeoInfo({
    this.city,
    this.street,
    this.streetNo,
    this.postalCode,
    this.latitude,
    this.longitude,
    this.addressBase,
  });

  GeoInfo.fromJson(Map<String, dynamic> json) {
    city = json['city'];
    street = json['street'];
    streetNo = json['streetNo'];
    postalCode = json['postalCode'];
    latitude = json['latitude']?.toDouble();
    longitude = json['longitude']?.toDouble();
    addressBase = json['addressBase'] != null
        ? AddressBase.fromJson(json['addressBase'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['city'] = city;
    data['street'] = street;
    data['streetNo'] = streetNo;
    data['postalCode'] = postalCode;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    if (addressBase != null) {
      data['addressBase'] = addressBase!.toJson();
    }
    return data;
  }
}

class AddressBase {
  String? title;
  String? description;
  String? barrierFreeInformation;

  AddressBase({this.title, this.description, this.barrierFreeInformation});

  AddressBase.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    barrierFreeInformation = json['barrierFreeInformation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['description'] = description;
    data['barrierFreeInformation'] = barrierFreeInformation;
    return data;
  }
}

class Dates {
  String? date;
  String? startTime;
  int? duration;

  Dates({this.date, this.startTime, this.duration});

  Dates.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    startTime = json['startTime'];
    duration = json['duration']?.toInt();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['startTime'] = startTime;
    data['duration'] = duration;
    return data;
  }
}

class Categories {
  String? name;

  Categories({this.name});

  Categories.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    return data;
  }
}

class Criteria {
  String? name;

  Criteria({this.name});

  Criteria.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    return data;
  }
}

class Languages {
  String? language;

  Languages({this.language});

  Languages.fromJson(Map<String, dynamic> json) {
    language = json['language'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['language'] = language;
    return data;
  }
}

class Media {
  int? id;
  String? type;
  String? fileType;
  String? url;
  int? width;
  int? height;
  String? title;

  Media({
    this.id,
    this.type,
    this.fileType,
    this.url,
    this.width,
    this.height,
    this.title,
  });

  Media.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    fileType = json['fileType'];
    url = json['url'];
    width = json['width'] != null
        ? (json['width'] is double ? (json['width'] as double).toInt() : json['width'] as int?)
        : null;
    height = json['height'] != null
        ? (json['height'] is double ? (json['height'] as double).toInt() : json['height'] as int?)
        : null;
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['fileType'] = fileType;
    data['url'] = url;
    data['width'] = width;
    data['height'] = height;
    data['title'] = title;
    return data;
  }
}

class Pricing {
  int? fromPrice;
  int? toPrice;
  double? absolutePrice;
  bool? freeOfCharge;
  String? priceBasis;
  String? priceDescription;

  Pricing({
    this.fromPrice,
    this.toPrice,
    this.absolutePrice,
    this.freeOfCharge,
    this.priceBasis,
    this.priceDescription,
  });

  Pricing.fromJson(Map<String, dynamic> json) {
    fromPrice = json['fromPrice']?.toInt();
    toPrice = json['toPrice']?.toInt();
    absolutePrice = json['absolutePrice']?.toDouble();
    freeOfCharge = json['freeOfCharge'];
    priceBasis = json['priceBasis'];
    priceDescription = json['priceDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fromPrice'] = fromPrice;
    data['toPrice'] = toPrice;
    data['absolutePrice'] = absolutePrice;
    data['freeOfCharge'] = freeOfCharge;
    data['priceBasis'] = priceBasis;
    data['priceDescription'] = priceDescription;
    return data;
  }
}