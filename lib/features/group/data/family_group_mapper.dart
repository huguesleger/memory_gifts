import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';

Option<T> _read<T>(Map<String, dynamic> json, String key) =>
    switch (json[key]) {
      final T value => Some(value),
      _ => const None(),
    };

List<String> _readIds(Map<String, dynamic> json, String key) =>
    _read<List<dynamic>>(
      json,
      key,
    ).map((ids) => ids.whereType<String>().toList()).getOrElse(() => const []);

FamilyGroup familyGroupFromJson(String id, Map<String, dynamic> json) =>
    FamilyGroup(
      id: id,
      name: _read<String>(json, 'name').getOrElse(() => ''),
      code: _read<String>(json, 'code').getOrElse(() => ''),
      adminIds: _readIds(json, 'adminIds'),
      memberIds: _readIds(json, 'memberIds'),
      childIds: _readIds(json, 'childIds'),
    );

Option<String> readString(Map<String, dynamic> json, String key) =>
    _read<String>(json, key);
