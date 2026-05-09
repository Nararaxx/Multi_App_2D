class SavedAccount {
  final String method;
  final String name;
  final String number;

  SavedAccount({
    required this.method,
    required this.name,
    required this.number,
  });

  Map<String, dynamic> toJson() => {
    'method': method,
    'name': name,
    'number': number,
  };

  factory SavedAccount.fromJson(Map<String, dynamic> json) => SavedAccount(
    method: json['method'],
    name: json['name'],
    number: json['number'],
  );
}
