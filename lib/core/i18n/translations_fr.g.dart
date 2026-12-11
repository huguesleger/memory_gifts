///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'translations.g.dart';

// Path: <root>
typedef TranslationsFr = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$common$fr common = Translations$common$fr.internal(_root);
}

// Path: common
class Translations$common$fr {
	Translations$common$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'MemoryGifts'
	String get appName => 'MemoryGifts';

	late final Translations$common$status$fr status = Translations$common$status$fr.internal(_root);
	late final Translations$common$error$fr error = Translations$common$error$fr.internal(_root);
}

// Path: common.status
class Translations$common$status$fr {
	Translations$common$status$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Disponible'
	String get available => 'Disponible';

	/// fr: 'Réservé'
	String get reserved => 'Réservé';

	/// fr: 'Acheté'
	String get bought => 'Acheté';

	/// fr: 'Offert'
	String get given => 'Offert';
}

// Path: common.error
class Translations$common$error$fr {
	Translations$common$error$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Une erreur est survenue, réessaie.'
	String get generic => 'Une erreur est survenue, réessaie.';

	/// fr: 'Pas de connexion internet.'
	String get network => 'Pas de connexion internet.';

	/// fr: 'Ce cadeau vient d'être réservé par quelqu'un d'autre.'
	String get alreadyReserved => 'Ce cadeau vient d\'être réservé par quelqu\'un d\'autre.';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.appName' => 'MemoryGifts',
			'common.status.available' => 'Disponible',
			'common.status.reserved' => 'Réservé',
			'common.status.bought' => 'Acheté',
			'common.status.given' => 'Offert',
			'common.error.generic' => 'Une erreur est survenue, réessaie.',
			'common.error.network' => 'Pas de connexion internet.',
			'common.error.alreadyReserved' => 'Ce cadeau vient d\'être réservé par quelqu\'un d\'autre.',
			_ => null,
		};
	}
}
