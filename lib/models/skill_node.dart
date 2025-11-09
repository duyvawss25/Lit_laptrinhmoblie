class SkillNode {
  final String id;        
  final String title;    
  final String emoji;    
  final double x;         
  final double y;       
  final String? category; 
  final List<String>? skills; 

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
