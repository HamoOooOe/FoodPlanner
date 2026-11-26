import 'package:equatable/equatable.dart';

class Area extends Equatable {
  const Area(this.name);

  final String name;

  @override
  List<Object?> get props => [name];
}
