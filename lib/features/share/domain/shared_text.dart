import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class SharedText extends Equatable {
  const SharedText({required this.text, this.subject = const None()});

  final String text;
  final Option<String> subject;

  @override
  List<Object?> get props => [text, subject];
}
