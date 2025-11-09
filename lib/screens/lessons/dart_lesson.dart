import 'package:flutter/material.dart';

class DartLesson extends StatefulWidget {
  const DartLesson({Key? key}) : super(key: key);

  @override
  State<DartLesson> createState() => _DartLessonState();
}

class _DartLessonState extends State<DartLesson> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedLessonIndex = 0;
  final Map<int, String> _userAnswers = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final List<LessonModel> lessons = [
    // CƠ BẢN
    LessonModel(
      title: 'Dart là gì?',
      level: 'Cơ bản',
      icon: Icons.blur_circular,
      content: '''
Dart là ngôn ngữ lập trình mạnh mẽ, được tối ưu hóa cho client, phát triển bởi Google.

🎯 Tại sao học Dart?
• Ngôn ngữ chính của Flutter Framework
• Biên dịch nhanh (AOT & JIT)
• Syntax dễ học, gần với Java/JavaScript
• Hỗ trợ OOP và Functional Programming
• Null Safety tích hợp sẵn

🚀 Ứng dụng của Dart:
• Mobile Apps (Flutter)
• Web Apps (Dart Web)
• Desktop Apps (Flutter Desktop)
• Backend (Dart Server)

💡 Hello World:
void main() {
  print('Hello, Dart!');
}
''',
      exercise: CodeExercise(
        question: 'Hàm chính để chạy chương trình Dart là gì?',
        initialCode: '''void ___() {
  print('Hello World');
}''',
        correctAnswer: 'main',
        hint: 'Hàm này luôn được gọi đầu tiên khi chạy chương trình',
      ),
    ),
    LessonModel(
      title: 'Variables & Data Types',
      level: 'Cơ bản',
      icon: Icons.data_object,
      content: '''
Dart có hệ thống kiểu dữ liệu mạnh mẽ với type safety.

📦 Khai báo biến:
var name = 'John';        // Type inference
String name = 'John';     // Explicit type
final age = 25;           // Không thể thay đổi
const pi = 3.14;          // Compile-time constant

🔢 Các kiểu dữ liệu cơ bản:
• int: Số nguyên (42, -10)
• double: Số thực (3.14, -2.5)
• String: Chuỗi ký tự ('Hello', "World")
• bool: true hoặc false
• dynamic: Kiểu động
• Object: Base class của mọi object

💡 Null Safety:
String? nullableName;     // Có thể null
String nonNullName;       // Không được null
int? age = null;          // OK
int count = null;         // Error!
''',
      exercise: CodeExercise(
        question: 'Khai báo một biến không thể thay đổi giá trị:',
        initialCode: '''___ maxScore = 100;
// maxScore = 200; // Error''',
        correctAnswer: 'final',
        hint: 'Từ khóa cho biến chỉ gán giá trị một lần duy nhất',
      ),
    ), 
    LessonModel(
      title: 'Strings & Interpolation',
      level: 'Cơ bản',
      icon: Icons.text_fields,
      content: '''
String trong Dart rất linh hoạt với nhiều tính năng mạnh mẽ.

📝 Khai báo String:
String single = 'Hello';
String double = "World";
String multiline = """
Line 1
Line 2
""";

String Interpolation:
var name = 'John';
var age = 25;
print('My name is \$name');           // My name is John
print('Next year I will be \${age + 1}'); // Next year I will be 26

String Methods:
var text = 'Hello World';
text.length              // 11
text.toLowerCase()       // 'hello world'
text.toUpperCase()       // 'HELLO WORLD'
text.contains('World')   // true
text.split(' ')          // ['Hello', 'World']
text.replaceAll('o', 'a') // 'Hella Warld'
text.substring(0, 5)     // 'Hello'
text.trim()              // Xóa khoảng trắng 2 đầu
''',
      exercise: CodeExercise(
        question: 'Chèn giá trị biến vào trong String:',
        initialCode: '''var name = 'Alice';
var greeting = 'Hello, ___name';
print(greeting); // Hello, Alice''',
        correctAnswer: r'$',
        hint: 'Ký hiệu để chèn biến vào String',
      ),
      ),
LessonModel(
  title: 'Lists & Collections',
  level: 'Cơ bản',
  icon: Icons.list,
  content: '''
Collections trong Dart rất mạnh mẽ: List, Set, Map.

📋 List (Mảng):
List<int> numbers = [1, 2, 3];
var colors = ['red', 'green', 'blue'];
var mixed = [1, 'two', 3.0];      // dynamic

List methods:
numbers.add(4);           // [1, 2, 3, 4]
numbers.remove(2);        // [1, 3, 4]
numbers.length;           // 3
numbers[0];               // 1 (truy cập phần tử)
numbers.first;            // 1
numbers.last;             // 4
numbers.isEmpty;          // false
numbers.contains(3);      // true

🎯 Set (Tập hợp - không trùng):
Set<String> fruits = {'apple', 'banana'};
fruits.add('apple');      // Không thêm được (đã có)

🗺️ Map (Key-Value):
Map<String, int> scores = {
  'John': 95,
  'Alice': 88,
};
scores['Bob'] = 92;       // Thêm mới
scores['John'];           // 95
''',
  exercise: CodeExercise(
    question: 'Thêm phần tử vào List:',
    initialCode: '''var fruits = ['apple', 'banana'];
fruits.___('orange');
// fruits = ['apple', 'banana', 'orange']''',
    correctAnswer: 'add',
    hint: 'Method để thêm phần tử vào cuối List',
  ),
),

    // TRUNG CẤP
    LessonModel(
      title: 'Functions',
      level: 'Trung cấp',
      icon: Icons.functions,
      content: '''
Functions trong Dart linh hoạt với nhiều cách khai báo.

🔧 Function cơ bản:
int add(int a, int b) {
  return a + b;
}

➡️ Arrow function (ngắn gọn):
int multiply(int a, int b) => a * b;

📌 Optional Parameters:
// Positional optional
String greet(String name, [String? title]) {
  return '\$title \$name';
}
greet('John');           // null John
greet('John', 'Mr.');    // Mr. John

// Named optional
void showUser({String? name, int? age}) {
  print('Name: \$name, Age: \$age');
}
showUser(name: 'Alice', age: 25);
showUser(name: 'Bob');

✅ Required named parameters:
void createUser({required String email, required String password}) {
  // email và password bắt buộc
}

🎯 Default values:
int power(int base, [int exponent = 2]) {
  return base * base;
}
''',
      exercise: CodeExercise(
        question: 'Từ khóa để tạo function trả về giá trị:',
        initialCode: '''___ String getName() {
  return 'John';
}''',
        correctAnswer: 'String',
        hint: 'Kiểu dữ liệu trả về của function (hoặc để void nếu không trả về)',
      ),
    ),
    LessonModel(
      title: 'Control Flow',
      level: 'Trung cấp',
      icon: Icons.alt_route,
      content: '''
Điều khiển luồng chương trình với if, switch, loops.

🔀 If-Else:
var age = 18;
if (age >= 18) {
  print('Adult');
} else if (age >= 13) {
  print('Teenager');
} else {
  print('Child');
}

🎯 Switch-Case:
var grade = 'A';
switch (grade) {
  case 'A':
    print('Excellent');
    break;
  case 'B':
    print('Good');
    break;
  default:
    print('Try harder');
}

🔄 Loops:
// For loop
for (var i = 0; i < 5; i++) {
  print(i);
}

// For-in loop
var fruits = ['apple', 'banana'];
for (var fruit in fruits) {
  print(fruit);
}

// While loop
var i = 0;
while (i < 5) {
  print(i);
  i++;
}

// Do-while
do {
  print('At least once');
} while (false);
''',
      exercise: CodeExercise(
        question: 'Lặp qua từng phần tử trong List:',
        initialCode: '''var numbers = [1, 2, 3];
___ (var num in numbers) {
  print(num);
}''',
        correctAnswer: 'for',
        hint: 'Vòng lặp để duyệt collection',
      ),
    ),
    LessonModel(
      title: 'Classes & Objects',
      level: 'Trung cấp',
      icon: Icons.class_,
      content: '''
OOP trong Dart với Classes và Objects.

🏗️ Khai báo Class:
class Person {
  String name;
  int age;
  
  // Constructor
  Person(this.name, this.age);
  
  // Named constructor
  Person.guest() : name = 'Guest', age = 0;
  
  // Method
  void introduce() {
    print('Hi, I am \$name, \$age years old');
  }
}

// Sử dụng:
var person = Person('John', 25);
person.introduce();

var guest = Person.guest();

🔒 Private members (bắt đầu với _):
class BankAccount {
  double _balance = 0;  // Private
  
  double get balance => _balance;  // Getter
  
  void deposit(double amount) {
    _balance += amount;
  }
}

🎨 Getters & Setters:
class Rectangle {
  double width, height;
  
  Rectangle(this.width, this.height);
  
  double get area => width * height;
  
  set dimensions(List<double> dim) {
    width = dim[0];
    height = dim[1];
  }
}
''',
      exercise: CodeExercise(
        question: 'Tạo instance của class Person:',
        initialCode: '''class Person {
  String name;
  Person(this.name);
}

var john = ___ Person('John');''',
        correctAnswer: 'new',
        hint: 'Từ khóa để tạo object (trong Dart có thể bỏ qua)',
      ),
    ),
    LessonModel(
      title: 'Inheritance & Mixins',
      level: 'Trung cấp',
      icon: Icons.account_tree,
      content: '''
Kế thừa và Mixins giúp tái sử dụng code hiệu quả.

👨‍👦 Inheritance (Kế thừa):
class Animal {
  String name;
  Animal(this.name);
  
  void makeSound() {
    print('Some sound');
  }
}

class Dog extends Animal {
  Dog(String name) : super(name);
  
  @override
  void makeSound() {
    print('Woof!');
  }
  
  void fetch() {
    print('\$name is fetching');
  }
}

var dog = Dog('Buddy');
dog.makeSound();  // Woof!
dog.fetch();      // Buddy is fetching

🎭 Mixins (Kết hợp nhiều hành vi):
mixin Swimmer {
  void swim() => print('Swimming');
}

mixin Flyer {
  void fly() => print('Flying');
}

class Duck extends Animal with Swimmer, Flyer {
  Duck(String name) : super(name);
}

var duck = Duck('Donald');
duck.swim();  // Swimming
duck.fly();   // Flying

🔒 Abstract Classes:
abstract class Shape {
  double getArea();  // Abstract method
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);
  
  @override
  double getArea() => 3.14 * radius * radius;
}
''',
      exercise: CodeExercise(
        question: 'Từ khóa để kế thừa class:',
        initialCode: '''class Dog ___ Animal {
  Dog(String name) : super(name);
}''',
        correctAnswer: 'extends',
        hint: 'Từ khóa dùng cho kế thừa trong OOP',
      ),
    ),

    // NÂNG CAO
    LessonModel(
      title: 'Async & Futures',
      level: 'Nâng cao',
      icon: Icons.pending_actions,
      content: '''
Xử lý bất đồng bộ với Future và async/await.

⏱️ Future - Giá trị trong tương lai:
Future<String> fetchData() {
  return Future.delayed(
    Duration(seconds: 2),
    () => 'Data loaded',
  );
}

🎯 async/await:
void loadUser() async {
  print('Loading...');
  var data = await fetchData();
  print(data);  // Sau 2 giây: Data loaded
}

🔄 Multiple futures:
Future<void> loadAll() async {
  var results = await Future.wait([
    fetchUser(),
    fetchPosts(),
    fetchComments(),
  ]);
  print('All loaded: \$results');
}

⚠️ Error handling:
Future<void> getData() async {
  try {
    var data = await fetchData();
    print(data);
  } catch (e) {
    print('Error: \$e');
  } finally {
    print('Done');
  }
}

💡 .then() và .catchError():
fetchData()
  .then((data) => print(data))
  .catchError((error) => print('Error: \$error'));
''',
      exercise: CodeExercise(
        question: 'Từ khóa để đợi Future hoàn thành:',
        initialCode: '''Future<void> load() async {
  var data = ___ fetchData();
  print(data);
}''',
        correctAnswer: 'await',
        hint: 'Từ khóa dùng trong async function để đợi Future',
      ),
    ),
    LessonModel(
      title: 'Streams',
      level: 'Nâng cao',
      icon: Icons.stream,
      content: '''
Streams xử lý chuỗi dữ liệu bất đồng bộ.

🌊 Stream cơ bản:
Stream<int> countStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;  // Phát ra giá trị
  }
}

// Lắng nghe Stream:
void listenToStream() async {
  await for (var value in countStream()) {
    print(value);  // 1, 2, 3, 4, 5 (mỗi giây)
  }
}

🎯 StreamController:
var controller = StreamController<String>();

// Thêm dữ liệu
controller.sink.add('Hello');
controller.sink.add('World');

// Lắng nghe
controller.stream.listen((data) {
  print(data);
});

controller.close();  // Đóng stream

📡 Broadcast Stream:
var controller = StreamController<int>.broadcast();

// Nhiều listeners
controller.stream.listen((data) => print('A: \$data'));
controller.stream.listen((data) => print('B: \$data'));

controller.add(1);  // A: 1, B: 1

🔧 Stream methods:
stream
  .where((value) => value > 5)
  .map((value) => value * 2)
  .listen((data) => print(data));
''',
      exercise: CodeExercise(
        question: 'Từ khóa để phát ra giá trị trong async* function:',
        initialCode: '''Stream<int> numbers() async* {
  for (int i = 0; i < 5; i++) {
    ___ i;
  }
}''',
        correctAnswer: 'yield',
        hint: 'Từ khóa để emit giá trị trong generator function',
      ),
    ),
    LessonModel(
      title: 'Generics',
      level: 'Nâng cao',
      icon: Icons.category,
      content: '''
Generics tạo code tái sử dụng với nhiều kiểu dữ liệu.

📦 Generic Class:
class Box<T> {
  T value;
  Box(this.value);
  
  T getValue() => value;
}

var intBox = Box<int>(42);
var stringBox = Box<String>('Hello');

print(intBox.getValue());     // 42
print(stringBox.getValue());  // Hello

🔧 Generic Function:
T getFirst<T>(List<T> items) {
  return items.first;
}

var firstNum = getFirst<int>([1, 2, 3]);      // 1
var firstStr = getFirst<String>(['a', 'b']);  // 'a'

🎯 Constraints:
class NumberBox<T extends num> {
  T value;
  NumberBox(this.value);
  
  T double() => value * 2 as T;
}

var intBox = NumberBox<int>(5);
var doubleBox = NumberBox<double>(3.14);
// var stringBox = NumberBox<String>('hi'); // Error!

📋 Generic Collections:
List<String> names = ['John', 'Alice'];
Map<String, int> scores = {'John': 95};
Set<int> numbers = {1, 2, 3};

💡 Type inference:
var names = <String>['John', 'Alice'];
var scores = <String, int>{'John': 95};
''',
      exercise: CodeExercise(
        question: 'Khai báo generic class với type parameter:',
        initialCode: '''class Container<___> {
  T value;
  Container(this.value);
}''',
        correctAnswer: 'T',
        hint: 'Tên thường dùng cho type parameter (có thể là bất kỳ tên nào)',
      ),
    ),
    LessonModel(
      title: 'Null Safety',
      level: 'Nâng cao',
      icon: Icons.security,
      content: '''
Null Safety giúp tránh lỗi null reference.

✅ Nullable vs Non-nullable:
String nonNull = 'Hello';      // Không được null
String? nullable = null;       // Có thể null

// nonNull = null;  // Error!
nullable = null;    // OK

🛡️ Null-aware operators:
// ?? (null coalescing)
String? name;
print(name ?? 'Guest');  // Guest

// ??= (assign if null)
name ??= 'John';
print(name);  // John

// ?. (conditional access)
String? text;
print(text?.length);  // null (không crash)

// ! (null assertion)
String? userName = getUserName();
print(userName!.length);  // Báo lỗi nếu null

💡 Late variables:
late String description;

void initialize() {
  description = 'Initialized';
}

initialize();
print(description);  // OK

🎯 Null-aware cascade:
var user = User()
  ?..name = 'John'
  ?..age = 25;

📝 Required parameters:
class User {
  final String name;
  final int age;
  
  User({required this.name, required this.age});
}

// Must provide both
var user = User(name: 'John', age: 25);
''',
      exercise: CodeExercise(
        question: 'Operator để kiểm tra và truy cập nếu không null:',
        initialCode: '''String? name;
int? length = name___.length;
// Trả về null nếu name null''',
        correctAnswer: '?',
        hint: 'Toán tử conditional access',
      ),
    ),
  ];  

  @override
  Widget build(BuildContext context) {
    final currentLesson = lessons[_selectedLessonIndex];
    
    return Scaffold(
      backgroundColor: const Color(0xFF0F1419),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1E2127),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF0175C2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.blur_circular, size: 24),
            ),
            const SizedBox(width: 12),
            const Text(
              'Học Dart',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0175C2),
                  const Color(0xFF13B9FD),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0175C2).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 20),
                const SizedBox(width: 6),
                Text(
                  '${_userAnswers.length}/${lessons.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 300,
            decoration: BoxDecoration(
              color: const Color(0xFF1E2127),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(2, 0),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF0175C2).withOpacity(0.3),
                        const Color(0xFF1E2127),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0175C2).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.menu_book,
                          color: Color(0xFF13B9FD),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Danh sách bài học',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: lessons.length,
                    itemBuilder: (context, index) {
                      final lesson = lessons[index];
                      final isCompleted = _userAnswers.containsKey(index);
                      final isSelected = index == _selectedLessonIndex;
                      
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          gradient: isSelected
                              ? LinearGradient(
                                  colors: [
                                    const Color(0xFF0175C2).withOpacity(0.2),
                                    const Color(0xFF13B9FD).withOpacity(0.1),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF13B9FD)
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _getLevelColor(lesson.level).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              lesson.icon,
                              color: _getLevelColor(lesson.level),
                              size: 22,
                            ),
                          ),
                          title: Text(
                            lesson.title,
                            style: TextStyle(
                              color: isSelected
                                  ? const Color(0xFF13B9FD)
                                  : Colors.white,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            lesson.level,
                            style: TextStyle(
                              color: _getLevelColor(lesson.level),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: isCompleted
                              ? Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF00E676),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                )
                              : null,
                          onTap: () {
                            setState(() {
                              _selectedLessonIndex = index;
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Main content
          Expanded(
            child: Column(
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _getLevelColor(currentLesson.level).withOpacity(0.2),
                        const Color(0xFF0F1419),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              _getLevelColor(currentLesson.level).withOpacity(0.3),
                              _getLevelColor(currentLesson.level).withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: _getLevelColor(currentLesson.level).withOpacity(0.5),
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          currentLesson.icon,
                          color: _getLevelColor(currentLesson.level),
                          size: 36,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentLesson.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    _getLevelColor(currentLesson.level),
                                    _getLevelColor(currentLesson.level).withOpacity(0.7),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                currentLesson.level.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Tabs
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2127),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: const Color(0xFF13B9FD),
                    indicatorWeight: 3,
                    labelColor: const Color(0xFF13B9FD),
                    unselectedLabelColor: Colors.white54,
                    labelStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    tabs: const [
                      Tab(
                        icon: Icon(Icons.book, size: 22),
                        text: 'Lý thuyết',
                      ),
                      Tab(
                        icon: Icon(Icons.code, size: 22),
                        text: 'Thực hành',
                      ),
                    ],
                  ),
                ),
                
                // Content
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildTheoryTab(currentLesson),
                      _buildPracticeTab(currentLesson),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTheoryTab(LessonModel lesson) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2127),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _getLevelColor(lesson.level).withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: _getLevelColor(lesson.level).withOpacity(0.1),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: SelectableText(
          lesson.content,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            height: 1.9,
            fontFamily: 'monospace',
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }

  Widget _buildPracticeTab(LessonModel lesson) {
    final exercise = lesson.exercise;
    final userAnswer = _userAnswers[_selectedLessonIndex] ?? '';
    final isCorrect = userAnswer.trim().toLowerCase() == 
                      exercise.correctAnswer.toLowerCase();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Question card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF1E2127),
                  const Color(0xFF252A31),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF13B9FD).withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0175C2).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.assignment,
                        color: Color(0xFF13B9FD),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Bài tập thực hành',
                      style: TextStyle(
                        color: Color(0xFF13B9FD),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  exercise.question,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 28),
          
          // Code editor
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1117),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF30363D),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF5F56),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFBD2E),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: Color(0xFF27C93F),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Icon(
                      Icons.blur_circular,
                      color: Color(0xFF0175C2),
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'main.dart',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  exercise.initialCode.replaceAll(
                    '___',
                    userAnswer.isEmpty ? '___' : userAnswer,
                  ),
                  style: const TextStyle(
                    color: Color(0xFF13B9FD),
                    fontSize: 17,
                    fontFamily: 'monospace',
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 28),
          
          // Input section
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2127),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF30363D),
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.edit,
                      color: Color(0xFF13B9FD),
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Điền đáp án vào chỗ trống (___):',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  onChanged: (value) {
                    setState(() {
                      _userAnswers[_selectedLessonIndex] = value;
                    });
                  },
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'monospace',
                  ),
                  decoration: InputDecoration(
                    hintText: 'Nhập đáp án của bạn...',
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.3),
                    ),
                    filled: true,
                    fillColor: const Color(0xFF0D1117),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF30363D),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF30363D),
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF13B9FD),
                        width: 2,
                      ),
                    ),
                    prefixIcon: const Icon(
                      Icons.code,
                      color: Color(0xFF13B9FD),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Hint button
                TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: const Color(0xFF1E2127),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        title: const Row(
                          children: [
                            Icon(
                              Icons.lightbulb,
                              color: Color(0xFFFFD700),
                              size: 28,
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Gợi ý',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        content: Text(
                          exercise.hint,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              'Đóng',
                              style: TextStyle(
                                color: Color(0xFF13B9FD),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.lightbulb_outline, size: 20),
                  label: const Text('Xem gợi ý'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFFFD700),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 28),
          
          // Check button
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: userAnswer.isEmpty
                    ? [Colors.grey, Colors.grey]
                    : [
                        const Color(0xFF0175C2),
                        const Color(0xFF13B9FD),
                      ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: userAnswer.isEmpty
                  ? []
                  : [
                      BoxShadow(
                        color: const Color(0xFF13B9FD).withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
            ),
            child: ElevatedButton(
              onPressed: userAnswer.isEmpty
                  ? null
                  : () {
                      if (isCorrect) {
                        _showResultDialog(true, exercise);
                      } else {
                        _showResultDialog(false, exercise);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, size: 26),
                  SizedBox(width: 12),
                  Text(
                    'Kiểm tra đáp án',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Result
          if (userAnswer.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 28),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isCorrect
                      ? [
                          const Color(0xFF00E676).withOpacity(0.1),
                          const Color(0xFF00E676).withOpacity(0.05),
                        ]
                      : [
                          const Color(0xFFFF5252).withOpacity(0.1),
                          const Color(0xFFFF5252).withOpacity(0.05),
                        ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isCorrect
                      ? const Color(0xFF00E676)
                      : const Color(0xFFFF5252),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isCorrect
                          ? const Color(0xFF00E676)
                          : const Color(0xFFFF5252),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isCorrect ? Icons.check : Icons.close,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      isCorrect
                          ? 'Xuất sắc! Bạn đã hoàn thành bài học này! 🎉'
                          : 'Chưa chính xác. Hãy thử lại hoặc xem gợi ý!',
                      style: TextStyle(
                        color: isCorrect
                            ? const Color(0xFF00E676)
                            : const Color(0xFFFF5252),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _showResultDialog(bool isCorrect, CodeExercise exercise) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E2127),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: isCorrect
                ? const Color(0xFF00E676)
                : const Color(0xFFFF5252),
            width: 2,
          ),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isCorrect
                    ? const Color(0xFF00E676).withOpacity(0.2)
                    : const Color(0xFFFF5252).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCorrect ? Icons.celebration : Icons.error_outline,
                color: isCorrect
                    ? const Color(0xFF00E676)
                    : const Color(0xFFFF5252),
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              isCorrect ? 'Chính xác!' : 'Chưa đúng',
              style: TextStyle(
                color: isCorrect
                    ? const Color(0xFF00E676)
                    : const Color(0xFFFF5252),
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isCorrect
                  ? 'Xuất sắc! Bạn đã nắm vững kiến thức bài học này.'
                  : 'Đáp án đúng là: ${exercise.correctAnswer}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                height: 1.5,
              ),
            ),
            if (!isCorrect) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D1117),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFFFD700).withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lightbulb,
                      color: Color(0xFFFFD700),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        exercise.hint,
                        style: const TextStyle(
                          color: Color(0xFFFFD700),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (isCorrect && _selectedLessonIndex < lessons.length - 1)
            TextButton.icon(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _selectedLessonIndex++;
                  _tabController.animateTo(0);
                });
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Bài tiếp theo'),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF13B9FD),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              isCorrect ? 'Hoàn thành' : 'Thử lại',
              style: const TextStyle(
                color: Color(0xFF13B9FD),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getLevelColor(String level) {
    switch (level) {
      case 'Cơ bản':
        return const Color(0xFF00E676);
      case 'Trung cấp':
        return const Color(0xFF13B9FD);
      case 'Nâng cao':
        return const Color(0xFFFF5252);
      default:
        return const Color(0xFF13B9FD);
    }
  }
}

class LessonModel {
  final String title;
  final String level;
  final IconData icon;
  final String content;
  final CodeExercise exercise;

  LessonModel({
    required this.title,
    required this.level,
    required this.icon,
    required this.content,
    required this.exercise,
  });
}

class CodeExercise {
  final String question;
  final String initialCode;
  final String correctAnswer;
  final String hint;

  CodeExercise({
    required this.question,
    required this.initialCode,
    required this.correctAnswer,
    required this.hint,
  });
}