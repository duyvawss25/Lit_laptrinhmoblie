// lib/models/skill_node.dart
class SkillNode {
  final String id;        // Mã định danh duy nhất của node
  final String title;     // Tiêu đề hiển thị (VD: HTML, CSS, JS)
  final String emoji;     // Biểu tượng hiển thị cho node
  final double x;         // Tọa độ X trên màn hình (tỷ lệ 0.0 - 1.0)
  final double y;         // Tọa độ Y trên màn hình (tỷ lệ 0.0 - 1.0)
  final String? category; // Nhóm nghề (VD: FRONTEND, MOBILE, ...)
  final List<String>? skills; // Danh sách kỹ năng con (nếu có)

  SkillNode({
    required this.id,
    required this.title,
    required this.emoji,
    required this.x,
    required this.y,
    this.category,
    this.skills,
  });
}
