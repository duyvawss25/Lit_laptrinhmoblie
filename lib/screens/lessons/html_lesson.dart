import 'package:flutter/material.dart';

class HtmlLesson extends StatefulWidget {
  const HtmlLesson({Key? key}) : super(key: key);

  @override
  State<HtmlLesson> createState() => _HtmlLessonState();
}

class _HtmlLessonState extends State<HtmlLesson> with SingleTickerProviderStateMixin {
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
      title: 'HTML là gì?',
      level: 'Cơ bản',
      icon: Icons.lightbulb_outline,
      content: '''
HTML (HyperText Markup Language) là ngôn ngữ đánh dấu được sử dụng để tạo và cấu trúc nội dung trên web.

🎯 Tại sao học HTML?
• Ngôn ngữ cơ bản của mọi trang web
• Dễ học, dễ hiểu cho người mới
• Tạo cấu trúc và nội dung web
• Kết hợp với CSS và JavaScript
• Nền tảng của lập trình web

🚀 Ứng dụng của HTML:
• Xây dựng websites
• Landing pages
• Web applications
• Email templates
• Documentation

💡 Cú pháp cơ bản:
<!DOCTYPE html>
<html>
  <head>
    <title>Tiêu đề trang</title>
  </head>
  <body>
    <h1>Xin chào!</h1>
  </body>
</html>
''',
      exercise: CodeExercise(
        question: 'Thẻ khai báo loại tài liệu HTML5 là gì?',
        initialCode: '''<!___ html>
<html>
  <head>
    <title>Trang web</title>
  </head>
</html>''',
        correctAnswer: 'DOCTYPE',
        hint: 'Thẻ này được đặt ở đầu file HTML và khai báo phiên bản HTML',
      ),
    ),
    LessonModel(
      title: 'Thẻ HTML cơ bản',
      level: 'Cơ bản',
      icon: Icons.code,
      content: '''
Thẻ HTML là các phần tử cơ bản để xây dựng trang web.

📝 Các thẻ tiêu đề:
• <h1> đến <h6>: Tiêu đề (h1 lớn nhất)
• <p>: Đoạn văn (Paragraph)
• <br>: Xuống dòng
• <hr>: Đường kẻ ngang

🔗 Thẻ liên kết và hình ảnh:
• <a href="url">: Liên kết (Link)
• <img src="url" alt="text">: Hình ảnh

📦 Thẻ container:
• <div>: Container block level
• <span>: Container inline level

💡 Ví dụ:
<h1>Tiêu đề chính</h1>
<p>Đây là đoạn văn.</p>
<a href="https://google.com">Google</a>
<img src="photo.jpg" alt="Ảnh">
<div>Nội dung trong div</div>
<span>Nội dung trong span</span>
''',
      exercise: CodeExercise(
        question: 'Thẻ để tạo tiêu đề lớn nhất trong HTML:',
        initialCode: '''<___>Tiêu đề chính</h1>
<p>Nội dung bài viết</p>''',
        correctAnswer: 'h1',
        hint: 'Thẻ heading cấp 1 (số 1 là lớn nhất)',
      ),
    ),
    LessonModel(
      title: 'Thuộc tính HTML',
      level: 'Cơ bản',
      icon: Icons.settings,
      content: '''
Thuộc tính HTML cung cấp thông tin bổ sung cho các thẻ HTML.

🔑 Thuộc tính phổ biến:
• id: Định danh duy nhất
• class: Phân loại nhóm phần tử
• style: CSS nội tuyến
• title: Chú thích khi hover

📌 Thuộc tính cho thẻ <a>:
• href: Đường dẫn liên kết
• target: Cách mở link (_blank, _self)

📷 Thuộc tính cho thẻ <img>:
• src: Nguồn hình ảnh
• alt: Văn bản thay thế
• width/height: Kích thước

💡 Cú pháp:
<tagname attribute="value">Nội dung</tagname>

Ví dụ:
<a href="https://google.com" target="_blank">
  Mở Google
</a>
<img src="logo.png" alt="Logo" width="100">
<div id="header" class="container">
  Nội dung
</div>
''',
      exercise: CodeExercise(
        question: 'Thuộc tính chỉ định đường dẫn cho thẻ <a>:',
        initialCode: '''<a ___="https://google.com">
  Google
</a>''',
        correctAnswer: 'href',
        hint: 'Viết tắt của hypertext reference',
      ),
    ),
    LessonModel(
      title: 'Danh sách trong HTML',
      level: 'Trung cấp',
      icon: Icons.list,
      content: '''
HTML hỗ trợ tạo các loại danh sách để tổ chức thông tin.

📋 Danh sách không thứ tự (Unordered List):
<ul>
  <li>Mục 1</li>
  <li>Mục 2</li>
  <li>Mục 3</li>
</ul>

🔢 Danh sách có thứ tự (Ordered List):
<ol>
  <li>Bước 1</li>
  <li>Bước 2</li>
  <li>Bước 3</li>
</ol>

📖 Danh sách định nghĩa:
<dl>
  <dt>HTML</dt>
  <dd>Ngôn ngữ đánh dấu</dd>
  <dt>CSS</dt>
  <dd>Ngôn ngữ thiết kế</dd>
</dl>

🎯 Danh sách lồng nhau:
<ul>
  <li>Trái cây
    <ul>
      <li>Táo</li>
      <li>Cam</li>
    </ul>
  </li>
</ul>
''',
      exercise: CodeExercise(
        question: 'Thẻ tạo danh sách không thứ tự:',
        initialCode: '''<___ >
  <li>Item 1</li>
  <li>Item 2</li>
</ul>''',
        correctAnswer: 'ul',
        hint: 'Viết tắt của unordered list',
      ),
    ),
    LessonModel(
      title: 'Bảng trong HTML',
      level: 'Trung cấp',
      icon: Icons.table_chart,
      content: '''
Bảng HTML giúp tổ chức dữ liệu thành hàng và cột.

📊 Cấu trúc bảng:
<table>
  <thead>
    <tr>
      <th>Tiêu đề 1</th>
      <th>Tiêu đề 2</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Dữ liệu 1</td>
      <td>Dữ liệu 2</td>
    </tr>
  </tbody>
</table>

🔧 Các thẻ bảng:
• <table>: Tạo bảng
• <thead>: Phần đầu bảng
• <tbody>: Phần thân bảng
• <tfoot>: Phần chân bảng
• <tr>: Hàng (table row)
• <th>: Ô tiêu đề (table header)
• <td>: Ô dữ liệu (table data)

📌 Thuộc tính:
• border: Đường viền
• colspan: Gộp cột
• rowspan: Gộp hàng
''',
      exercise: CodeExercise(
        question: 'Thẻ tạo một hàng trong bảng:',
        initialCode: '''<table>
  <___>
    <td>Ô 1</td>
    <td>Ô 2</td>
  </tr>
</table>''',
        correctAnswer: 'tr',
        hint: 'Viết tắt của table row',
      ),
    ),
    LessonModel(
      title: 'Form và Input',
      level: 'Trung cấp',
      icon: Icons.input,
      content: '''
Form HTML cho phép người dùng nhập và gửi dữ liệu.

📝 Cấu trúc form:
<form action="/submit" method="post">
  <label>Tên:</label>
  <input type="text" name="name">
  
  <label>Email:</label>
  <input type="email" name="email">
  
  <button type="submit">Gửi</button>
</form>

🔤 Các loại input:
• type="text": Văn bản
• type="email": Email
• type="password": Mật khẩu
• type="number": Số
• type="date": Ngày
• type="checkbox": Hộp kiểm
• type="radio": Nút radio
• type="file": Upload file

🎯 Thuộc tính quan trọng:
• name: Tên trường
• value: Giá trị mặc định
• placeholder: Gợi ý
• required: Bắt buộc
• disabled: Vô hiệu hóa
''',
      exercise: CodeExercise(
        question: 'Thuộc tính để gợi ý nội dung nhập trong input:',
        initialCode: '''<input type="text" 
       ___="Nhập tên của bạn">''',
        correctAnswer: 'placeholder',
        hint: 'Hiển thị văn bản mờ trong ô input khi chưa nhập',
      ),
    ),
    LessonModel(
      title: 'Thẻ Semantic HTML',
      level: 'Nâng cao',
      icon: Icons.auto_awesome,
      content: '''
Thẻ semantic HTML5 giúp code có ý nghĩa rõ ràng hơn.

🎯 Lợi ích:
• Code dễ đọc và dễ bảo trì
• Tốt cho SEO
• Hỗ trợ accessibility
• Cấu trúc rõ ràng

📌 Các thẻ semantic:
<header>: Phần đầu trang/section
<nav>: Menu điều hướng
<main>: Nội dung chính
<section>: Phần/mục trong trang
<article>: Nội dung độc lập
<aside>: Nội dung phụ (sidebar)
<footer>: Phần chân trang

💡 Ví dụ:
<header>
  <h1>Tiêu đề trang</h1>
  <nav>
    <a href="#home">Trang chủ</a>
  </nav>
</header>
<main>
  <article>
    <h2>Bài viết</h2>
    <p>Nội dung...</p>
  </article>
</main>
<footer>
  <p>© 2025</p>
</footer>
''',
      exercise: CodeExercise(
        question: 'Thẻ semantic cho nội dung chính của trang:',
        initialCode: '''<___>
  <h1>Nội dung chính</h1>
  <p>Đây là phần nội dung chính</p>
</main>''',
        correctAnswer: 'main',
        hint: 'Thẻ này chỉ xuất hiện một lần trong trang',
      ),
    ),
    LessonModel(
      title: 'Multimedia: Audio & Video',
      level: 'Nâng cao',
      icon: Icons.play_circle_outline,
      content: '''
HTML5 hỗ trợ nhúng audio và video trực tiếp.

🎵 Thẻ <audio>:
<audio controls>
  <source src="audio.mp3" type="audio/mpeg">
  Trình duyệt không hỗ trợ
</audio>

Thuộc tính:
• controls: Hiện nút điều khiển
• autoplay: Tự động phát
• loop: Lặp lại
• muted: Tắt tiếng

🎬 Thẻ <video>:
<video controls width="640">
  <source src="video.mp4" type="video/mp4">
  Trình duyệt không hỗ trợ
</video>

Thuộc tính:
• width/height: Kích thước
• poster: Ảnh thumbnail
• controls: Nút điều khiển
• autoplay: Tự động phát
• loop: Lặp lại

🔗 Nhúng YouTube:
<iframe src="https://youtube.com/embed/VIDEO_ID">
</iframe>
''',
      exercise: CodeExercise(
        question: 'Thẻ để nhúng video vào trang web:',
        initialCode: '''<___ controls>
  <source src="video.mp4">
</video>''',
        correctAnswer: 'video',
        hint: 'Thẻ HTML5 dùng để phát video',
      ),
    ),
    LessonModel(
      title: 'Meta Tags & SEO',
      level: 'Nâng cao',
      icon: Icons.search,
      content: '''
Meta tags cung cấp thông tin về trang web cho trình duyệt và công cụ tìm kiếm.

🏷️ Meta tags cơ bản:
<head>
  <meta charset="UTF-8">
  <meta name="viewport" 
        content="width=device-width, initial-scale=1.0">
  <meta name="description" 
        content="Mô tả trang web">
  <meta name="keywords" 
        content="html, css, javascript">
  <meta name="author" 
        content="Tên tác giả">
  <title>Tiêu đề trang</title>
</head>

📱 Viewport (Responsive):
<meta name="viewport" 
      content="width=device-width, initial-scale=1.0">

🔍 SEO Meta Tags:
• charset: Bộ mã ký tự (UTF-8)
• description: Mô tả (150-160 ký tự)
• keywords: Từ khóa
• author: Tác giả
• robots: Chỉ dẫn cho bot

🎯 Tối ưu SEO:
• Tiêu đề ngắn gọn (50-60 ký tự)
• Mô tả hấp dẫn
• Alt text cho hình ảnh
• URL thân thiện
• Nội dung chất lượng
''',
      exercise: CodeExercise(
        question: 'Meta tag để khai báo bộ mã ký tự UTF-8:',
        initialCode: '''<meta ___="UTF-8">''',
        correctAnswer: 'charset',
        hint: 'Thuộc tính chỉ định bảng mã ký tự',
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
                color: const Color(0xFFE34C26),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.code, size: 24),
            ),
            const SizedBox(width: 12),
            const Text(
              'Học HTML',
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
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFE34C26),
                  Color(0xFFF16529),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE34C26).withOpacity(0.3),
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
                        const Color(0xFFE34C26).withOpacity(0.3),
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
                          color: const Color(0xFFE34C26).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.menu_book,
                          color: Color(0xFFF16529),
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
                                    const Color(0xFFE34C26).withOpacity(0.2),
                                    const Color(0xFFF16529).withOpacity(0.1),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFF16529)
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
                                  ? const Color(0xFFF16529)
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
                    indicatorColor: const Color(0xFFF16529),
                    indicatorWeight: 3,
                    labelColor: const Color(0xFFF16529),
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
                color: const Color(0xFFF16529).withOpacity(0.3),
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
                        color: const Color(0xFFE34C26).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.assignment,
                        color: Color(0xFFF16529),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Bài tập thực hành',
                      style: TextStyle(
                        color: Color(0xFFF16529),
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
                      Icons.code,
                      color: Color(0xFFE34C26),
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'index.html',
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
                    color: Color(0xFFF16529),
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
                      color: Color(0xFFF16529),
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
                        color: Color(0xFFF16529),
                        width: 2,
                      ),
                    ),
                    prefixIcon: const Icon(
                      Icons.code,
                      color: Color(0xFFF16529),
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
                                color: Color(0xFFF16529),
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
                        const Color(0xFFE34C26),
                        const Color(0xFFF16529),
                      ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: userAnswer.isEmpty
                  ? []
                  : [
                      BoxShadow(
                        color: const Color(0xFFF16529).withOpacity(0.4),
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
                foregroundColor: const Color(0xFFF16529),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              isCorrect ? 'Hoàn thành' : 'Thử lại',
              style: const TextStyle(
                color: Color(0xFFF16529),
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
        return const Color(0xFFF16529);
      case 'Nâng cao':
        return const Color(0xFFFF5252);
      default:
        return const Color(0xFFF16529);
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