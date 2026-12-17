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
	late final Translations$auth$fr auth = Translations$auth$fr.internal(_root);
	late final Translations$common$fr common = Translations$common$fr.internal(_root);
	late final Translations$onboarding$fr onboarding = Translations$onboarding$fr.internal(_root);
	late final Translations$profileSetup$fr profileSetup = Translations$profileSetup$fr.internal(_root);
	late final Translations$session$fr session = Translations$session$fr.internal(_root);
	late final Translations$welcome$fr welcome = Translations$welcome$fr.internal(_root);
}

// Path: auth
class Translations$auth$fr {
	Translations$auth$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ton prénom'
	String get firstNameHint => 'Ton prénom';

	/// fr: 'Ton email'
	String get emailHint => 'Ton email';

	/// fr: 'Ton mot de passe'
	String get passwordHint => 'Ton mot de passe';

	/// fr: 'Confirme ton mot de passe'
	String get confirmPasswordHint => 'Confirme ton mot de passe';

	/// fr: 'Les mots de passe ne correspondent pas.'
	String get passwordMismatch => 'Les mots de passe ne correspondent pas.';

	late final Translations$auth$rules$fr rules = Translations$auth$rules$fr.internal(_root);
	late final Translations$auth$signIn$fr signIn = Translations$auth$signIn$fr.internal(_root);
	late final Translations$auth$register$fr register = Translations$auth$register$fr.internal(_root);
	late final Translations$auth$forgotPassword$fr forgotPassword = Translations$auth$forgotPassword$fr.internal(_root);
}

// Path: common
class Translations$common$fr {
	Translations$common$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'MemoryGifts'
	String get appName => 'MemoryGifts';

	/// fr: 'Se déconnecter'
	String get signOut => 'Se déconnecter';

	/// fr: 'Réessayer'
	String get retry => 'Réessayer';

	late final Translations$common$status$fr status = Translations$common$status$fr.internal(_root);
	late final Translations$common$error$fr error = Translations$common$error$fr.internal(_root);
	late final Translations$common$validation$fr validation = Translations$common$validation$fr.internal(_root);

	/// fr: 'Étape ${step} sur ${total} · ${label}'
	String setupStep({required Object step, required Object total, required Object label}) => 'Étape ${step} sur ${total} · ${label}';

	/// fr: 'Plus tard'
	String get later => 'Plus tard';
}

// Path: onboarding
class Translations$onboarding$fr {
	Translations$onboarding$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$onboarding$idea$fr idea = Translations$onboarding$idea$fr.internal(_root);
	late final Translations$onboarding$surprise$fr surprise = Translations$onboarding$surprise$fr.internal(_root);
	late final Translations$onboarding$noDuplicate$fr noDuplicate = Translations$onboarding$noDuplicate$fr.internal(_root);

	/// fr: 'Suivant'
	String get next => 'Suivant';

	/// fr: 'Passer'
	String get skip => 'Passer';

	/// fr: 'Créer mon compte'
	String get register => 'Créer mon compte';

	/// fr: 'J'ai déjà un compte'
	String get signIn => 'J\'ai déjà un compte';
}

// Path: profileSetup
class Translations$profileSetup$fr {
	Translations$profileSetup$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ton profil'
	String get step => 'Ton profil';

	/// fr: 'Ravi de te rencontrer, ${name} !'
	String title({required Object name}) => 'Ravi de te rencontrer, ${name} !';

	/// fr: 'Ravi de te rencontrer !'
	String get titleAnonymous => 'Ravi de te rencontrer !';

	/// fr: 'Une photo et ta date d'anniversaire, et ta famille te reconnaîtra tout de suite.'
	String get subtitle => 'Une photo et ta date d\'anniversaire, et ta famille te reconnaîtra tout de suite.';

	/// fr: 'Ajouter une photo'
	String get photo => 'Ajouter une photo';

	/// fr: 'Changer la photo'
	String get changePhoto => 'Changer la photo';

	/// fr: 'Prendre une photo'
	String get camera => 'Prendre une photo';

	/// fr: 'Choisir dans la galerie'
	String get gallery => 'Choisir dans la galerie';

	/// fr: 'Ta date d'anniversaire'
	String get birthday => 'Ta date d\'anniversaire';

