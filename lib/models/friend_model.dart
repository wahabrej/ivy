class FriendModel {
  User? user;
  Friend? friend;
  String? status;
  String? createdAt;

  FriendModel({this.user, this.friend, this.status, this.createdAt});

  FriendModel.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    friend =
    json['friend'] != null ? new Friend.fromJson(json['friend']) : null;
    status = json['status'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.friend != null) {
      data['friend'] = this.friend!.toJson();
    }
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

class User {
  int? id;
  String? firstname;
  String? lastname;
  String? dateOfBirth;
  String? gender;
  String? email;
  String? password;
  String? userRole;
  Null? profilePictureUrl;
  String? signupDate;
  bool? locked;
  bool? enabled;
  String? username;
  List<Authorities>? authorities;
  bool? accountNonExpired;
  bool? accountNonLocked;
  bool? credentialsNonExpired;

  User(
      {this.id,
        this.firstname,
        this.lastname,
        this.dateOfBirth,
        this.gender,
        this.email,
        this.password,
        this.userRole,
        this.profilePictureUrl,
        this.signupDate,
        this.locked,
        this.enabled,
        this.username,
        this.authorities,
        this.accountNonExpired,
        this.accountNonLocked,
        this.credentialsNonExpired});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
    email = json['email'];
    password = json['password'];
    userRole = json['userRole'];
    profilePictureUrl = json['profilePictureUrl'];
    signupDate = json['signupDate'];
    locked = json['locked'];
    enabled = json['enabled'];
    username = json['username'];
    if (json['authorities'] != null) {
      authorities = <Authorities>[];
      json['authorities'].forEach((v) {
        authorities!.add(new Authorities.fromJson(v));
      });
    }
    accountNonExpired = json['accountNonExpired'];
    accountNonLocked = json['accountNonLocked'];
    credentialsNonExpired = json['credentialsNonExpired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['firstname'] = this.firstname;
    data['lastname'] = this.lastname;
    data['dateOfBirth'] = this.dateOfBirth;
    data['gender'] = this.gender;
    data['email'] = this.email;
    data['password'] = this.password;
    data['userRole'] = this.userRole;
    data['profilePictureUrl'] = this.profilePictureUrl;
    data['signupDate'] = this.signupDate;
    data['locked'] = this.locked;
    data['enabled'] = this.enabled;
    data['username'] = this.username;
    if (this.authorities != null) {
      data['authorities'] = this.authorities!.map((v) => v.toJson()).toList();
    }
    data['accountNonExpired'] = this.accountNonExpired;
    data['accountNonLocked'] = this.accountNonLocked;
    data['credentialsNonExpired'] = this.credentialsNonExpired;
    return data;
  }
}

class Authorities {
  String? authority;

  Authorities({this.authority});

  Authorities.fromJson(Map<String, dynamic> json) {
    authority = json['authority'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authority'] = this.authority;
    return data;
  }
}

class Friend {
  int? id;
  String? firstname;
  String? lastname;
  String? dateOfBirth;
  String? gender;
  String? email;
  String? password;
  String? userRole;
  String? profilePictureUrl;
  String? signupDate;
  bool? locked;
  bool? enabled;
  String? username;
  List<Authorities>? authorities;
  bool? accountNonExpired;
  bool? accountNonLocked;
  bool? credentialsNonExpired;

  Friend(
      {this.id,
        this.firstname,
        this.lastname,
        this.dateOfBirth,
        this.gender,
        this.email,
        this.password,
        this.userRole,
        this.profilePictureUrl,
        this.signupDate,
        this.locked,
        this.enabled,
        this.username,
        this.authorities,
        this.accountNonExpired,
        this.accountNonLocked,
        this.credentialsNonExpired});

  Friend.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
    email = json['email'];
    password = json['password'];
    userRole = json['userRole'];
    profilePictureUrl = json['profilePictureUrl'];
    signupDate = json['signupDate'];
    locked = json['locked'];
    enabled = json['enabled'];
    username = json['username'];
    if (json['authorities'] != null) {
      authorities = <Authorities>[];
      json['authorities'].forEach((v) {
        authorities!.add(new Authorities.fromJson(v));
      });
    }
    accountNonExpired = json['accountNonExpired'];
    accountNonLocked = json['accountNonLocked'];
    credentialsNonExpired = json['credentialsNonExpired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['firstname'] = this.firstname;
    data['lastname'] = this.lastname;
    data['dateOfBirth'] = this.dateOfBirth;
    data['gender'] = this.gender;
    data['email'] = this.email;
    data['password'] = this.password;
    data['userRole'] = this.userRole;
    data['profilePictureUrl'] = this.profilePictureUrl;
    data['signupDate'] = this.signupDate;
    data['locked'] = this.locked;
    data['enabled'] = this.enabled;
    data['username'] = this.username;
    if (this.authorities != null) {
      data['authorities'] = this.authorities!.map((v) => v.toJson()).toList();
    }
    data['accountNonExpired'] = this.accountNonExpired;
    data['accountNonLocked'] = this.accountNonLocked;
    data['credentialsNonExpired'] = this.credentialsNonExpired;
    return data;
  }
}
