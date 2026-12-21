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

  group('readShare', readShareTests);

  test('nettoie le titre d’onglet d’une page Darty', () {
    expect(
      cleanTitle(
        'MacBook Air 13&quot; 512 Go SSD 16 Go RAM Puce M5 Minuit - MDHE4FN/A | Darty',
        'https://www.darty.com/nav/achat/apple.html',
      ),
      const Some('MacBook Air 13" 512 Go SSD 16 Go RAM Puce M5 Minuit'),
    );
  });
}

void readShareTests() {
  const darty =
      'https://www.darty.com/nav/achat/informatique/macbook_imac_ipad/macbook/apple_mba13_m5_16_512_bl.html';

  test('prend le titre dans le sujet du partage, sans le nom du site', () {
    expect(
      readShare(
        darty,
        const Some('Apple MacBook Air 13" M5 16 Go 512 Go Bleu - Darty'),
      ),
      const Some(
        SharedLink(
          url: darty,
          title: Some('Apple MacBook Air 13" M5 16 Go 512 Go Bleu'),
        ),
      ),
    );
  });

  test('prend le titre dans le texte autour du lien', () {
    expect(
      readShare(
        'Découvrez ce produit sur Fnac.com : Aspirateur robot Ecovacs Deebot T50 Pro Omni https://www.fnac.com/a22981926/w-4',
        const None(),
      ),
      const Some(
        SharedLink(
          url: 'https://www.fnac.com/a22981926/w-4',
          title: Some('Aspirateur robot Ecovacs Deebot T50 Pro Omni'),
        ),
      ),
    );
  });

  test('garde le nom de la marque quand il fait partie du produit', () {
    expect(
      readShare(
        'https://www.amazon.fr/dp/B09B8V1LZ3',
        const Some('Amazon Echo Dot (5e génération)'),
      ),
      const Some(
        SharedLink(
          url: 'https://www.amazon.fr/dp/B09B8V1LZ3',
          title: Some('Amazon Echo Dot (5e génération)'),
        ),
      ),
    );
  });

  test('lit le titre dans l’adresse quand le partage n’a que le lien', () {
    expect(
      readShare(
        'https://www.fnac.com/Aspirateur-robot-Ecovacs-Deebot-T50-Pro-Omni-Gen-3-Noir/a22981926/w-4',
        const None(),
      ).flatMap((link) => link.title),
      const Some('Aspirateur robot Ecovacs Deebot T50 Pro Omni Gen 3 Noir'),
    );
    expect(
      readShare(darty, const None()).flatMap((link) => link.title),
      const Some('Apple mba13 m5 16 512 bl'),
    );
  });

  test('aucun titre quand l’adresse ne contient pas de nom', () {
    expect(
      readShare('https://amzn.eu/d/3xYzQ7a', const None()),
      const Some(SharedLink(url: 'https://amzn.eu/d/3xYzQ7a')),
    );
  });

  test('aucun lien, aucun partage', () {
    expect(readShare('Une liseuse', const Some('Liseuse')), const None());
  });
}
