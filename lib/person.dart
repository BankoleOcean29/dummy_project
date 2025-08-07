class Person{

  final String name;
  final int password;
  final int? id;

  Person({required this.name, required this.password, this.id });

  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{
      'name': name,
      'password': password,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }
}