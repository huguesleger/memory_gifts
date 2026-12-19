import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';

class PasteLinkState extends Equatable {
  const PasteLinkState({this.copied = const None(), this.typed = ''});

  final Option<String> copied;
  final String typed;

  Option<String> get typedLink => extractLink(typed);

  @override
  List<Object?> get props => [copied, typed];
}
