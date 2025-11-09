import 'package:flutter/material.dart';

class FlutterLesson extends StatefulWidget {
  const FlutterLesson({Key? key}) : super(key: key);

  @override
  State<FlutterLesson> createState() => _FlutterLessonState();
}

class _FlutterLessonState extends State<FlutterLesson> with SingleTickerProviderStateMixin {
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
      title: 'Flutter là gì?',
      level: 'Cơ bản',
      icon: Icons.flutter_dash,
      content: '''
Flutter là UI toolkit của Google để xây dựng ứng dụng đa nền tảng từ một code base duy nhất.

🎯 Tại sao học Flutter?
• Một code base cho iOS, Android, Web, Desktop
• Hot Reload - Xem thay đổi ngay lập tức
• Performance gần như native
• Widget-based UI - Mọi thứ đều là widget
• Cộng đồng lớn và nhiều package

🚀 Flutter được dùng bởi:
• Google Ads, Google Pay
• Alibaba, eBay
• BMW, Toyota
• Nubank (ngân hàng lớn nhất Brazil)

💡 Hello World:
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Hello Flutter!'),
        ),
      ),
    );
  }
}
''',
      exercise: CodeExercise(
        question: 'Hàm để khởi chạy Flutter app?',
        initialCode: '''void main() {
  ___(MyApp());
}''',
        correctAnswer: 'runApp',
        hint: 'Hàm này mount root widget lên màn hình',
      ),
    ),
    LessonModel(
      title: 'Widgets cơ bản',
      level: 'Cơ bản',
      icon: Icons.widgets,
      content: '''
Trong Flutter, mọi thứ đều là Widget - từ text, button đến layout.

📦 Các Widget cơ bản:
• Text: Hiển thị văn bản
• Container: Box model với padding, margin, decoration
• Row/Column: Layout ngang/dọc
• Stack: Chồng widgets lên nhau
• Scaffold: Cấu trúc cơ bản của màn hình

💡 StatelessWidget vs StatefulWidget:
// StatelessWidget - Không thay đổi
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Static content');
  }
}

// StatefulWidget - Có state thay đổi
class Counter extends StatefulWidget {
  @override
  _CounterState createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  
  @override
  Widget build(BuildContext context) {
    return Text('Count: \$count');
  }
}

🎨 Container với decoration:
Container(
  padding: EdgeInsets.all(20),
  margin: EdgeInsets.symmetric(horizontal: 10),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 10,
        offset: Offset(0, 5),
      ),
    ],
  ),
  child: Text('Hello'),
)
''',
      exercise: CodeExercise(
        question: 'Widget để hiển thị văn bản:',
        initialCode: '''___(
  'Hello Flutter',
  style: TextStyle(fontSize: 20),
)''',
        correctAnswer: 'Text',
        hint: 'Widget cơ bản nhất để hiển thị chữ',
      ),
    ),
    LessonModel(
      title: 'Layout Widgets',
      level: 'Cơ bản',
      icon: Icons.view_column,
      content: '''
Layout widgets giúp sắp xếp các widget con.

📐 Row & Column:
// Row - Layout ngang
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Text('Left'),
    Text('Center'),
    Text('Right'),
  ],
)

// Column - Layout dọc
Column(
  mainAxisAlignment: MainAxisAlignment.start,
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    Text('Top'),
    Text('Middle'),
    Text('Bottom'),
  ],
)

🎯 Expanded & Flexible:
Row(
  children: [
    Expanded(
      flex: 2,
      child: Container(color: Colors.red),
    ),
    Expanded(
      flex: 1,
      child: Container(color: Colors.blue),
    ),
  ],
)

📚 Stack - Chồng widgets:
Stack(
  alignment: Alignment.center,
  children: [
    Container(
      width: 200,
      height: 200,
      color: Colors.blue,
    ),
    Text('On top'),
    Positioned(
      top: 10,
      right: 10,
      child: Icon(Icons.star),
    ),
  ],
)

🔲 Padding & Margin:
Padding(
  padding: EdgeInsets.all(16),
  child: Text('Padded'),
)

Container(
  margin: EdgeInsets.only(left: 20, top: 10),
  child: Text('With margin'),
)
''',
      exercise: CodeExercise(
        question: 'Widget để layout theo chiều dọc:',
        initialCode: '''___(
  children: [
    Text('Item 1'),
    Text('Item 2'),
  ],
)''',
        correctAnswer: 'Column',
        hint: 'Layout widget sắp xếp các con theo chiều dọc',
      ),
    ),
    LessonModel(
      title: 'Material Design',
      level: 'Cơ bản',
      icon: Icons.design_services,
      content: '''
Flutter tích hợp sẵn Material Design của Google.

🎨 Scaffold - Cấu trúc màn hình:
Scaffold(
  appBar: AppBar(
    title: Text('My App'),
    actions: [
      IconButton(
        icon: Icon(Icons.search),
        onPressed: () {},
      ),
    ],
  ),
  body: Center(
    child: Text('Content'),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: Icon(Icons.add),
  ),
  drawer: Drawer(
    child: ListView(
      children: [
        DrawerHeader(
          child: Text('Menu'),
        ),
        ListTile(
          title: Text('Home'),
          leading: Icon(Icons.home),
        ),
      ],
    ),
  ),
)

🔘 Buttons:
// ElevatedButton
ElevatedButton(
  onPressed: () {},
  child: Text('Elevated'),
)

// TextButton
TextButton(
  onPressed: () {},
  child: Text('Text Button'),
)

// IconButton
IconButton(
  icon: Icon(Icons.favorite),
  onPressed: () {},
)

📝 TextField:
TextField(
  decoration: InputDecoration(
    labelText: 'Username',
    hintText: 'Enter your name',
    prefixIcon: Icon(Icons.person),
    border: OutlineInputBorder(),
  ),
  onChanged: (value) {
    print(value);
  },
)
''',
      exercise: CodeExercise(
        question: 'Widget cung cấp cấu trúc cơ bản của màn hình:',
        initialCode: '''___(
  appBar: AppBar(title: Text('Home')),
  body: Center(child: Text('Content')),
)''',
        correctAnswer: 'Scaffold',
        hint: 'Widget Material Design cơ bản nhất',
      ),
    ),

    // TRUNG CẤP
    LessonModel(
      title: 'State Management',
      level: 'Trung cấp',
      icon: Icons.storage,
      content: '''
Quản lý state là trọng tâm của Flutter apps.

🔄 setState() - Cách cơ bản nhất:
class Counter extends StatefulWidget {
  @override
  _CounterState createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _count = 0;
  
  void _increment() {
    setState(() {
      _count++;  // Update UI
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: \$_count'),
        ElevatedButton(
          onPressed: _increment,
          child: Text('Increment'),
        ),
      ],
    );
  }
}

🎯 InheritedWidget - Share state:
class MyInheritedWidget extends InheritedWidget {
  final int data;
  
  MyInheritedWidget({
    required this.data,
    required Widget child,
  }) : super(child: child);
  
  static MyInheritedWidget? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>();
  }
  
  @override
  bool updateShouldNotify(MyInheritedWidget old) {
    return data != old.data;
  }
}

📦 Provider Pattern:
// Sử dụng package provider
class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;
  
  void increment() {
    _count++;
    notifyListeners();
  }
}

// Trong widget
Consumer<CounterModel>(
  builder: (context, counter, child) {
    return Text('\${counter.count}');
  },
)
''',
      exercise: CodeExercise(
        question: 'Method để update UI trong StatefulWidget:',
        initialCode: '''void _updateCounter() {
  ___((){
    _count++;
  });
}''',
        correctAnswer: 'setState',
        hint: 'Method để rebuild widget với state mới',
      ),
    ),
    LessonModel(
      title: 'Navigation & Routes',
      level: 'Trung cấp',
      icon: Icons.navigation,
      content: '''
Navigation giúp di chuyển giữa các màn hình.

🗺️ Basic Navigation:
// Push màn hình mới
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SecondScreen(),
  ),
);

// Pop về màn hình trước
Navigator.pop(context);

// Push với data
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(id: 123),
  ),
);

// Pop với kết quả
Navigator.pop(context, 'Result data');

🎯 Named Routes:
// Định nghĩa routes
MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => HomeScreen(),
    '/profile': (context) => ProfileScreen(),
    '/settings': (context) => SettingsScreen(),
  },
)

// Sử dụng
Navigator.pushNamed(context, '/profile');
Navigator.pushReplacementNamed(context, '/home');

📤 Passing Arguments:
// Push với arguments
Navigator.pushNamed(
  context,
  '/detail',
  arguments: {'id': 123, 'title': 'Item'},
);

// Nhận arguments
final args = ModalRoute.of(context)!.settings.arguments as Map;

🔙 Navigation Actions:
// Replace current screen
Navigator.pushReplacement(context, route);

// Clear stack và push
Navigator.pushAndRemoveUntil(
  context,
  route,
  (route) => false,
);

// Pop until condition
Navigator.popUntil(context, ModalRoute.withName('/'));
''',
      exercise: CodeExercise(
        question: 'Class để điều hướng giữa màn hình:',
        initialCode: '''___.push(
  context,
  MaterialPageRoute(builder: (context) => NewScreen()),
);''',
        correctAnswer: 'Navigator',
        hint: 'Class quản lý stack của các routes',
      ),
    ),
    LessonModel(
      title: 'ListView & GridView',
      level: 'Trung cấp',
      icon: Icons.list,
      content: '''
Hiển thị danh sách scrollable với ListView và GridView.

📜 ListView:
// ListView với children cố định
ListView(
  children: [
    ListTile(
      leading: Icon(Icons.person),
      title: Text('John'),
      subtitle: Text('Developer'),
    ),
    ListTile(
      leading: Icon(Icons.person),
      title: Text('Alice'),
      subtitle: Text('Designer'),
    ),
  ],
)

// ListView.builder - Tối ưu cho list dài
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text(items[index]),
    );
  },
)

// ListView.separated - Với divider
ListView.separated(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(title: Text(items[index]));
  },
  separatorBuilder: (context, index) {
    return Divider();
  },
)

🎨 GridView:
// GridView với số cột cố định
GridView.count(
  crossAxisCount: 2,
  children: List.generate(100, (index) {
    return Card(
      child: Center(
        child: Text('Item \$index'),
      ),
    );
  }),
)

// GridView.builder
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
  ),
  itemCount: items.length,
  itemBuilder: (context, index) {
    return Card(child: Center(child: Text(items[index])));
  },
)
''',
      exercise: CodeExercise(
        question: 'Widget để tạo list scrollable hiệu quả:',
        initialCode: '''___.builder(
  itemCount: 100,
  itemBuilder: (context, index) {
    return Text('Item \$index');
  },
)''',
        correctAnswer: 'ListView',
        hint: 'Widget tối ưu cho list dài với lazy loading',
      ),
    ),
    LessonModel(
      title: 'Forms & Validation',
      level: 'Trung cấp',
      icon: Icons.edit_note,
      content: '''
Xử lý forms và validation trong Flutter.

📝 Form Widget:
final _formKey = GlobalKey<FormState>();

Form(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(
        decoration: InputDecoration(
          labelText: 'Email',
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter email';
          }
          if (!value.contains('@')) {
            return 'Please enter valid email';
          }
          return null;
        },
      ),
      TextFormField(
        decoration: InputDecoration(
          labelText: 'Password',
        ),
        obscureText: true,
        validator: (value) {
          if (value == null || value.length < 6) {
            return 'Password must be at least 6 characters';
          }
          return null;
        },
      ),
      ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Form valid
            print('Form is valid');
          }
        },
        child: Text('Submit'),
      ),
    ],
  ),
)

🎯 TextEditingController:
final _controller = TextEditingController();

@override
void dispose() {
  _controller.dispose();
  super.dispose();
}

TextField(
  controller: _controller,
  onChanged: (value) {
    print(value);
  },
)

// Lấy giá trị
String text = _controller.text;

// Set giá trị
_controller.text = 'New text';

💡 FocusNode:
final _focusNode = FocusNode();

TextField(
  focusNode: _focusNode,
)

// Request focus
_focusNode.requestFocus();

// Unfocus
_focusNode.unfocus();
''',
      exercise: CodeExercise(
        question: 'Widget chứa các TextFormField với validation:',
        initialCode: '''___(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(...),
    ],
  ),
)''',
        correctAnswer: 'Form',
        hint: 'Widget wrap các form fields và quản lý validation',
      ),
    ),

    // NÂNG CAO
    LessonModel(
      title: 'Animations',
      level: 'Nâng cao',
      icon: Icons.animation,
      content: '''
Tạo animations mượt mà trong Flutter.

🎬 AnimationController:
class _MyWidgetState extends State<MyWidget> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    
    _animation = Tween<double>(
      begin: 0,
      end: 300,
    ).animate(_controller);
    
    _controller.forward();
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: _animation.value,
          height: _animation.value,
          color: Colors.blue,
        );
      },
    );
  }
}

🎯 Implicit Animations:
// AnimatedContainer
AnimatedContainer(
  duration: Duration(seconds: 1),
  width: _isExpanded ? 200 : 100,
  height: _isExpanded ? 200 : 100,
  color: _isExpanded ? Colors.blue : Colors.red,
  curve: Curves.easeInOut,
)

// AnimatedOpacity
AnimatedOpacity(
  opacity: _isVisible ? 1.0 : 0.0,
  duration: Duration(milliseconds: 500),
  child: Text('Fade in/out'),
)

🔄 Hero Animation:
// Screen 1
Hero(
  tag: 'hero-image',
  child: Image.network(url),
)

// Screen 2
Hero(
  tag: 'hero-image',
  child: Image.network(url),
)

💫 Custom Animations:
Animation<Color?> colorAnimation = ColorTween(
  begin: Colors.red,
  end: Colors.blue,
).animate(_controller);

Animation<double> rotationAnimation = Tween<double>(
  begin: 0,
  end: 2 * 3.14159,
).animate(CurvedAnimation(
  parent: _controller,
  curve: Curves.elasticOut,
));
''',
      exercise: CodeExercise(
        question: 'Class điều khiển animations:',
        initialCode: '''late ___Controller _controller;

_controller = ___Controller(
  duration: Duration(seconds: 2),
  vsync: this,
);''',
        correctAnswer: 'Animation',
        hint: 'Controller để quản lý timeline của animation',
      ),
    ),
    LessonModel(
      title: 'API & HTTP Requests',
      level: 'Nâng cao',
      icon: Icons.cloud_download,
      content: '''
Gọi API và xử lý HTTP requests trong Flutter.

🌐 HTTP Package:
import 'package:http/http.dart' as http;
import 'dart:convert';

// GET request
Future<List<User>> fetchUsers() async {
  final response = await http.get(
    Uri.parse('https://api.example.com/users'),
  );
  
  if (response.statusCode == 200) {
    List<dynamic> jsonData = json.decode(response.body);
    return jsonData.map((json) => User.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load users');
  }
}

// POST request
Future<User> createUser(String name, String email) async {
  final response = await http.post(
    Uri.parse('https://api.example.com/users'),
    headers: {'Content-Type': 'application/json'},
    body: json.encode({
      'name': name,
      'email': email,
    }),
  );
  
  if (response.statusCode == 201) {
    return User.fromJson(json.decode(response.body));
  } else {
    throw Exception('Failed to create user');
  }
}

📦 Model Class:
class User {
  final int id;
  final String name;
  final String email;
  
  User({
    required this.id,
    required this.name,
    required this.email,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}

🎯 FutureBuilder:
FutureBuilder<List<User>>(
  future: fetchUsers(),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return ListView.builder(
        itemCount: snapshot.data!.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(snapshot.data![index].name),
          );
        },
      );
    } else if (snapshot.hasError) {
      return Text('Error: \${snapshot.error}');
    }
    return CircularProgressIndicator();
  },
)
''',
      exercise: CodeExercise(
        question: 'Package để thực hiện HTTP requests:',
        initialCode: '''import 'package:___/http.dart' as http;

final response = await http.get(Uri.parse(url));''',
        correctAnswer: 'http',
        hint: 'Package phổ biến nhất cho HTTP trong Flutter',
      ),
    ),
    LessonModel(
      title: 'Local Storage',
      level: 'Nâng cao',
      icon: Icons.storage,
      content: '''
Lưu trữ dữ liệu local trong Flutter.

💾 SharedPreferences - Key-Value:
import 'package:shared_preferences/shared_preferences.dart';

// Lưu dữ liệu
Future<void> saveData() async {
  final prefs = await SharedPreferences.getInstance();
  
  await prefs.setString('username', 'John');
  await prefs.setInt('age', 25);
  await prefs.setBool('isLoggedIn', true);
  await prefs.setStringList('tags', ['flutter', 'dart']);
}

// Đọc dữ liệu
Future<void> loadData() async {
  final prefs = await SharedPreferences.getInstance();
  
  String? username = prefs.getString('username');
  int? age = prefs.getInt('age');
  bool? isLoggedIn = prefs.getBool('isLoggedIn');
  List<String>? tags = prefs.getStringList('tags');
}

// Xóa dữ liệu
await prefs.remove('username');
await prefs.clear(); // Xóa tất cả

📁 Path Provider - File System:
import 'package:path_provider/path_provider.dart';
import 'dart:io';

Future<String> get _localPath async {
  final directory = await getApplicationDocumentsDirectory();
  return directory.path;
}

Future<File> get _localFile async {
  final path = await _localPath;
  return File('\$path/data.txt');
}

Future<File> writeData(String data) async {
  final file = await _localFile;
  return file.writeAsString(data);
}

Future<String> readData() async {
  final file = await _localFile;
  return await file.readAsString();
}
''',
      exercise: CodeExercise(
        question: 'Package để lưu key-value đơn giản:',
        initialCode: '''import 'package:___/shared_preferences.dart';

final prefs = await SharedPreferences.getInstance();''',
        correctAnswer: 'shared_preferences',
        hint: 'Package phổ biến cho key-value storage',
      ),
    ),
    LessonModel(
      title: 'Custom Widgets',
      level: 'Nâng cao',
      icon: Icons.layers,
      content: '''
Tạo custom widgets tái sử dụng.

🎨 Stateless Custom Widget:
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  
  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.color = Colors.blue,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// Sử dụng
CustomButton(
  text: 'Click me',
  onPressed: () {},
  color: Colors.green,
)

🔧 Stateful Custom Widget:
class AnimatedCard extends StatefulWidget {
  final Widget child;
  final Duration duration;
  
  const AnimatedCard({
    Key? key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
  }) : super(key: key);
  
  @override
  _AnimatedCardState createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  bool _isHovered = false;
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: widget.duration,
        transform: Matrix4.identity()
          ..scale(_isHovered ? 1.05 : 1.0),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                _isHovered ? 0.3 : 0.1
              ),
              blurRadius: _isHovered ? 20 : 10,
            ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
}

💡 Best Practices:
• Tạo widget nhỏ, tái sử dụng
• Sử dụng const constructors khi có thể
• Truyền callbacks thay vì logic phức tạp
• Document code với comments
''',
      exercise: CodeExercise(
        question: 'Để tạo widget không có state:',
        initialCode: '''class MyWidget extends ___ {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}''',
        correctAnswer: 'StatelessWidget',
        hint: 'Base class cho widget không thay đổi',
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
                color: const Color(0xFF027DFD),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.flutter_dash, size: 24),
            ),
            const SizedBox(width: 12),
            const Text(
              'Học Flutter',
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
                  const Color(0xFF027DFD),
                  const Color(0xFF0553B1),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF027DFD).withOpacity(0.3),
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
                        const Color(0xFF027DFD).withOpacity(0.3),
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
                          color: const Color(0xFF027DFD).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.menu_book,
                          color: Color(0xFF027DFD),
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
                                    const Color(0xFF027DFD).withOpacity(0.2),
                                    const Color(0xFF0553B1).withOpacity(0.1),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF027DFD)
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
                                  ? const Color(0xFF027DFD)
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
                    indicatorColor: const Color(0xFF027DFD),
                    indicatorWeight: 3,
                    labelColor: const Color(0xFF027DFD),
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
                color: const Color(0xFF027DFD).withOpacity(0.3),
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
                        color: const Color(0xFF027DFD).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.assignment,
                        color: Color(0xFF027DFD),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Bài tập thực hành',
                      style: TextStyle(
                        color: Color(0xFF027DFD),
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
                      Icons.flutter_dash,
                      color: Color(0xFF027DFD),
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
                    color: Color(0xFF027DFD),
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
                      color: Color(0xFF027DFD),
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
                        color: Color(0xFF027DFD),
                        width: 2,
                      ),
                    ),
                    prefixIcon: const Icon(
                      Icons.code,
                      color: Color(0xFF027DFD),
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
                                color: Color(0xFF027DFD),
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
                        const Color(0xFF027DFD),
                        const Color(0xFF0553B1),
                      ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: userAnswer.isEmpty
                  ? []
                  : [
                      BoxShadow(
                        color: const Color(0xFF027DFD).withOpacity(0.4),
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
                foregroundColor: const Color(0xFF027DFD),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              isCorrect ? 'Hoàn thành' : 'Thử lại',
              style: const TextStyle(
                color: Color(0xFF027DFD),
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
        return const Color(0xFF027DFD);
      case 'Nâng cao':
        return const Color(0xFFFF5252);
      default:
        return const Color(0xFF027DFD);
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