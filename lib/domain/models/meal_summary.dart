import 'package:equatable/equatable.dart';

class MealSummary extends Equatable {
  const MealSummary({required this.id, required this.name, this.thumb = ''});

  final String id;
  final String name;
  final String thumb;

  @override
  List<Object?> get props => [id, name, thumb];
}
