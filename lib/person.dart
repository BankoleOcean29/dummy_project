class Person{

  final String name;
  final String password;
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

  factory Person.fromMap(Map<String, dynamic> map) {
    return Person(
      id: map['id'],
      name: map['name'],
      password: map['password'],
    );
  }
}