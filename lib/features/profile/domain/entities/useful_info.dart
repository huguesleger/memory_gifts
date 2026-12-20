import 'package:equatable/equatable.dart';

class UsefulInfo extends Equatable {
  const UsefulInfo({
    this.top = '',
    this.bottom = '',
    this.shoes = '',
    this.colors = const [],
    this.allergies = const [],
    this.owned = const [],
  });

  final String top;
  final String bottom;
  final String shoes;
  final List<String> colors;
  final List<String> allergies;
  final List<String> owned;

  bool get hasSizes => [top, bottom, shoes].any((size) => size.isNotEmpty);

  bool get isEmpty =>
      !hasSizes && colors.isEmpty && allergies.isEmpty && owned.isEmpty;

  UsefulInfo copyWith({
    String? top,
    String? bottom,
    String? shoes,
    List<String>? colors,
    List<String>? allergies,
    List<String>? owned,
  }) => UsefulInfo(
    top: top ?? this.top,
    bottom: bottom ?? this.bottom,
    shoes: shoes ?? this.shoes,
    colors: colors ?? this.colors,
    allergies: allergies ?? this.allergies,
    owned: owned ?? this.owned,
  );

  UsefulInfo get trimmed =>
      copyWith(top: top.trim(), bottom: bottom.trim(), shoes: shoes.trim());

  @override
  List<Object?> get props => [top, bottom, shoes, colors, allergies, owned];
}