	/// fr: 'JJ / MM / AAAA'
	String get birthdayHint => 'JJ / MM / AAAA';

	/// fr: 'Ta famille sera prévenue un mois avant, pour avoir le temps de te trouver un beau cadeau.'
	String get reminder => 'Ta famille sera prévenue un mois avant, pour avoir le temps de te trouver un beau cadeau.';

	/// fr: 'Continuer'
	String get submit => 'Continuer';

	/// fr: 'Annuler'
	String get cancel => 'Annuler';

	/// fr: 'Valider'
	String get confirm => 'Valider';

	/// fr: 'Mois précédent'
	String get previousMonth => 'Mois précédent';

	/// fr: 'Mois suivant'
	String get nextMonth => 'Mois suivant';

	late final Translations$profileSetup$errors$fr errors = Translations$profileSetup$errors$fr.internal(_root);
	List<String> get months => [
		'Janvier',
		'Février',
		'Mars',
		'Avril',
		'Mai',
		'Juin',
		'Juillet',
		'Août',
		'Septembre',
		'Octobre',
		'Novembre',
		'Décembre',
	];
	List<String> get weekdays => [
		'L',
		'M',
		'M',
		'J',
		'V',
		'S',
		'D',
	];
}

// Path: session
class Translations$session$fr {
	Translations$session$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Bienvenue $name !'
	String needsGroupTitle({required Object name}) => 'Bienvenue ${name} !';

	/// fr: 'Prochaine étape : rejoindre ou créer un groupe familial.'
	String get needsGroupMessage => 'Prochaine étape : rejoindre ou créer un groupe familial.';

	/// fr: 'Bonjour $name'
	String readyTitle({required Object name}) => 'Bonjour ${name}';

	/// fr: 'L'accueil arrive bientôt.'
	String get readyMessage => 'L\'accueil arrive bientôt.';
}

// Path: welcome
class Translations$welcome$fr {
	Translations$welcome$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'N'oublie plus jamais une idée de cadeau'
	String get tagline => 'N\'oublie plus jamais une idée de cadeau';

	/// fr: 'Se connecter'
	String get signIn => 'Se connecter';

	/// fr: 'Créer un compte'
	String get register => 'Créer un compte';
}

// Path: auth.rules
class Translations$auth$rules$fr {
	Translations$auth$rules$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Au moins 8 caractères'
	String get minLength => 'Au moins 8 caractères';

	/// fr: 'Un chiffre'
	String get digit => 'Un chiffre';

	/// fr: 'Une majuscule'
	String get uppercase => 'Une majuscule';

	/// fr: 'Un caractère spécial'
	String get special => 'Un caractère spécial';

	/// fr: 'Le mot de passe ne respecte pas toutes les règles.'
	String get notMet => 'Le mot de passe ne respecte pas toutes les règles.';
}

// Path: auth.signIn
class Translations$auth$signIn$fr {
	Translations$auth$signIn$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Content de te revoir'
	String get title => 'Content de te revoir';

	/// fr: 'Connecte-toi pour retrouver tes idées cadeaux.'
	String get subtitle => 'Connecte-toi pour retrouver tes idées cadeaux.';

	/// fr: 'Se connecter'
	String get submit => 'Se connecter';

	/// fr: 'Mot de passe oublié ?'
	String get forgotPassword => 'Mot de passe oublié ?';

	/// fr: 'Pas encore de compte ?'
	String get noAccount => 'Pas encore de compte ?';

	/// fr: 'Créer un compte'
	String get toRegister => 'Créer un compte';

	/// fr: 'ou continue avec'
	String get or => 'ou continue avec';

	/// fr: 'Se connecter avec Google'
	String get google => 'Se connecter avec Google';
}

// Path: auth.register
class Translations$auth$register$fr {
	Translations$auth$register$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Créer ton compte'
	String get title => 'Créer ton compte';

	/// fr: 'Quelques secondes et tu pourras noter tes premières idées.'
	String get subtitle => 'Quelques secondes et tu pourras noter tes premières idées.';

	/// fr: 'Créer mon compte'
	String get submit => 'Créer mon compte';

	/// fr: 'Déjà un compte ?'
	String get hasAccount => 'Déjà un compte ?';

