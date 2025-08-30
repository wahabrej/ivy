class TestClass {
  final String name;
  final int age;

  TestClass({required this.name, required this.age});

  @override
  String toString() {
    return 'TestClass(name: $name, age: $age)';
  }
}