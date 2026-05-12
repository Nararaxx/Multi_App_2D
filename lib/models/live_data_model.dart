class LiveDataModel {
  final String set;
  final String value;
  final String twod;
  final String betTime;

  LiveDataModel({required this.set, required this.value, required this.twod, required this.betTime});

  factory LiveDataModel.fromJson(Map<String, dynamic> json) {
    return LiveDataModel(
      set: json['set'] ?? "",
      value: json['value'] ?? "",
      twod: json['twod'] ?? "",
      betTime: json['betTime'] ?? "",
    );
  }
}