	/// fr: 'Se connecter'
	String get toSignIn => 'Se connecter';

	/// fr: 'ou inscris-toi avec'
	String get or => 'ou inscris-toi avec';

	/// fr: 'S'inscrire avec Google'
	String get google => 'S\'inscrire avec Google';
}

// Path: auth.forgotPassword
class Translations$auth$forgotPassword$fr {
	Translations$auth$forgotPassword$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Mot de passe oublié'
	String get title => 'Mot de passe oublié';

	/// fr: 'Saisis ton email, on t'envoie un lien pour choisir un nouveau mot de passe.'
	String get message => 'Saisis ton email, on t\'envoie un lien pour choisir un nouveau mot de passe.';

	/// fr: 'Envoyer le lien'
	String get submit => 'Envoyer le lien';

	late final Translations$auth$forgotPassword$sent$fr sent = Translations$auth$forgotPassword$sent$fr.internal(_root);

	/// fr: 'Retour à la connexion'
	String get backToSignIn => 'Retour à la connexion';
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

	/// fr: 'Email ou mot de passe incorrect.'
	String get invalidCredentials => 'Email ou mot de passe incorrect.';

	/// fr: 'Cette adresse email n'est pas valide.'
	String get invalidEmail => 'Cette adresse email n\'est pas valide.';

	/// fr: 'Un compte existe déjà avec cet email.'
	String get emailAlreadyInUse => 'Un compte existe déjà avec cet email.';

	/// fr: 'Choisis un mot de passe plus robuste.'
	String get weakPassword => 'Choisis un mot de passe plus robuste.';

	/// fr: 'Trop de tentatives, réessaie dans quelques minutes.'
	String get tooManyRequests => 'Trop de tentatives, réessaie dans quelques minutes.';

	/// fr: 'Ce compte a été désactivé.'
	String get userDisabled => 'Ce compte a été désactivé.';

	/// fr: 'Ce compte utilise une autre méthode de connexion.'
	String get otherProvider => 'Ce compte utilise une autre méthode de connexion.';
}

// Path: common.validation
class Translations$common$validation$fr {
	Translations$common$validation$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ce champ est obligatoire.'
	String get required => 'Ce champ est obligatoire.';
}

// Path: onboarding.idea
class Translations$onboarding$idea$fr {
	Translations$onboarding$idea$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Note l'idée avant d'oublier'
	String get title => 'Note l\'idée avant d\'oublier';

	/// fr: 'Un proche parle d'un livre ou d'un jouet qui lui plaît ? Note l'idée en quelques secondes : un texte, un lien ou une photo.'
	String get body => 'Un proche parle d\'un livre ou d\'un jouet qui lui plaît ? Note l\'idée en quelques secondes : un texte, un lien ou une photo.';
}

// Path: onboarding.surprise
class Translations$onboarding$surprise$fr {
	Translations$onboarding$surprise$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Chut, c'est une surprise'
	String get title => 'Chut, c\'est une surprise';

	/// fr: 'Les idées notées pour quelqu'un restent invisibles pour lui. Toute la famille les voit, sauf la personne concernée.'
	String get body => 'Les idées notées pour quelqu\'un restent invisibles pour lui. Toute la famille les voit, sauf la personne concernée.';
}

// Path: onboarding.noDuplicate
class Translations$onboarding$noDuplicate$fr {
	Translations$onboarding$noDuplicate$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Plus jamais de doublon'
	String get title => 'Plus jamais de doublon';

	/// fr: 'Quand quelqu'un réserve un cadeau, la famille est prévenue. Chacun sait ce qui est déjà pris.'
	String get body => 'Quand quelqu\'un réserve un cadeau, la famille est prévenue. Chacun sait ce qui est déjà pris.';
}

// Path: profileSetup.errors
class Translations$profileSetup$errors$fr {
	Translations$profileSetup$errors$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Indique ton prénom.'
	String get nameRequired => 'Indique ton prénom.';
}

// Path: auth.forgotPassword.sent
class Translations$auth$forgotPassword$sent$fr {
	Translations$auth$forgotPassword$sent$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Email envoyé !'
	String get title => 'Email envoyé !';

	/// fr: 'On a envoyé un lien à '
	String get messageStart => 'On a envoyé un lien à ';

