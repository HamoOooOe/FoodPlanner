import 'package:equatable/equatable.dart';

class MealCategory extends Equatable {
  const MealCategory({
    required this.id,
    required this.name,
    this.thumb = '',
    this.description = '',
  });

  final String id;
  final String name;
  final String thumb;
  final String description;

  @override
  List<Object?> get props => [id, name, thumb, description];
}
