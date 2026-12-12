
class AddAndRemoveToFavModel {
  String? message;

  AddAndRemoveToFavModel({this.message});

  AddAndRemoveToFavModel.fromJson(Map<String, dynamic> json) {
    message = json["message"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["message"] = message;
    return data;
  }
}