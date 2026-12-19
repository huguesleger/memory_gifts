import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';

void main() {
  test('extrait le lien d’un texte partagé', () {
    expect(
      extractLink('Regarde ce produit : https://amzn.eu/d/3xYzQ7a.'),
      const Some('https://amzn.eu/d/3xYzQ7a'),
    );
  });

  test('accepte un lien sans https', () {
    expect(
      extractLink(' amazon.fr/dp/B0CXL9ZK7R '),
      const Some('https://amazon.fr/dp/B0CXL9ZK7R'),
    );
  });

  test('refuse un texte sans lien', () {
    expect(extractLink('Une liseuse pour Ludmila'), const None());
  });

  test('affiche le lien sans le protocole', () {
    expect(
      displayLink('https://www.amazon.fr/dp/B0CXL9ZK7R'),
      'amazon.fr/dp/B0CXL9ZK7R',
    );
  });
}
