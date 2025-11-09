import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CssLesson extends StatefulWidget {
  const CssLesson({Key? key}) : super(key: key);

  @override
  State<CssLesson> createState() => _CssLessonState();
}

class _CssLessonState extends State<CssLesson> with SingleTickerProviderStateMixin {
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
      title: 'CSS là gì?',
      level: 'Cơ bản',
      icon: Icons.lightbulb_outline,
      content: '''
CSS (Cascading Style Sheets) là ngôn ngữ định dạng được sử dụng để mô tả cách hiển thị của các phần tử HTML trên trang web.

🎯 Tại sao cần học CSS?
• Tạo giao diện đẹp mắt, chuyên nghiệp
• Kiểm soát bố cục trang web
• Tạo hiệu ứng động và tương tác
• Responsive design cho mọi thiết bị

📝 Cú pháp cơ bản:
selector {
  property: value;
}
''',
      exercise: CodeExercise(
        question: 'Viết CSS để đổi màu chữ thành màu đỏ:',
        initialCode: '''h1 {
  color: ___;
}''',
        correctAnswer: 'red',
        hint: 'Từ khóa tiếng Anh của màu đỏ',
      ),
    ),
    LessonModel(
      title: 'Selectors cơ bản',
      level: 'Cơ bản',
      icon: Icons.select_all,
      content: '''
Selectors giúp bạn chọn các phần tử HTML để áp dụng CSS.

📌 Các loại selector cơ bản:

1. Element Selector:
   p { color: blue; }
   → Chọn TẤT CẢ thẻ <p>

2. Class Selector:
   .highlight { background: yellow; }
   → Chọn phần tử có class="highlight"

3. ID Selector:
   #header { font-size: 24px; }
   → Chọn phần tử có id="header"

4. Universal Selector:
   * { margin: 0; }
   → Chọn TẤT CẢ phần tử
''',
      exercise: CodeExercise(
        question: 'Viết selector để chọn class "container":',
        initialCode: '''___ {
  width: 100%;
  margin: auto;
}''',
        correctAnswer: '.container',
        hint: 'Class selector bắt đầu bằng dấu chấm (.)',
      ),
    ),
    LessonModel(
      title: 'Colors & Backgrounds',
      level: 'Cơ bản',
      icon: Icons.palette,
      content: '''
CSS hỗ trợ nhiều cách định dạng màu sắc:

🎨 Cách định nghĩa màu:
1. Tên màu: color: red;
2. HEX: color: #FF0000;
3. RGB: color: rgb(255, 0, 0);
4. RGBA: color: rgba(255, 0, 0, 0.5);
5. HSL: color: hsl(0, 100%, 50%);

🖼️ Background properties:
• background-color: màu nền
• background-image: url('image.jpg');
• background-size: cover;
• background-position: center;
• background-repeat: no-repeat;
''',
      exercise: CodeExercise(
        question: 'Đặt màu nền thành màu xanh dương (#3498db):',
        initialCode: '''body {
  ___: #3498db;
}''',
        correctAnswer: 'background-color',
        hint: 'Property để đặt màu nền',
      ),
    ),
    LessonModel(
      title: 'Typography',
      level: 'Cơ bản',
      icon: Icons.text_fields,
      content: '''
Định dạng văn bản là kỹ năng quan trọng trong CSS.

📝 Font properties:
• font-family: 'Arial', sans-serif;
• font-size: 16px;
• font-weight: bold; (hoặc 100-900)
• font-style: italic;
• line-height: 1.6;

✨ Text properties:
• text-align: center;
• text-decoration: underline;
• text-transform: uppercase;
• letter-spacing: 2px;
• word-spacing: 5px;
• text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
''',
      exercise: CodeExercise(
        question: 'Làm cho chữ in đậm:',
        initialCode: '''.bold-text {
  font-___: bold;
}''',
        correctAnswer: 'weight',
        hint: 'Property điều chỉnh độ đậm của font',
      ),
    ),

    // TRUNG CẤP
    LessonModel(
      title: 'Box Model',
      level: 'Trung cấp',
      icon: Icons.crop_square,
      content: '''
Box Model là nền tảng của CSS layout, mô tả cách tính toán kích thước phần tử.

📦 Cấu trúc Box Model (từ trong ra ngoài):
1. Content: Nội dung thực tế
2. Padding: Khoảng cách bên trong
3. Border: Đường viền
4. Margin: Khoảng cách bên ngoài

💡 Ví dụ:
.box {
  width: 300px;
  padding: 20px;
  border: 2px solid black;
  margin: 10px;
}

Tổng chiều rộng = 300 + 40 + 4 + 20 = 364px

🎯 box-sizing:
• content-box (mặc định)
• border-box (tính cả padding & border)
''',
      exercise: CodeExercise(
        question: 'Đặt padding 15px cho tất cả 4 cạnh:',
        initialCode: '''.card {
  ___: 15px;
}''',
        correctAnswer: 'padding',
        hint: 'Khoảng cách bên trong phần tử',
      ),
    ),
    LessonModel(
      title: 'Display & Position',
      level: 'Trung cấp',
      icon: Icons.dashboard,
      content: '''
Kiểm soát cách phần tử được hiển thị và định vị.

📱 Display property:
• block: Chiếm toàn bộ chiều ngang
• inline: Hiển thị trên cùng 1 dòng
• inline-block: Kết hợp cả 2
• none: Ẩn phần tử
• flex: Flexbox layout
• grid: Grid layout

📍 Position property:
• static (mặc định)
• relative: Tương đối với vị trí ban đầu
• absolute: Tương đối với parent có position
• fixed: Cố định trên viewport
• sticky: Kết hợp relative & fixed

Sử dụng top, right, bottom, left để điều chỉnh vị trí.
''',
      exercise: CodeExercise(
        question: 'Đặt position để cố định menu ở đầu trang:',
        initialCode: '''.navbar {
  position: ___;
  top: 0;
}''',
        correctAnswer: 'fixed',
        hint: 'Position để cố định phần tử trên viewport',
      ),
    ),
    LessonModel(
      title: 'Flexbox',
      level: 'Trung cấp',
      icon: Icons.view_column,
      content: '''
Flexbox là công cụ mạnh mẽ để tạo layout linh hoạt.

🎯 Container properties:
• display: flex;
• flex-direction: row | column
• justify-content: flex-start | center | space-between
• align-items: stretch | center | flex-start
• flex-wrap: nowrap | wrap
• gap: 10px;

📦 Item properties:
• flex-grow: 1;
• flex-shrink: 1;
• flex-basis: auto;
• flex: 1; (shorthand)
• order: 2;
• align-self: center;

💡 Ví dụ:
.container {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
''',
      exercise: CodeExercise(
        question: 'Căn giữa các items theo chiều ngang:',
        initialCode: '''.flex-container {
  display: flex;
  ___: center;
}''',
        correctAnswer: 'justify-content',
        hint: 'Property điều chỉnh căn chỉnh theo main axis',
      ),
    ),
    LessonModel(
      title: 'Grid Layout',
      level: 'Trung cấp',
      icon: Icons.grid_on,
      content: '''
CSS Grid là hệ thống layout 2 chiều mạnh mẽ.

🔲 Container properties:
• display: grid;
• grid-template-columns: 1fr 1fr 1fr;
• grid-template-rows: 100px auto;
• gap: 20px;
• grid-template-areas: "header header"
                       "sidebar main";

📐 Item properties:
• grid-column: 1 / 3;
• grid-row: 1 / 2;
• grid-area: header;

💡 Ví dụ responsive grid:
.grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
}
''',
      exercise: CodeExercise(
        question: 'Tạo 3 cột bằng nhau:',
        initialCode: '''.grid {
  display: grid;
  grid-template-___: 1fr 1fr 1fr;
}''',
        correctAnswer: 'columns',
        hint: 'Property định nghĩa các cột trong grid',
      ),
    ),

    // NÂNG CAO
    LessonModel(
      title: 'Animations & Transitions',
      level: 'Nâng cao',
      icon: Icons.animation,
      content: '''
Tạo hiệu ứng chuyển động mượt mà cho website.

⚡ Transitions (chuyển đổi đơn giản):
.button {
  transition: all 0.3s ease;
}
.button:hover {
  background: blue;
  transform: scale(1.1);
}

🎬 Animations (phức tạp hơn):
@keyframes slideIn {
  from { transform: translateX(-100%); }
  to { transform: translateX(0); }
}

.element {
  animation: slideIn 0.5s ease-out;
}

🎯 Animation properties:
• animation-name: slideIn;
• animation-duration: 2s;
• animation-timing-function: ease-in-out;
• animation-delay: 1s;
• animation-iteration-count: infinite;
• animation-direction: alternate;
''',
      exercise: CodeExercise(
        question: 'Thêm transition cho tất cả properties trong 0.3s:',
        initialCode: '''.smooth {
  ___: all 0.3s;
}''',
        correctAnswer: 'transition',
        hint: 'Property tạo hiệu ứng chuyển đổi mượt',
      ),
    ),
    LessonModel(
      title: 'Responsive Design',
      level: 'Nâng cao',
      icon: Icons.phone_android,
      content: '''
Tạo website hiển thị tốt trên mọi thiết bị.

📱 Media Queries:
@media screen and (max-width: 768px) {
  .container {
    width: 100%;
    padding: 10px;
  }
}

📏 Breakpoints phổ biến:
• Mobile: max-width: 480px
• Tablet: max-width: 768px
• Desktop: max-width: 1024px
• Large: max-width: 1200px

🎯 Responsive units:
• vw, vh: viewport width/height
• rem: relative to root font-size
• em: relative to parent font-size
• %: percentage

💡 Meta tag cần thiết:
<meta name="viewport" content="width=device-width, initial-scale=1.0">
''',
      exercise: CodeExercise(
        question: 'Tạo media query cho màn hình nhỏ hơn 768px:',
        initialCode: '''@___ screen and (max-width: 768px) {
  .mobile { display: block; }
}''',
        correctAnswer: 'media',
        hint: 'Từ khóa để tạo media queries',
      ),
    ),
    LessonModel(
      title: 'CSS Variables',
      level: 'Nâng cao',
      icon: Icons.code,
      content: '''
CSS Variables (Custom Properties) giúp tái sử dụng giá trị.

🎨 Định nghĩa variables:
:root {
  --primary-color: #3498db;
  --secondary-color: #2ecc71;
  --spacing: 20px;
  --border-radius: 8px;
}

💡 Sử dụng variables:
.button {
  background: var(--primary-color);
  padding: var(--spacing);
  border-radius: var(--border-radius);
}

🌓 Dark mode example:
.dark-theme {
  --bg-color: #1a1a1a;
  --text-color: #ffffff;
}

🎯 Fallback value:
color: var(--text-color, black);
''',
      exercise: CodeExercise(
        question: 'Sử dụng CSS variable --main-color:',
        initialCode: '''.box {
  background: var(___);
}''',
        correctAnswer: '--main-color',
        hint: 'CSS variables bắt đầu bằng -- và dùng trong var()',
      ),
    ),
    LessonModel(
      title: 'Advanced Selectors',
      level: 'Nâng cao',
      icon: Icons.filter_list,
      content: '''
Selectors nâng cao giúp target chính xác các phần tử.

👨‍👩‍👧 Combinators:
• div p: Descendant (tất cả p trong div)
• div > p: Child (p con trực tiếp của div)
• div + p: Adjacent sibling (p liền sau div)
• div ~ p: General sibling (tất cả p sau div)

🎯 Pseudo-classes:
• :hover, :active, :focus
• :first-child, :last-child
• :nth-child(2n), :nth-of-type(odd)
• :not(.excluded)

✨ Pseudo-elements:
• ::before, ::after
• ::first-letter, ::first-line
• ::selection
• ::placeholder

💡 Attribute selectors:
• [type="text"]
• [class^="btn-"]
• [href =".pdf"]
''',
      exercise: CodeExercise(
        question: 'Chọn thẻ p đầu tiên trong container:',
        initialCode: '''.container p:___-child {
  font-weight: bold;
}''',
        correctAnswer: 'first',
        hint: 'Pseudo-class để chọn phần tử con đầu tiên',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final currentLesson = lessons[_selectedLessonIndex];
    
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1A1F3A),
        title: const Row(
          children: [
            Icon(Icons.school, color: Color(0xFF64FFDA)),
            SizedBox(width: 10),
            Text(
              'Học CSS',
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF64FFDA).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF64FFDA)),
            ),
            child: Row(
              children: [
                const Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 20),
                const SizedBox(width: 5),
                Text(
                  '${_userAnswers.length}/${lessons.length}',
                  style: const TextStyle(
                    color: Color(0xFF64FFDA),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          // Sidebar - Danh sách bài học
          Container(
            width: 280,
            color: const Color(0xFF1A1F3A),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF64FFDA).withOpacity(0.2),
                        const Color(0xFF1A1F3A),
                      ],
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.menu_book, color: Color(0xFF64FFDA)),
                      SizedBox(width: 10),
                      Text(
                        'Danh sách bài học',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: lessons.length,
                    itemBuilder: (context, index) {
                      final lesson = lessons[index];
                      final isCompleted = _userAnswers.containsKey(index);
                      final isSelected = index == _selectedLessonIndex;
                      
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isSelected 
                              ? const Color(0xFF64FFDA).withOpacity(0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected 
                                ? const Color(0xFF64FFDA)
                                : Colors.transparent,
                          ),
                        ),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _getLevelColor(lesson.level).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              lesson.icon,
                              color: _getLevelColor(lesson.level),
                              size: 20,
                            ),
                          ),
                          title: Text(
                            lesson.title,
                            style: TextStyle(
                              color: isSelected ? const Color(0xFF64FFDA) : Colors.white,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            lesson.level,
                            style: TextStyle(
                              color: _getLevelColor(lesson.level),
                              fontSize: 11,
                            ),
                          ),
                          trailing: isCompleted
                              ? const Icon(Icons.check_circle, color: Color(0xFF64FFDA))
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
                // Header bài học
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _getLevelColor(currentLesson.level).withOpacity(0.3),
                        const Color(0xFF0A0E27),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _getLevelColor(currentLesson.level).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              currentLesson.icon,
                              color: _getLevelColor(currentLesson.level),
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentLesson.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: _getLevelColor(currentLesson.level),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    currentLesson.level.toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Tabs
                Container(
                  color: const Color(0xFF1A1F3A),
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: const Color(0xFF64FFDA),
                    labelColor: const Color(0xFF64FFDA),
                    unselectedLabelColor: Colors.white60,
                    tabs: const [
                      Tab(
                        icon: Icon(Icons.book),
                        text: 'Lý thuyết',
                      ),
                      Tab(
                        icon: Icon(Icons.code),
                        text: 'Thực hành',
                      ),
                    ],
                  ),
                ),
                
                // Tab content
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
      padding: const EdgeInsets.all(24),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1F3A),
          borderRadius: BorderRadius.circular(16),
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
            height: 1.8,
            fontFamily: 'monospace',
          ),
        ),
      ),
    );
  }

  Widget _buildPracticeTab(LessonModel lesson) {
    final exercise = lesson.exercise;
    final userAnswer = _userAnswers[_selectedLessonIndex] ?? '';
    final isCorrect = userAnswer.trim().toLowerCase() == exercise.correctAnswer.toLowerCase();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Câu hỏi
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1F3A),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF64FFDA).withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.assignment, color: Color(0xFF64FFDA)),
                    SizedBox(width: 10),
                    Text(
                      'Bài tập',
                      style: TextStyle(
                        color: Color(0xFF64FFDA),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  exercise.question,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Code editor
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1117),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF30363D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF5F56),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFBD2E),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFF27C93F),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'styles.css',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  exercise.initialCode.replaceAll('___', userAnswer.isEmpty ? '___' : userAnswer),
                  style: const TextStyle(
                    color: Color(0xFF64FFDA),
                    fontSize: 16,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Input field
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1F3A),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Điền đáp án vào chỗ trống (___):',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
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
                    hintText: 'Nhập đáp án...',
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
                    filled: true,
                    fillColor: const Color(0xFF0D1117),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF30363D)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF30363D)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF64FFDA), width: 2),
                    ),
                    prefixIcon: const Icon(Icons.edit, color: Color(0xFF64FFDA)),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Hint button
                TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: const Color(0xFF1A1F3A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: const Row(
                          children: [
                            Icon(Icons.lightbulb, color: Color(0xFFFFD700)),
                            SizedBox(width: 10),
                            Text(
                              'Gợi ý',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        content: Text(
                          exercise.hint,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              'Đóng',
                              style: TextStyle(color: Color(0xFF64FFDA)),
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
          
          const SizedBox(height: 24),
          
          // Check button
          ElevatedButton(
            onPressed: userAnswer.isEmpty ? null : () {
              if (isCorrect) {
                _showResultDialog(true, exercise);
              } else {
                _showResultDialog(false, exercise);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF64FFDA),
              foregroundColor: const Color(0xFF0A0E27),
              padding: const EdgeInsets.symmetric(vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 5,
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, size: 24),
                SizedBox(width: 10),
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
          
          // Result indicator
          if (userAnswer.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isCorrect 
                    ? const Color(0xFF27C93F).withOpacity(0.1)
                    : const Color(0xFFFF5F56).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isCorrect 
                      ? const Color(0xFF27C93F)
                      : const Color(0xFFFF5F56),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isCorrect ? Icons.check_circle : Icons.cancel,
                    color: isCorrect 
                        ? const Color(0xFF27C93F)
                        : const Color(0xFFFF5F56),
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      isCorrect 
                          ? 'Chính xác! Bạn đã hoàn thành bài học này! 🎉'
                          : 'Chưa đúng. Hãy thử lại hoặc xem gợi ý!',
                      style: TextStyle(
                        color: isCorrect 
                            ? const Color(0xFF27C93F)
                            : const Color(0xFFFF5F56),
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
        backgroundColor: const Color(0xFF1A1F3A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(
              isCorrect ? Icons.celebration : Icons.error_outline,
              color: isCorrect ? const Color(0xFF27C93F) : const Color(0xFFFF5F56),
              size: 32,
            ),
            const SizedBox(width: 12),
            Text(
              isCorrect ? 'Chính xác!' : 'Chưa đúng',
              style: TextStyle(
                color: isCorrect ? const Color(0xFF27C93F) : const Color(0xFFFF5F56),
                fontWeight: FontWeight.bold,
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
                  ? 'Tuyệt vời! Bạn đã hoàn thành bài học này.'
                  : 'Đáp án đúng là: ${exercise.correctAnswer}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            if (!isCorrect) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D1117),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Gợi ý: ${exercise.hint}',
                  style: const TextStyle(
                    color: Color(0xFFFFD700),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (isCorrect && _selectedLessonIndex < lessons.length - 1)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _selectedLessonIndex++;
                  _tabController.animateTo(0);
                });
              },
              child: const Text(
                'Bài tiếp theo →',
                style: TextStyle(color: Color(0xFF64FFDA)),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              isCorrect ? 'Đóng' : 'Thử lại',
              style: const TextStyle(color: Color(0xFF64FFDA)),
            ),
          ),
        ],
      ),
    );
  }

  Color _getLevelColor(String level) {
    switch (level) {
      case 'Cơ bản':
        return const Color(0xFF27C93F);
      case 'Trung cấp':
        return const Color(0xFF64FFDA);
      case 'Nâng cao':
        return const Color(0xFFFF5F56);
      default:
        return const Color(0xFF64FFDA);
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