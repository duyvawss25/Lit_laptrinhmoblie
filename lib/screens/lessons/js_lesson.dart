import 'package:flutter/material.dart';

class JsLesson extends StatefulWidget {
  const JsLesson({Key? key}) : super(key: key);

  @override
  State<JsLesson> createState() => _JsLessonState();
}

class _JsLessonState extends State<JsLesson> with SingleTickerProviderStateMixin {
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
      title: 'JavaScript là gì?',
      level: 'Cơ bản',
      icon: Icons.code,
      content: '''
JavaScript là ngôn ngữ lập trình phổ biến nhất thế giới, chạy trên mọi trình duyệt web.

🎯 Tại sao học JavaScript?
• Ngôn ngữ của Web - chạy trên mọi trình duyệt
• Full-stack: Frontend & Backend (Node.js)
• Cộng đồng khổng lồ với hàng triệu thư viện
• React, Vue, Angular đều dùng JavaScript
• Mobile Apps (React Native), Desktop (Electron)

🚀 Ứng dụng:
• Tạo trang web tương tác
• Game trình duyệt
• Ứng dụng Mobile & Desktop
• Backend Server (Node.js)
• AI & Machine Learning (TensorFlow.js)

💡 Hello World:
console.log('Hello, JavaScript!');

// Hiển thị popup
alert('Welcome!');

// Thay đổi nội dung HTML
document.getElementById('demo').innerHTML = 'Hello JS!';
''',
      exercise: CodeExercise(
        question: 'In ra console câu "Hello World":',
        initialCode: '''console.___(  'Hello World');''',
        correctAnswer: 'log',
        hint: 'Method để in ra console trong JavaScript',
      ),
    ),
    LessonModel(
      title: 'Variables & Data Types',
      level: 'Cơ bản',
      icon: Icons.data_object,
      content: '''
JavaScript có nhiều cách khai báo biến và kiểu dữ liệu linh hoạt.

📦 Khai báo biến:
let age = 25;           // Có thể thay đổi
const PI = 3.14;        // Không thay đổi (khuyến khích)
var name = 'John';      // Cách cũ (tránh dùng)

🔢 Primitive Types:
let number = 42;           // Number
let text = "Hello";        // String
let isActive = true;       // Boolean
let empty = null;          // Null
let notDefined;            // Undefined
let id = Symbol('id');     // Symbol
let bigNum = 123n;         // BigInt

📦 Reference Types:
let person = { name: 'John', age: 25 };  // Object
let colors = ['red', 'blue', 'green'];   // Array
function greet() { return 'Hi'; }        // Function

💡 Kiểm tra kiểu:
typeof 42;              // "number"
typeof "hello";         // "string"
typeof true;            // "boolean"
typeof undefined;       // "undefined"
typeof null;            // "object" (bug lịch sử)
Array.isArray([1,2]);   // true
''',
      exercise: CodeExercise(
        question: 'Khai báo biến không thể thay đổi:',
        initialCode: '''___ maxScore = 100;
// maxScore = 200; // Error!''',
        correctAnswer: 'const',
        hint: 'Từ khóa cho hằng số trong ES6',
      ),
    ),
    LessonModel(
      title: 'Strings & Template Literals',
      level: 'Cơ bản',
      icon: Icons.text_fields,
      content: '''
Strings trong JavaScript rất mạnh mẽ với Template Literals.

📝 Khai báo String:
let single = 'Hello';
let double = "World";
let backtick = `Template Literal`;

✨ Template Literals (ES6):
let name = 'John';
let age = 25;
let greeting = `Hello, my name is \${name} and I'm \${age} years old`;
// Hello, my name is John and I'm 25 years old

// Multiline strings
let html = `
  <div>
    <h1>Title</h1>
    <p>Content</p>
  </div>
`;

🔧 String Methods:
let text = 'Hello World';
text.length                    // 11
text.toLowerCase()             // 'hello world'
text.toUpperCase()             // 'HELLO WORLD'
text.includes('World')         // true
text.startsWith('Hello')       // true
text.endsWith('World')         // true
text.indexOf('o')              // 4
text.slice(0, 5)               // 'Hello'
text.split(' ')                // ['Hello', 'World']
text.replace('World', 'JS')    // 'Hello JS'
text.trim()                    // Xóa khoảng trắng
text.repeat(3)                 // Lặp lại 3 lần
''',
      exercise: CodeExercise(
        question: 'Chèn biến vào Template Literal:',
        initialCode: r'''let name = 'Alice';
let msg = `Hello, $___name___`;
console.log(msg); // Hello, Alice''',
        correctAnswer: '{',
        hint: 'Ký hiệu bắt đầu expression trong template literal',
      ),
    ),
    LessonModel(
      title: 'Arrays & Objects',
      level: 'Cơ bản',
      icon: Icons.dataset,
      content: '''
Arrays và Objects là 2 cấu trúc dữ liệu quan trọng nhất.

📋 Arrays:
let fruits = ['apple', 'banana', 'orange'];
let mixed = [1, 'two', true, null];

// Truy cập
fruits[0];              // 'apple'
fruits.length;          // 3

// Thêm/Xóa
fruits.push('grape');   // Thêm cuối
fruits.pop();           // Xóa cuối
fruits.unshift('kiwi'); // Thêm đầu
fruits.shift();         // Xóa đầu

// Methods
fruits.includes('apple');      // true
fruits.indexOf('banana');      // 1
fruits.join(', ');            // 'apple, banana, orange'
fruits.slice(0, 2);           // ['apple', 'banana']
fruits.reverse();             // Đảo ngược
fruits.sort();                // Sắp xếp

📦 Objects:
let person = {
  name: 'John',
  age: 25,
  city: 'NYC',
  greet: function() {
    return `Hi, I'm \${this.name}`;
  }
};

// Truy cập
person.name;              // 'John'
person['age'];            // 25
person.greet();           // 'Hi, I'm John'

// Thêm/Sửa/Xóa
person.email = 'john@mail.com';  // Thêm
person.age = 26;                 // Sửa
delete person.city;              // Xóa
''',
      exercise: CodeExercise(
        question: 'Thêm phần tử vào cuối array:',
        initialCode: '''let numbers = [1, 2, 3];
numbers.___(4);
// numbers = [1, 2, 3, 4]''',
        correctAnswer: 'push',
        hint: 'Method để thêm phần tử vào cuối mảng',
      ),
    ),

    // TRUNG CẤP
    LessonModel(
      title: 'Functions',
      level: 'Trung cấp',
      icon: Icons.functions,
      content: '''
Functions là building blocks của JavaScript.

🔧 Function Declaration:
function greet(name) {
  return `Hello, \${name}!`;
}
greet('John');  // 'Hello, John!'

📝 Function Expression:
const multiply = function(a, b) {
  return a * b;
};

➡️ Arrow Functions (ES6):
const add = (a, b) => a + b;
const square = x => x * x;
const greet = () => 'Hello';

// Với nhiều dòng
const calculate = (x, y) => {
  let sum = x + y;
  return sum * 2;
};

🎯 Default Parameters:
function power(base, exponent = 2) {
  return Math.pow(base, exponent);
}
power(5);     // 25
power(5, 3);  // 125

🌟 Rest Parameters:
function sum(...numbers) {
  return numbers.reduce((total, n) => total + n, 0);
}
sum(1, 2, 3, 4);  // 10

💡 Callback Functions:
function processData(data, callback) {
  let result = data * 2;
  callback(result);
}
processData(5, (result) => console.log(result)); // 10
''',
      exercise: CodeExercise(
        question: 'Tạo arrow function trả về tổng 2 số:',
        initialCode: '''const add = (a, b) ___ a + b;
console.log(add(2, 3)); // 5''',
        correctAnswer: '=>',
        hint: 'Ký hiệu của arrow function',
      ),
    ),
    LessonModel(
      title: 'Array Methods',
      level: 'Trung cấp',
      icon: Icons.format_list_bulleted,
      content: '''
Array methods mạnh mẽ giúp xử lý dữ liệu hiệu quả.

🔄 map() - Biến đổi mỗi phần tử:
let numbers = [1, 2, 3, 4];
let doubled = numbers.map(n => n * 2);
// [2, 4, 6, 8]

🔍 filter() - Lọc phần tử:
let ages = [12, 18, 25, 16, 30];
let adults = ages.filter(age => age >= 18);
// [18, 25, 30]

🎯 find() - Tìm phần tử đầu tiên:
let users = [{id: 1, name: 'John'}, {id: 2, name: 'Alice'}];
let user = users.find(u => u.id === 2);
// {id: 2, name: 'Alice'}

✅ some() & every():
let numbers = [1, 2, 3, 4];
numbers.some(n => n > 3);    // true (có ít nhất 1)
numbers.every(n => n > 0);   // true (tất cả)

➕ reduce() - Tính toán tích lũy:
let numbers = [1, 2, 3, 4];
let sum = numbers.reduce((total, n) => total + n, 0);
// 10

🔗 Kết hợp methods:
let products = [
  {name: 'iPhone', price: 999, inStock: true},
  {name: 'iPad', price: 799, inStock: false},
  {name: 'MacBook', price: 1299, inStock: true}
];

let total = products
  .filter(p => p.inStock)
  .map(p => p.price)
  .reduce((sum, price) => sum + price, 0);
// 2298
''',
      exercise: CodeExercise(
        question: 'Lọc các số chẵn từ mảng:',
        initialCode: '''let nums = [1, 2, 3, 4, 5, 6];
let evens = nums.___(n => n % 2 === 0);
// [2, 4, 6]''',
        correctAnswer: 'filter',
        hint: 'Method để lọc các phần tử thỏa điều kiện',
      ),
    ),
    LessonModel(
      title: 'DOM Manipulation',
      level: 'Trung cấp',
      icon: Icons.web,
      content: '''
DOM (Document Object Model) - tương tác với HTML.

🔍 Selecting Elements:
// Theo ID
let element = document.getElementById('myId');

// Theo class
let elements = document.getElementsByClassName('myClass');

// Theo tag
let divs = document.getElementsByTagName('div');

// Query selectors (khuyến khích)
let element = document.querySelector('.myClass');
let all = document.querySelectorAll('.items');

✏️ Manipulating Content:
element.innerHTML = '<h1>New HTML</h1>';
element.textContent = 'Plain text';
element.innerText = 'Visible text';

🎨 Styling:
element.style.color = 'blue';
element.style.backgroundColor = 'yellow';
element.style.fontSize = '20px';

// Thêm/Xóa class
element.classList.add('active');
element.classList.remove('hidden');
element.classList.toggle('show');
element.classList.contains('active'); // true

➕ Creating & Adding Elements:
let newDiv = document.createElement('div');
newDiv.textContent = 'Hello';
newDiv.classList.add('box');
document.body.appendChild(newDiv);

// Xóa element
element.remove();

📍 Attributes:
element.getAttribute('src');
element.setAttribute('src', 'image.jpg');
element.removeAttribute('disabled');
''',
      exercise: CodeExercise(
        question: 'Chọn element theo ID:',
        initialCode: '''let btn = document.___('submitBtn');
btn.textContent = 'Click Me';''',
        correctAnswer: 'getElementById',
        hint: 'Method để lấy element theo ID',
      ),
    ),
    LessonModel(
      title: 'Events',
      level: 'Trung cấp',
      icon: Icons.touch_app,
      content: '''
Events giúp trang web tương tác với người dùng.

👆 Adding Event Listeners:
let button = document.querySelector('#myBtn');

button.addEventListener('click', function() {
  alert('Button clicked!');
});

// Arrow function
button.addEventListener('click', () => {
  console.log('Clicked!');
});

// Event object
button.addEventListener('click', (event) => {
  console.log(event.target);    // Element được click
  console.log(event.type);      // 'click'
  event.preventDefault();        // Ngăn hành động mặc định
});

🎯 Common Events:
// Mouse events
element.addEventListener('click', handler);
element.addEventListener('dblclick', handler);
element.addEventListener('mouseenter', handler);
element.addEventListener('mouseleave', handler);

// Keyboard events
input.addEventListener('keydown', handler);
input.addEventListener('keyup', handler);
input.addEventListener('keypress', handler);

// Form events
form.addEventListener('submit', (e) => {
  e.preventDefault();
  // Xử lý form
});
input.addEventListener('change', handler);
input.addEventListener('input', handler);
input.addEventListener('focus', handler);
input.addEventListener('blur', handler);

🔄 Remove Event Listener:
function handleClick() {
  console.log('Clicked');
}
button.addEventListener('click', handleClick);
button.removeEventListener('click', handleClick);
''',
      exercise: CodeExercise(
        question: 'Thêm event listener cho sự kiện click:',
        initialCode: '''let btn = document.querySelector('#btn');
btn.___('click', () => {
  alert('Hello!');
});''',
        correctAnswer: 'addEventListener',
        hint: 'Method để lắng nghe events',
      ),
    ),

    // NÂNG CAO
    LessonModel(
      title: 'Async JavaScript',
      level: 'Nâng cao',
      icon: Icons.schedule,
      content: '''
Xử lý bất đồng bộ với Callbacks, Promises và Async/Await.

⏱️ Callbacks:
setTimeout(() => {
  console.log('After 2 seconds');
}, 2000);

function fetchData(callback) {
  setTimeout(() => {
    callback('Data loaded');
  }, 1000);
}
fetchData((data) => console.log(data));

🎁 Promises:
let promise = new Promise((resolve, reject) => {
  setTimeout(() => {
    let success = true;
    if (success) {
      resolve('Success!');
    } else {
      reject('Error!');
    }
  }, 1000);
});

promise
  .then(result => console.log(result))
  .catch(error => console.error(error))
  .finally(() => console.log('Done'));

🌟 Async/Await (ES8):
async function loadData() {
  try {
    let response = await fetch('api/data');
    let data = await response.json();
    console.log(data);
  } catch (error) {
    console.error('Error:', error);
  }
}

// Arrow async function
const getData = async () => {
  let data = await fetchData();
  return data;
};

🔄 Promise.all():
let [users, posts, comments] = await Promise.all([
  fetch('api/users'),
  fetch('api/posts'),
  fetch('api/comments')
]);
''',
      exercise: CodeExercise(
        question: 'Tạo async function:',
        initialCode: '''___ function loadUser() {
  let user = await fetchUser();
  return user;
}''',
        correctAnswer: 'async',
        hint: 'Từ khóa để tạo async function',
      ),
    ),
    LessonModel(
      title: 'ES6+ Features',
      level: 'Nâng cao',
      icon: Icons.auto_awesome,
      content: '''
Các tính năng hiện đại của JavaScript.

📦 Destructuring:
// Array destructuring
let [a, b, c] = [1, 2, 3];
let [first, ...rest] = [1, 2, 3, 4];  // rest = [2,3,4]

// Object destructuring
let person = {name: 'John', age: 25, city: 'NYC'};
let {name, age} = person;

// Với default values
let {name, country = 'USA'} = person;

🔄 Spread Operator:
// Arrays
let arr1 = [1, 2, 3];
let arr2 = [...arr1, 4, 5];  // [1,2,3,4,5]
let combined = [...arr1, ...arr2];

// Objects
let obj1 = {a: 1, b: 2};
let obj2 = {...obj1, c: 3};  // {a:1, b:2, c:3}

// Function arguments
function sum(...nums) {
  return nums.reduce((a, b) => a + b);
}

💡 Optional Chaining (ES2020):
let user = {
  name: 'John',
  address: {
    city: 'NYC'
  }
};
console.log(user?.address?.city);     // 'NYC'
console.log(user?.phone?.number);     // undefined

🎯 Nullish Coalescing (ES2020):
let value = null ?? 'default';        // 'default'
let value = 0 ?? 'default';           // 0
let value = '' ?? 'default';          // ''

📝 Shorthand Properties:
let name = 'John';
let age = 25;
let person = {name, age};  // {name: 'John', age: 25}

// Method shorthand
let obj = {
  greet() {
    return 'Hello';
  }
};
''',
      exercise: CodeExercise(
        question: 'Destructure object để lấy name:',
        initialCode: '''let person = {name: 'John', age: 25};
let {___} = person;
console.log(name); // John''',
        correctAnswer: 'name',
        hint: 'Tên property cần lấy ra từ object',
      ),
    ),
    LessonModel(
      title: 'Classes & OOP',
      level: 'Nâng cao',
      icon: Icons.account_tree,
      content: '''
OOP trong JavaScript với ES6 Classes.

🏗️ Class Declaration:
class Person {
  constructor(name, age) {
    this.name = name;
    this.age = age;
  }
  
  greet() {
    return `Hi, I'm \${this.name}`;
  }
  
  get birthYear() {
    return new Date().getFullYear() - this.age;
  }
  
  set updateAge(newAge) {
    if (newAge > 0) this.age = newAge;
  }
  
  static species() {
    return 'Homo Sapiens';
  }
}

let john = new Person('John', 25);
john.greet();              // "Hi, I'm John"
john.birthYear;            // 1999
john.updateAge = 26;       // Setter
Person.species();          // Static method

👨‍👦 Inheritance:
class Student extends Person {
  constructor(name, age, grade) {
    super(name, age);  // Gọi constructor cha
    this.grade = grade;
  }
  
  study() {
    return `\${this.name} is studying`;
  }
  
  // Override method
  greet() {
    return `\${super.greet()}, I'm a student`;
  }
}

let alice = new Student('Alice', 20, 'A');
alice.greet();   // "Hi, I'm Alice, I'm a student"
alice.study();   // "Alice is studying"

🔒 Private Fields (ES2022):
class BankAccount {
  #balance = 0;  // Private field
  
  deposit(amount) {
    this.#balance += amount;
  }
  
  getBalance() {
    return this.#balance;
  }
}
''',
      exercise: CodeExercise(
        question: 'Tạo instance của class:',
        initialCode: '''class Car {
  constructor(brand) {
    this.brand = brand;
  }
}
let myCar = ___ Car('Toyota');''',
        correctAnswer: 'new',
        hint: 'Từ khóa để tạo object từ class',
      ),
    ),
    LessonModel(
      title: 'Modules',
      level: 'Nâng cao',
      icon: Icons.widgets,
      content: '''
Modules giúp tổ chức code thành các file riêng biệt.

📤 Export:
// math.js
export const PI = 3.14;

export function add(a, b) {
  return a + b;
}

export function multiply(a, b) {
  return a * b;
}

// Default export
export default function calculate(x, y) {
  return x + y;
}

// Export all at once
function subtract(a, b) { return a - b; }
function divide(a, b) { return a / b; }
export {subtract, divide};

📥 Import:
// app.js
import calculate from './math.js';  // Default import
import {add, multiply, PI} from './math.js';  // Named imports
import {subtract as sub} from './math.js';    // Rename
import * as MathUtils from './math.js';       // Import all

// Usage
calculate(5, 3);
add(2, 3);
MathUtils.multiply(4, 5);
console.log(PI);

💡 Dynamic Import:
async function loadModule() {
  let module = await import('./module.js');
  module.doSomething();
}

// Conditional loading
if (condition) {
  import('./heavy-module.js')
    .then(module => module.init());
}

📦 Re-exporting:
// index.js
export {add, multiply} from './math.js';
export {fetchData} from './api.js';
export * from './utils.js';
''',
      exercise: CodeExercise(
        question: 'Export function từ module:',
        initialCode: '''___ function greet(name) {
  return `Hello, \${name}`;
}''',
        correctAnswer: 'export',
        hint: 'Từ khóa để export từ module',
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
                color: const Color(0xFFF7DF1E),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'JS',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Học JavaScript',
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
              color: const Color(0xFFF7DF1E),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFF7DF1E).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.emoji_events, color: Colors.black, size: 20),
                const SizedBox(width: 6),
                Text(
                  '${_userAnswers.length}/${lessons.length}',
                  style: const TextStyle(
                    color: Colors.black,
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
                        const Color(0xFFF7DF1E).withOpacity(0.3),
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
                          color: const Color(0xFFF7DF1E).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.menu_book,
                          color: Color(0xFFF7DF1E),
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
                                    const Color(0xFFF7DF1E).withOpacity(0.2),
                                    const Color(0xFFF7DF1E).withOpacity(0.1),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFF7DF1E)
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
                                  ? const Color(0xFFF7DF1E)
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
                    indicatorColor: const Color(0xFFF7DF1E),
                    indicatorWeight: 3,
                    labelColor: const Color(0xFFF7DF1E),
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
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1E2127),
                  Color(0xFF252A31),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFF7DF1E).withOpacity(0.3),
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
                        color: const Color(0xFFF7DF1E).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.assignment,
                        color: Color(0xFFF7DF1E),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Bài tập thực hành',
                      style: TextStyle(
                        color: Color(0xFFF7DF1E),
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
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7DF1E).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'JS',
                        style: TextStyle(
                          color: Color(0xFFF7DF1E),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'script.js',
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
                    color: Color(0xFFF7DF1E),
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
                      color: Color(0xFFF7DF1E),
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
                        color: Color(0xFFF7DF1E),
                        width: 2,
                      ),
                    ),
                    prefixIcon: const Icon(
                      Icons.code,
                      color: Color(0xFFF7DF1E),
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
                                color: Color(0xFFF7DF1E),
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
                        const Color(0xFFF7DF1E),
                        const Color(0xFFF0DB4F),
                      ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: userAnswer.isEmpty
                  ? []
                  : [
                      BoxShadow(
                        color: const Color(0xFFF7DF1E).withOpacity(0.4),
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, size: 26, color: userAnswer.isEmpty ? Colors.white54 : Colors.black),
                  const SizedBox(width: 12),
                  Text(
                    'Kiểm tra đáp án',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: userAnswer.isEmpty ? Colors.white54 : Colors.black,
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
                foregroundColor: const Color(0xFFF7DF1E),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              isCorrect ? 'Hoàn thành' : 'Thử lại',
              style: const TextStyle(
                color: Color(0xFFF7DF1E),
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
        return const Color(0xFFF7DF1E);
      case 'Nâng cao':
        return const Color(0xFFFF5252);
      default:
        return const Color(0xFFF7DF1E);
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