class ServerResponseModel {
  String status;
  ServerResponseModel({required this.status});

  factory ServerResponseModel.fromJson(Map<String, dynamic> json) {
    return ServerResponseModel(status: json["status"]);
  }
}
