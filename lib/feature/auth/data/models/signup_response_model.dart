
class User {
  String? name;
  String? email;
  String? role;

  User({
    this.name, this.email, this.role
  });

  User copyWith({
    String? name, String? email, String? role
  }) =>
      User(name: name ?? this.name,
          email: email ?? this.email,
          role: role ?? this.role);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["name"] = name;
    map["email"] = email;
    map["role"] = role;
    return map;
  }

  User.fromJson(dynamic json) {
    name = json["name"];
    email = json["email"];
    role = json["role"];
  }
}

class SignupResponseModel {
  String? message;
  User? user;
  String? token;

  SignupResponseModel({
    this.message, this.user, this.token
  });

  SignupResponseModel copyWith({
    String? message, User? user, String? token
  }) =>
      SignupResponseModel(message: message ?? this.message,
          user: user ?? this.user,
          token: token ?? this.token);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["message"] = message;
    if (user != null) {
      map["user"] = user?.toJson();
    }
    map["token"] = token;
    return map;
  }

  SignupResponseModel.fromJson(dynamic json) {
    message = json["message"];
    user = json["user"] != null ? User.fromJson(json["user"]) : null;
    token = json["token"];
  }
}