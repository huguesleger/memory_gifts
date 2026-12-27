String capitalized(String name) {
  final trimmed = name.trim();
  return trimmed.isEmpty
      ? trimmed
      : trimmed[0].toUpperCase() + trimmed.substring(1);
}
