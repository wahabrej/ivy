class PostChatResponse {
  String? reply;
  List<dynamic>? restaurants;
  List<dynamic>? events;
  List<FilmDetails>? films;
  LatestSearchDTO? latestSearchDTO;

  PostChatResponse({this.reply, this.restaurants, this.events, this.films, this.latestSearchDTO});

  PostChatResponse.fromJson(Map<String, dynamic> json) {
    reply = json['reply'];
    if (json['restaurants'] != null) {
      restaurants = List<dynamic>.from(json['restaurants']);
    }
    if (json['events'] != null) {
      events = List<dynamic>.from(json['events']);
    }
    if (json['films'] != null) {
      films = (json['films'] as List).map((e) => FilmDetails.fromJson(e)).toList();
    }
    latestSearchDTO = json['latestSearchDTO'] != null
        ? LatestSearchDTO.fromJson(json['latestSearchDTO'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['reply'] = reply;
    if (restaurants != null) {
      data['restaurants'] = restaurants;
    }
    if (events != null) {
      data['events'] = events;
    }
    if (films != null) {
      data['films'] = films!.map((v) => v.toJson()).toList();
    }
    if (latestSearchDTO != null) {
      data['latestSearchDTO'] = latestSearchDTO!.toJson();
    }
    return data;
  }
}

class FilmDetails {
  Film? film;
  int? score;
  dynamic friendReviews;

  FilmDetails({this.film, this.score, this.friendReviews});

  FilmDetails.fromJson(Map<String, dynamic> json) {
    film = json['films'] != null ? Film.fromJson(json['films']) : null;
    score = json['score'];
    friendReviews = json['friendReviews'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (film != null) {
      data['films'] = film!.toJson();
    }
    data['score'] = score;
    data['friendReviews'] = friendReviews;
    return data;
  }
}

class Film {
  int? id;
  String? title;
  String? originalTitle;
  String? teaser;
  String? director;
  String? actors;
  String? genre;
  String? fsk;
  int? year;
  int? lengthMinutes;
  String? country;
  String? imdbId;
  dynamic posterPath;
  dynamic mainImagePath;
  dynamic trailer720Url;
  dynamic trailer1080Url;
  dynamic releaseDate;
  dynamic url;
  String? copyrightImages;
  String? copyrightTrailer;
  List<dynamic>? galleryImages;
  List<Screening>? screenings;

  Film({
    this.id,
    this.title,
    this.originalTitle,
    this.teaser,
    this.director,
    this.actors,
    this.genre,
    this.fsk,
    this.year,
    this.lengthMinutes,
    this.country,
    this.imdbId,
    this.posterPath,
    this.mainImagePath,
    this.trailer720Url,
    this.trailer1080Url,
    this.releaseDate,
    this.url,
    this.copyrightImages,
    this.copyrightTrailer,
    this.galleryImages,
    this.screenings,
  });

  Film.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    originalTitle = json['originalTitle'];
    teaser = json['teaser'];
    director = json['director'];
    actors = json['actors'];
    genre = json['genre'];
    fsk = json['fsk'];
    year = json['year'];
    lengthMinutes = json['lengthMinutes'];
    country = json['country'];
    imdbId = json['imdbId'];
    posterPath = json['posterPath'];
    mainImagePath = json['mainImagePath'];
    trailer720Url = json['trailer720Url'];
    trailer1080Url = json['trailer1080Url'];
    releaseDate = json['releaseDate'];
    url = json['url'];
    copyrightImages = json['copyrightImages'];
    copyrightTrailer = json['copyrightTrailer'];
    galleryImages = List<dynamic>.from(json['galleryImages'] ?? []);
    if (json['screenings'] != null) {
      screenings = (json['screenings'] as List).map((e) => Screening.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['title'] = title;
    data['originalTitle'] = originalTitle;
    data['teaser'] = teaser;
    data['director'] = director;
    data['actors'] = actors;
    data['genre'] = genre;
    data['fsk'] = fsk;
    data['year'] = year;
    data['lengthMinutes'] = lengthMinutes;
    data['country'] = country;
    data['imdbId'] = imdbId;
    data['posterPath'] = posterPath;
    data['mainImagePath'] = mainImagePath;
    data['trailer720Url'] = trailer720Url;
    data['trailer1080Url'] = trailer1080Url;
    data['releaseDate'] = releaseDate;
    data['url'] = url;
    data['copyrightImages'] = copyrightImages;
    data['copyrightTrailer'] = copyrightTrailer;
    if (galleryImages != null) {
      data['galleryImages'] = galleryImages;
    }
    if (screenings != null) {
      data['screenings'] = screenings!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Screening {
  String? date;
  String? time;
  Version? version;
  Cinema? cinema;

  Screening({this.date, this.time, this.version, this.cinema});

  Screening.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    time = json['time'];
    version = json['version'] != null ? Version.fromJson(json['version']) : null;
    cinema = json['cinema'] != null ? Cinema.fromJson(json['cinema']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['date'] = date;
    data['time'] = time;
    if (version != null) {
      data['version'] = version!.toJson();
    }
    if (cinema != null) {
      data['cinema'] = cinema!.toJson();
    }
    return data;
  }
}

class Version {
  String? code;
  String? description;

  Version({this.code, this.description});

  Version.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['code'] = code;
    data['description'] = description;
    return data;
  }
}

class Cinema {
  int? id;
  String? name;
  String? street;
  String? zip;
  String? city;
  String? website;

  Cinema({this.id, this.name, this.street, this.zip, this.city, this.website});

  Cinema.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    street = json['street'];
    zip = json['zip'];
    city = json['city'];
    website = json['website'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['street'] = street;
    data['zip'] = zip;
    data['city'] = city;
    data['website'] = website;
    return data;
  }
}

class LatestSearchDTO {
  String? searchType;
  dynamic restaurantSearchDTO;
  dynamic eventSearchDTO;
  CinemaSearchDTO? cinemaSearchDTO;

  LatestSearchDTO({this.searchType, this.restaurantSearchDTO, this.eventSearchDTO, this.cinemaSearchDTO});

  LatestSearchDTO.fromJson(Map<String, dynamic> json) {
    searchType = json['searchType'];
    restaurantSearchDTO = json['restaurantSearchDTO'];
    eventSearchDTO = json['eventSearchDTO'];
    cinemaSearchDTO = json['cinemaSearchDTO'] != null ? CinemaSearchDTO.fromJson(json['cinemaSearchDTO']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['searchType'] = searchType;
    data['restaurantSearchDTO'] = restaurantSearchDTO;
    data['eventSearchDTO'] = eventSearchDTO;
    if (cinemaSearchDTO != null) {
      data['cinemaSearchDTO'] = cinemaSearchDTO!.toJson();
    }
    return data;
  }
}

class CinemaSearchDTO {
  String? district;
  bool? closeBy;
  dynamic screeningDateTimeFrom;
  dynamic screeningDateTimeTo;
  dynamic title;
  List<dynamic>? genres;
  List<dynamic>? actors;
  dynamic minFsk;
  dynamic maxFsk;
  List<dynamic>? cinemaNames;

  CinemaSearchDTO({
    this.district,
    this.closeBy,
    this.screeningDateTimeFrom,
    this.screeningDateTimeTo,
    this.title,
    this.genres,
    this.actors,
    this.minFsk,
    this.maxFsk,
    this.cinemaNames,
  });

  CinemaSearchDTO.fromJson(Map<String, dynamic> json) {
    district = json['district'];
    closeBy = json['closeBy'];
    screeningDateTimeFrom = json['screeningDateTimeFrom'];
    screeningDateTimeTo = json['screeningDateTimeTo'];
    title = json['title'];
    genres = List<dynamic>.from(json['genres'] ?? []);
    actors = List<dynamic>.from(json['actors'] ?? []);
    minFsk = json['minFsk'];
    maxFsk = json['maxFsk'];
    cinemaNames = List<dynamic>.from(json['cinemaNames'] ?? []);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['district'] = district;
    data['closeBy'] = closeBy;
    data['screeningDateTimeFrom'] = screeningDateTimeFrom;
    data['screeningDateTimeTo'] = screeningDateTimeTo;
    data['title'] = title;
    if (genres != null) {
      data['genres'] = genres;
    }
    if (actors != null) {
      data['actors'] = actors;
    }
    data['minFsk'] = minFsk;
    data['maxFsk'] = maxFsk;
    if (cinemaNames != null) {
      data['cinemaNames'] = cinemaNames;
    }
    return data;
  }
}
