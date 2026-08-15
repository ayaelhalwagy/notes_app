import 'package:floor/floor.dart';

@Entity(
  tableName: 'notes',
)
class notes {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  String title;
  String content;
  String? location; 

  notes({
    this.id,
    required this.title,
    required this.content,
    this.location, 
  });
}