	/// fr: '. Ouvre-le pour choisir un nouveau mot de passe.'
	String get messageEnd => '. Ouvre-le pour choisir un nouveau mot de passe.';

	/// fr: 'Renvoyer l'email'
	String get resend => 'Renvoyer l\'email';

	/// fr: 'Renvoyer l'email dans $time'
	String resendIn({required Object time}) => 'Renvoyer l\'email dans ${time}';

	/// fr: 'Rien reçu ? Pense à regarder dans tes spams.'
	String get spam => 'Rien reçu ? Pense à regarder dans tes spams.';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'auth.firstNameHint' => 'Ton prénom',
			'auth.emailHint' => 'Ton email',
			'auth.passwordHint' => 'Ton mot de passe',
			'auth.confirmPasswordHint' => 'Confirme ton mot de passe',
			'auth.passwordMismatch' => 'Les mots de passe ne correspondent pas.',
			'auth.rules.minLength' => 'Au moins 8 caractères',
			'auth.rules.digit' => 'Un chiffre',
			'auth.rules.uppercase' => 'Une majuscule',
			'auth.rules.special' => 'Un caractère spécial',
			'auth.rules.notMet' => 'Le mot de passe ne respecte pas toutes les règles.',
			'auth.signIn.title' => 'Content de te revoir',
			'auth.signIn.subtitle' => 'Connecte-toi pour retrouver tes idées cadeaux.',
			'auth.signIn.submit' => 'Se connecter',
			'auth.signIn.forgotPassword' => 'Mot de passe oublié ?',
			'auth.signIn.noAccount' => 'Pas encore de compte ?',
			'auth.signIn.toRegister' => 'Créer un compte',
			'auth.signIn.or' => 'ou continue avec',
			'auth.signIn.google' => 'Se connecter avec Google',
			'auth.register.title' => 'Créer ton compte',
			'auth.register.subtitle' => 'Quelques secondes et tu pourras noter tes premières idées.',
			'auth.register.submit' => 'Créer mon compte',
			'auth.register.hasAccount' => 'Déjà un compte ?',
			'auth.register.toSignIn' => 'Se connecter',
			'auth.register.or' => 'ou inscris-toi avec',
			'auth.register.google' => 'S\'inscrire avec Google',
			'auth.forgotPassword.title' => 'Mot de passe oublié',
			'auth.forgotPassword.message' => 'Saisis ton email, on t\'envoie un lien pour choisir un nouveau mot de passe.',
			'auth.forgotPassword.submit' => 'Envoyer le lien',
			'auth.forgotPassword.sent.title' => 'Email envoyé !',
			'auth.forgotPassword.sent.messageStart' => 'On a envoyé un lien à ',
			'auth.forgotPassword.sent.messageEnd' => '. Ouvre-le pour choisir un nouveau mot de passe.',
			'auth.forgotPassword.sent.resend' => 'Renvoyer l\'email',
			'auth.forgotPassword.sent.resendIn' => ({required Object time}) => 'Renvoyer l\'email dans ${time}',
			'auth.forgotPassword.sent.spam' => 'Rien reçu ? Pense à regarder dans tes spams.',
			'auth.forgotPassword.backToSignIn' => 'Retour à la connexion',
			'common.appName' => 'MemoryGifts',
			'common.signOut' => 'Se déconnecter',
			'common.retry' => 'Réessayer',
			'common.status.available' => 'Disponible',
			'common.status.reserved' => 'Réservé',
			'common.status.bought' => 'Acheté',
			'common.status.given' => 'Offert',
			'common.error.generic' => 'Une erreur est survenue, réessaie.',
			'common.error.network' => 'Pas de connexion internet.',
			'common.error.alreadyReserved' => 'Ce cadeau vient d\'être réservé par quelqu\'un d\'autre.',
			'common.error.invalidCredentials' => 'Email ou mot de passe incorrect.',
			'common.error.invalidEmail' => 'Cette adresse email n\'est pas valide.',
			'common.error.emailAlreadyInUse' => 'Un compte existe déjà avec cet email.',
			'common.error.weakPassword' => 'Choisis un mot de passe plus robuste.',
			'common.error.tooManyRequests' => 'Trop de tentatives, réessaie dans quelques minutes.',
			'common.error.userDisabled' => 'Ce compte a été désactivé.',
			'common.error.otherProvider' => 'Ce compte utilise une autre méthode de connexion.',
			'common.validation.required' => 'Ce champ est obligatoire.',
			'common.setupStep' => ({required Object step, required Object total, required Object label}) => 'Étape ${step} sur ${total} · ${label}',
			'common.later' => 'Plus tard',
			'onboarding.idea.title' => 'Note l\'idée avant d\'oublier',
			'onboarding.idea.body' => 'Un proche parle d\'un livre ou d\'un jouet qui lui plaît ? Note l\'idée en quelques secondes : un texte, un lien ou une photo.',
			'onboarding.surprise.title' => 'Chut, c\'est une surprise',
			'onboarding.surprise.body' => 'Les idées notées pour quelqu\'un restent invisibles pour lui. Toute la famille les voit, sauf la personne concernée.',
			'onboarding.noDuplicate.title' => 'Plus jamais de doublon',
			'onboarding.noDuplicate.body' => 'Quand quelqu\'un réserve un cadeau, la famille est prévenue. Chacun sait ce qui est déjà pris.',
			'onboarding.next' => 'Suivant',
			'onboarding.skip' => 'Passer',
			'onboarding.register' => 'Créer mon compte',
			'onboarding.signIn' => 'J\'ai déjà un compte',
			'profileSetup.step' => 'Ton profil',
			'profileSetup.title' => ({required Object name}) => 'Ravi de te rencontrer, ${name} !',
			'profileSetup.titleAnonymous' => 'Ravi de te rencontrer !',
			'profileSetup.subtitle' => 'Une photo et ta date d\'anniversaire, et ta famille te reconnaîtra tout de suite.',
			'profileSetup.photo' => 'Ajouter une photo',
			'profileSetup.changePhoto' => 'Changer la photo',
			'profileSetup.camera' => 'Prendre une photo',
			'profileSetup.gallery' => 'Choisir dans la galerie',
			'profileSetup.birthday' => 'Ta date d\'anniversaire',
			'profileSetup.birthdayHint' => 'JJ / MM / AAAA',
			'profileSetup.reminder' => 'Ta famille sera prévenue un mois avant, pour avoir le temps de te trouver un beau cadeau.',
			'profileSetup.submit' => 'Continuer',
			'profileSetup.cancel' => 'Annuler',
			'profileSetup.confirm' => 'Valider',
			'profileSetup.previousMonth' => 'Mois précédent',
			'profileSetup.nextMonth' => 'Mois suivant',
			'profileSetup.errors.nameRequired' => 'Indique ton prénom.',
			'profileSetup.months.0' => 'Janvier',
			'profileSetup.months.1' => 'Février',
			'profileSetup.months.2' => 'Mars',
			'profileSetup.months.3' => 'Avril',
			'profileSetup.months.4' => 'Mai',
			'profileSetup.months.5' => 'Juin',
			'profileSetup.months.6' => 'Juillet',
			'profileSetup.months.7' => 'Août',
			'profileSetup.months.8' => 'Septembre',
			'profileSetup.months.9' => 'Octobre',
			'profileSetup.months.10' => 'Novembre',
			'profileSetup.months.11' => 'Décembre',
			'profileSetup.weekdays.0' => 'L',
			'profileSetup.weekdays.1' => 'M',
			'profileSetup.weekdays.2' => 'M',
			'profileSetup.weekdays.3' => 'J',
			'profileSetup.weekdays.4' => 'V',
			'profileSetup.weekdays.5' => 'S',
			'profileSetup.weekdays.6' => 'D',
			'session.needsGroupTitle' => ({required Object name}) => 'Bienvenue ${name} !',
			'session.needsGroupMessage' => 'Prochaine étape : rejoindre ou créer un groupe familial.',
			'session.readyTitle' => ({required Object name}) => 'Bonjour ${name}',
			'session.readyMessage' => 'L\'accueil arrive bientôt.',
			'welcome.tagline' => 'N\'oublie plus jamais une idée de cadeau',
			'welcome.signIn' => 'Se connecter',
			'welcome.register' => 'Créer un compte',
			_ => null,
		};
	}
}
