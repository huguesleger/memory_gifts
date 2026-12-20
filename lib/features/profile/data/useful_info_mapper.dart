import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

String _text(Map<String, dynamic> json, String key) => switch (json[key]) {
  final String value => value,
  _ => '',
};

List<String> _list(Map<String, dynamic> json, String key) =>
    switch (json[key]) {
      final List<dynamic> values => values.whereType<String>().toList(),
      _ => const [],
    };

UsefulInfo usefulInfoFromJson(Map<String, dynamic> json) =>
    switch (json['usefulInfo']) {
      final Map<String, dynamic> info => UsefulInfo(
        top: _text(info, 'top'),
        bottom: _text(info, 'bottom'),
        shoes: _text(info, 'shoes'),
        colors: _list(info, 'colors'),
        allergies: _list(info, 'allergies'),
        owned: _list(info, 'owned'),
      ),
      _ => const UsefulInfo(),
    };

Map<String, Object> usefulInfoToJson(UsefulInfo info) => {
  'top': info.top,
  'bottom': info.bottom,
  'shoes': info.shoes,
  'colors': info.colors,
  'allergies': info.allergies,
  'owned': info.owned,
};
