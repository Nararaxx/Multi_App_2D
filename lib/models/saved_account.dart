class SavedAccount {
  final String id;
  final String method;
  final String name;
  final String number;
  final String password;

  SavedAccount({
    required this.id,
    required this.method,
    required this.name,
    required this.number,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'method': method,
    'name': name,
    'number': number,
    'password': password,
  };

  factory SavedAccount.fromJson(Map<String, dynamic> json) => SavedAccount(
    id: json['id'],
    method: json['method'],
    name: json['name'],
    number: json['number'],
    password: json['password'],
  );
}
