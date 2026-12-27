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
	late final Translations$appUpdate$fr appUpdate = Translations$appUpdate$fr.internal(_root);
	late final Translations$auth$fr auth = Translations$auth$fr.internal(_root);
	late final Translations$birthdays$fr birthdays = Translations$birthdays$fr.internal(_root);
	late final Translations$common$fr common = Translations$common$fr.internal(_root);
	late final Translations$family$fr family = Translations$family$fr.internal(_root);
	late final Translations$giftDetail$fr giftDetail = Translations$giftDetail$fr.internal(_root);
	late final Translations$giftForm$fr giftForm = Translations$giftForm$fr.internal(_root);
	late final Translations$giftGiven$fr giftGiven = Translations$giftGiven$fr.internal(_root);
	late final Translations$groupSetup$fr groupSetup = Translations$groupSetup$fr.internal(_root);
	late final Translations$home$fr home = Translations$home$fr.internal(_root);
	late final Translations$myProfile$fr myProfile = Translations$myProfile$fr.internal(_root);
	late final Translations$notificationCenter$fr notificationCenter = Translations$notificationCenter$fr.internal(_root);
	late final Translations$notificationsSetup$fr notificationsSetup = Translations$notificationsSetup$fr.internal(_root);
	late final Translations$onboarding$fr onboarding = Translations$onboarding$fr.internal(_root);
	late final Translations$person$fr person = Translations$person$fr.internal(_root);
	late final Translations$profileSetup$fr profileSetup = Translations$profileSetup$fr.internal(_root);
	late final Translations$reservations$fr reservations = Translations$reservations$fr.internal(_root);
	late final Translations$shell$fr shell = Translations$shell$fr.internal(_root);
	late final Translations$usefulInfo$fr usefulInfo = Translations$usefulInfo$fr.internal(_root);
	late final Translations$welcome$fr welcome = Translations$welcome$fr.internal(_root);
	late final Translations$wishes$fr wishes = Translations$wishes$fr.internal(_root);
}

// Path: appUpdate
class Translations$appUpdate$fr {
	Translations$appUpdate$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Version $version'
	String version({required Object version}) => 'Version ${version}';

	/// fr: 'Nouvelle version disponible'
	String get availableTitle => 'Nouvelle version disponible';

	/// fr: 'Une nouvelle version de MemoryGifts t'attend, avec quelques surprises.'
	String get availableMessage => 'Une nouvelle version de MemoryGifts t\'attend, avec quelques surprises.';

	/// fr: 'Mise à jour requise'
	String get requiredTitle => 'Mise à jour requise';

	/// fr: 'Cette version est nécessaire pour continuer à utiliser MemoryGifts.'
	String get requiredMessage => 'Cette version est nécessaire pour continuer à utiliser MemoryGifts.';

	/// fr: 'Quoi de neuf ?'
	String get whatsNew => 'Quoi de neuf ?';

	/// fr: 'Mettre à jour'
	String get update => 'Mettre à jour';

	/// fr: 'Plus tard'
	String get later => 'Plus tard';

	/// fr: 'Impossible d'ouvrir le lien de téléchargement.'
	String get openFailed => 'Impossible d\'ouvrir le lien de téléchargement.';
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

// Path: birthdays
class Translations$birthdays$fr {
	Translations$birthdays$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Anniversaires'
	String get title => 'Anniversaires';

	/// fr: 'Tous'
	String get all => 'Tous';

	/// fr: 'Noël'
	String get christmas => 'Noël';

	/// fr: 'Enfant'
	String get child => 'Enfant';

	/// fr: 'Toi'
	String get me => 'Toi';

	List<String> get weekdays => [
		'lundi',
		'mardi',
		'mercredi',
		'jeudi',
		'vendredi',
		'samedi',
		'dimanche',
	];
	List<String> get monthsShort => [
		'janv.',
		'févr.',
		'mars',
		'avr.',
		'mai',
		'juin',
		'juil.',
		'août',
		'sept.',
		'oct.',
		'nov.',
		'déc.',
	];
	List<String> get monthsChip => [
		'Janv.',
		'Févr.',
		'Mars',
		'Avr.',
		'Mai',
		'Juin',
		'Juil.',
		'Août',
		'Sept.',
		'Oct.',
		'Nov.',
		'Déc.',
	];

	/// fr: '$weekday $day $month'
	String date({required Object weekday, required Object day, required Object month}) => '${weekday} ${day} ${month}';

	/// fr: '$weekday $day'
	String dateThisMonth({required Object weekday, required Object day}) => '${weekday} ${day}';

	/// fr: 'Aujourd'hui'
	String get today => 'Aujourd\'hui';

	/// fr: 'Demain'
	String get tomorrow => 'Demain';

	/// fr: '$when, $date'
	String soonDate({required Object when, required Object date}) => '${when}, ${date}';

	/// fr: 'Bientôt'
	String get soonTitle => 'Bientôt';

	/// fr: 'Moins de 2 mois'
	String get soonHint => 'Moins de 2 mois';

	/// fr: 'Plus tard'
	String get laterTitle => 'Plus tard';

	/// fr: 'Jusqu'en $month $year'
	String laterHint({required Object month, required Object year}) => 'Jusqu\'en ${month} ${year}';

	/// fr: 'jour'
	String get dayOne => 'jour';

	/// fr: 'jours'
	String get dayMany => 'jours';

	/// fr: 'mois'
	String get months => 'mois';

	/// fr: '$covered sur $total couvert'
	String coveredOne({required Object covered, required Object total}) => '${covered} sur ${total} couvert';

	/// fr: '$covered sur $total couverts'
	String coveredMany({required Object covered, required Object total}) => '${covered} sur ${total} couverts';

	/// fr: 'Réservé'
	String get reserved => 'Réservé';

	/// fr: '1 idée libre'
	String get freeOne => '1 idée libre';

	/// fr: '$n idées libres'
	String freeMany({required Object n}) => '${n} idées libres';

	/// fr: 'Aucune idée'
	String get noIdea => 'Aucune idée';

	/// fr: 'Ta liste'
	String get myList => 'Ta liste';

	/// fr: 'Tu lui as réservé un cadeau'
	String get featuredReserved => 'Tu lui as réservé un cadeau';

	/// fr: 'Aucune idée pour l'instant'
	String get featuredNone => 'Aucune idée pour l\'instant';

	/// fr: 'Aucun anniversaire renseigné dans tes groupes pour l'instant.'
	String get empty => 'Aucun anniversaire renseigné dans tes groupes pour l\'instant.';

	/// fr: 'Aucun anniversaire ce mois-ci.'
	String get emptyMonth => 'Aucun anniversaire ce mois-ci.';

	/// fr: '$n ans'
	String age({required Object n}) => '${n} ans';

	/// fr: '1 an'
	String get ageOne => '1 an';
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

	/// fr: 'Étape ${step} sur ${total} : ${label}'
	String setupStep({required Object step, required Object total, required Object label}) => 'Étape ${step} sur ${total} : ${label}';

	/// fr: 'Plus tard'
	String get later => 'Plus tard';

	/// fr: 'Étape ${step} sur ${total}'
	String setupStepShort({required Object step, required Object total}) => 'Étape ${step} sur ${total}';

	/// fr: 'Retour'
	String get back => 'Retour';

	late final Translations$common$errorPage$fr errorPage = Translations$common$errorPage$fr.internal(_root);
}

// Path: family
class Translations$family$fr {
	Translations$family$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Groupes'
	String get title => 'Groupes';

	/// fr: 'Anniversaire le ${date}'
	String birthdayLine({required Object date}) => 'Anniversaire le ${date}';

	/// fr: 'Mon profil'
	String get myProfile => 'Mon profil';

	/// fr: 'Anniv. le ${date}'
	String shortBirthday({required Object date}) => 'Anniv. le ${date}';

	/// fr: '1 membre'
	String get membersOne => '1 membre';

	/// fr: '${n} membres'
	String membersMany({required Object n}) => '${n} membres';

	/// fr: 'Administrateur'
	String get roleAdmin => 'Administrateur';

	/// fr: 'Code d'invitation'
	String get inviteCode => 'Code d\'invitation';

	/// fr: 'Inviter'
	String get invite => 'Inviter';

	/// fr: 'Ouvrir le groupe ${name}'
	String openGroup({required Object name}) => 'Ouvrir le groupe ${name}';

	/// fr: 'Copier le code ${code}'
	String copyCode({required Object code}) => 'Copier le code ${code}';

	/// fr: 'Code copié'
	String get codeCopied => 'Code copié';

	/// fr: 'Rejoindre ou créer un groupe'
	String get joinOrCreate => 'Rejoindre ou créer un groupe';

	/// fr: 'Rejoindre ou créer un autre groupe'
	String get joinOrCreateAnother => 'Rejoindre ou créer un autre groupe';

	/// fr: 'Créer un groupe'
	String get createGroup => 'Créer un groupe';

	/// fr: 'Tu deviens administrateur et tu partages le code.'
	String get createGroupHint => 'Tu deviens administrateur et tu partages le code.';

	/// fr: 'Rejoindre avec un code'
	String get joinGroup => 'Rejoindre avec un code';

	/// fr: 'Un proche t'a donné un code à 6 caractères.'
	String get joinGroupHint => 'Un proche t\'a donné un code à 6 caractères.';

	/// fr: 'Tu ne fais partie d'aucun groupe pour l'instant.'
	String get noGroups => 'Tu ne fais partie d\'aucun groupe pour l\'instant.';

	/// fr: 'Enfants que tu gères'
	String get childrenTitle => 'Enfants que tu gères';

	/// fr: '${age}, anniversaire le ${date}'
	String childAge({required Object age, required Object date}) => '${age}, anniversaire le ${date}';

	/// fr: 'Avec ${name}, dans ${groups}'
	String childWith({required Object name, required Object groups}) => 'Avec ${name}, dans ${groups}';

	/// fr: 'Dans ${groups}'
	String childIn({required Object groups}) => 'Dans ${groups}';

	/// fr: '1 groupe'
	String get groupsOne => '1 groupe';

	/// fr: '${n} groupes'
	String groupsMany({required Object n}) => '${n} groupes';

	/// fr: 'Ajouter un enfant'
	String get addChild => 'Ajouter un enfant';

	/// fr: 'Réglages'
	String get settingsTitle => 'Réglages';

	/// fr: 'À propos'
	String get about => 'À propos';

	/// fr: 'Version ${version}'
	String version({required Object version}) => 'Version ${version}';

	/// fr: 'Notifications'
	String get notifications => 'Notifications';

	/// fr: 'Aucune active'
	String get activeNone => 'Aucune active';

	/// fr: '1 active'
	String get activeOne => '1 active';

	/// fr: '${n} actives'
	String activeMany({required Object n}) => '${n} actives';

	/// fr: 'Se déconnecter'
	String get signOut => 'Se déconnecter';

	late final Translations$family$group$fr group = Translations$family$group$fr.internal(_root);
	late final Translations$family$settings$fr settings = Translations$family$settings$fr.internal(_root);
	late final Translations$family$child$fr child = Translations$family$child$fr.internal(_root);
}

// Path: giftDetail
class Translations$giftDetail$fr {
	Translations$giftDetail$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Retour'
	String get back => 'Retour';

	/// fr: 'Plus d'options'
	String get more => 'Plus d\'options';

	/// fr: 'Disponible'
	String get available => 'Disponible';

	/// fr: 'Réservé par toi'
	String get reservedByMe => 'Réservé par toi';

	/// fr: 'Réservé par $name.'
	String reservedBy({required Object name}) => 'Réservé par ${name}.';

	/// fr: 'Acheté par toi'
	String get boughtByMe => 'Acheté par toi';

	/// fr: 'Acheté par $name.'
	String boughtBy({required Object name}) => 'Acheté par ${name}.';

	/// fr: 'Offert'
	String get given => 'Offert';

	/// fr: 'quelqu'un'
	String get someone => 'quelqu\'un';

	/// fr: 'Ton idée'
	String get yourIdea => 'Ton idée';

	/// fr: 'Idée de $name'
	String ideaOf({required Object name}) => 'Idée de ${name}';

	/// fr: 'Ton souhait'
	String get yourWish => 'Ton souhait';

	/// fr: 'Souhait de $name'
	String wishOf({required Object name}) => 'Souhait de ${name}';

	/// fr: 'Acheté. Il passera en « Offert » après le $date.'
	String givenAfter({required Object date}) => 'Acheté. Il passera en « Offert » après le ${date}.';

	/// fr: 'Voir sur $site'
	String seeOn({required Object site}) => 'Voir sur ${site}';

	/// fr: 'Ouvrir le lien'
	String get openLink => 'Ouvrir le lien';

	/// fr: 'Impossible d'ouvrir ce lien.'
	String get linkError => 'Impossible d\'ouvrir ce lien.';

	List<String> get steps => [
		'Disponible',
		'Réservé',
		'Acheté',
		'Offert',
	];

	/// fr: 'Secret pour $name, visible par $groups.'
	String secretGroups({required Object name, required Object groups}) => 'Secret pour ${name}, visible par ${groups}.';

	/// fr: 'Secret pour $name, partagé en privé.'
	String secretPrivate({required Object name}) => 'Secret pour ${name}, partagé en privé.';

	/// fr: 'Visible par $groups.'
	String wishGroups({required Object groups}) => 'Visible par ${groups}.';

	/// fr: 'Partagé en privé.'
	String get wishPrivate => 'Partagé en privé.';

	/// fr: 'et'
	String get and => 'et';

	/// fr: 'Je le prends'
	String get take => 'Je le prends';

	/// fr: 'Je l'ai acheté'
	String get bought => 'Je l\'ai acheté';

	/// fr: 'Je ne le prends plus'
	String get release => 'Je ne le prends plus';

	/// fr: 'C'est offert !'
	String get offered => 'C\'est offert !';

	/// fr: 'Annuler l'achat'
	String get cancelPurchase => 'Annuler l\'achat';

	/// fr: 'Modifier'
	String get edit => 'Modifier';

	/// fr: 'Supprimer'
	String get delete => 'Supprimer';

	/// fr: 'Supprimer cette idée ?'
	String get deleteIdeaTitle => 'Supprimer cette idée ?';

	/// fr: 'Supprimer ce souhait ?'
	String get deleteWishTitle => 'Supprimer ce souhait ?';

	/// fr: '« $title » disparaîtra pour tous tes proches. Cette action est définitive.'
	String deleteBody({required Object title}) => '« ${title} » disparaîtra pour tous tes proches. Cette action est définitive.';

	/// fr: 'Annuler'
	String get cancel => 'Annuler';

	/// fr: 'Supprimé'
	String get deleted => 'Supprimé';

	/// fr: 'Ce cadeau n'existe plus.'
	String get gone => 'Ce cadeau n\'existe plus.';

	List<String> get monthsShort => [
		'janv.',
		'févr.',
		'mars',
		'avr.',
		'mai',
		'juin',
		'juil.',
		'août',
		'sept.',
		'oct.',
		'nov.',
		'déc.',
	];

	/// fr: 'Pour $name'
	String forPerson({required Object name}) => 'Pour ${name}';

	/// fr: 'Pour toi'
	String get forYou => 'Pour toi';

	/// fr: 'anniversaire le $date'
	String birthdayOn({required Object date}) => 'anniversaire le ${date}';

	/// fr: 'anniversaire'
	String get birthdayOccasion => 'anniversaire';

	/// fr: 'Noël, le $date'
	String christmasOn({required Object date}) => 'Noël, le ${date}';

	/// fr: 'Noël'
	String get christmasOccasion => 'Noël';

	/// fr: 'autre occasion'
	String get otherOccasion => 'autre occasion';

	/// fr: 'Tu l'as réservé le $date, la famille est prévenue.'
	String reservedMessage({required Object date}) => 'Tu l\'as réservé le ${date}, la famille est prévenue.';

	/// fr: 'Tu l'as réservé, la famille est prévenue.'
	String get reservedNowMessage => 'Tu l\'as réservé, la famille est prévenue.';

	/// fr: 'Il a été offert.'
	String get givenMessage => 'Il a été offert.';

	/// fr: 'Ta note'
	String get yourNote => 'Ta note';

	/// fr: 'Note de $name'
	String noteOf({required Object name}) => 'Note de ${name}';
}

// Path: giftForm
class Translations$giftForm$fr {
	Translations$giftForm$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Retour'
	String get back => 'Retour';

	/// fr: 'Nouvelle idée'
	String get newIdea => 'Nouvelle idée';

	/// fr: 'Nouveau souhait'
	String get newWish => 'Nouveau souhait';

	/// fr: 'Modifier l'idée'
	String get editIdea => 'Modifier l\'idée';

	/// fr: 'Modifier le souhait'
	String get editWish => 'Modifier le souhait';

	/// fr: 'Enregistrer les modifications'
	String get saveChanges => 'Enregistrer les modifications';

	/// fr: 'Modifications enregistrées'
	String get savedChanges => 'Modifications enregistrées';

	/// fr: 'Obligatoire'
	String get required => 'Obligatoire';

	/// fr: 'Facultatif'
	String get optional => 'Facultatif';

	/// fr: 'Pour qui ?'
	String get forWho => 'Pour qui ?';

	/// fr: 'Pour moi'
	String get forMe => 'Pour moi';

	/// fr: 'enfant'
	String get child => 'enfant';

	/// fr: 'Choisis pour qui est ce cadeau.'
	String get recipientError => 'Choisis pour qui est ce cadeau.';

	/// fr: 'Idée secrète : $name ne la verra jamais'
	String secretIdea({required Object name}) => 'Idée secrète : ${name} ne la verra jamais';

	/// fr: 'Ton souhait : tes proches ne te diront pas qui l'a pris'
	String get wishNote => 'Ton souhait : tes proches ne te diront pas qui l\'a pris';

	/// fr: 'Titre'
	String get title => 'Titre';

	/// fr: 'Ex. Draisienne en bois'
	String get titleHint => 'Ex. Draisienne en bois';

	/// fr: 'Ajoute un titre.'
	String get titleError => 'Ajoute un titre.';

	/// fr: 'Photo'
	String get photo => 'Photo';

	/// fr: 'Prendre une photo'
	String get takePhoto => 'Prendre une photo';

	/// fr: 'Galerie'
	String get gallery => 'Galerie';

	/// fr: 'Retirer la photo'
	String get removePhoto => 'Retirer la photo';

	/// fr: 'Lien'
	String get link => 'Lien';

	/// fr: 'Colle un lien'
	String get linkHint => 'Colle un lien';

	/// fr: 'Prix indicatif'
	String get price => 'Prix indicatif';

	/// fr: 'Prix invalide.'
	String get priceError => 'Prix invalide.';

	/// fr: 'Occasion'
	String get occasion => 'Occasion';

	/// fr: 'Anniv.'
	String get birthday => 'Anniv.';

	/// fr: 'Noël'
	String get christmas => 'Noël';

	/// fr: 'Autre'
	String get other => 'Autre';

	/// fr: 'Note'
	String get note => 'Note';

	/// fr: 'Taille, couleur, où l'acheter…'
	String get noteHint => 'Taille, couleur, où l\'acheter…';

	/// fr: 'Qui peut la voir ?'
	String get whoSeesIdea => 'Qui peut la voir ?';

	/// fr: 'Qui peut le voir ?'
	String get whoSeesWish => 'Qui peut le voir ?';

	/// fr: 'Groupes'
	String get groups => 'Groupes';

	/// fr: 'Privé'
	String get private => 'Privé';

	/// fr: '$n membre'
	String membersOne({required Object n}) => '${n} membre';

	/// fr: '$n membres'
	String membersMany({required Object n}) => '${n} membres';

	/// fr: 'Par défaut : les groupes que tu partages avec $name.'
	String groupsDefault({required Object name}) => 'Par défaut : les groupes que tu partages avec ${name}.';

	/// fr: 'Par défaut : tous tes groupes.'
	String get groupsDefaultMine => 'Par défaut : tous tes groupes.';

	/// fr: 'Coche au moins un groupe.'
	String get groupsError => 'Coche au moins un groupe.';

	/// fr: 'Seuls toi et les personnes cochées verront cette idée. $name n'est pas dans la liste.'
	String privateHint({required Object name}) => 'Seuls toi et les personnes cochées verront cette idée. ${name} n\'est pas dans la liste.';

	/// fr: 'Seuls toi et les personnes cochées verront ce souhait.'
	String get privateHintMine => 'Seuls toi et les personnes cochées verront ce souhait.';

	/// fr: 'Personne d'autre dans tes groupes pour l'instant.'
	String get nobodyToInvite => 'Personne d\'autre dans tes groupes pour l\'instant.';

	/// fr: 'Enregistrer l'idée'
	String get saveIdea => 'Enregistrer l\'idée';

	/// fr: 'Enregistrer le souhait'
	String get saveWish => 'Enregistrer le souhait';

	/// fr: 'Idée enregistrée'
	String get savedIdea => 'Idée enregistrée';

	/// fr: 'Souhait enregistré'
	String get savedWish => 'Souhait enregistré';

	/// fr: 'Rempli depuis le lien'
	String get filledFromLink => 'Rempli depuis le lien';

	/// fr: 'Auto'
	String get auto => 'Auto';

	/// fr: 'Prix'
	String get priceShort => 'Prix';

	/// fr: 'Ex. : Liseuse noire'
	String get linkTitleHint => 'Ex. : Liseuse noire';

	/// fr: 'Aperçu indisponible, ajoute un titre'
	String get previewUnavailable => 'Aperçu indisponible, ajoute un titre';

	/// fr: 'Effacer le lien'
	String get clearLink => 'Effacer le lien';

	/// fr: 'Aucun lien trouvé dans ce partage.'
	String get noLinkShared => 'Aucun lien trouvé dans ce partage.';

	/// fr: 'Fermer'
	String get close => 'Fermer';

	/// fr: 'Tu as trouvé l'idée sur un site ?'
	String get linkBannerTitle => 'Tu as trouvé l\'idée sur un site ?';

	/// fr: 'Colle le lien, on remplit le titre, la photo et le prix.'
	String get linkBannerSubtitle => 'Colle le lien, on remplit le titre, la photo et le prix.';

	/// fr: 'Coller'
	String get paste => 'Coller';

	/// fr: 'Aucun lien dans le presse-papiers.'
	String get noLinkPasted => 'Aucun lien dans le presse-papiers.';

	/// fr: 'Ex. 30'
	String get priceHint => 'Ex. 30';

	/// fr: 'Photo ajoutée'
	String get filledPhotoOnly => 'Photo ajoutée';

	/// fr: 'Titre ajouté'
	String get filledTitleOnly => 'Titre ajouté';

	/// fr: 'Prix ajouté'
	String get filledPriceOnly => 'Prix ajouté';

	/// fr: '$items ajoutés'
	String filledMany({required Object items}) => '${items} ajoutés';

	/// fr: 'photo'
	String get filledPhoto => 'photo';

	/// fr: 'titre'
	String get filledTitle => 'titre';

	/// fr: 'prix'
	String get filledPrice => 'prix';

	/// fr: 'et'
	String get and => 'et';

	/// fr: 'Vérifie-le ci-dessous'
	String get checkOne => 'Vérifie-le ci-dessous';

	/// fr: 'Vérifie-les ci-dessous'
	String get checkMany => 'Vérifie-les ci-dessous';

	/// fr: 'Photo du site'
	String get sitePhoto => 'Photo du site';

	/// fr: 'Ta photo'
	String get yourPhoto => 'Ta photo';

	/// fr: 'Changer'
	String get change => 'Changer';

	/// fr: 'Modifier'
	String get edit => 'Modifier';

	/// fr: 'Tous tes groupes'
	String get allGroups => 'Tous tes groupes';

	/// fr: '1 groupe'
	String get someGroupsOne => '1 groupe';

	/// fr: '$n groupes'
	String someGroupsMany({required Object n}) => '${n} groupes';

	/// fr: 'Aucun groupe'
	String get noGroup => 'Aucun groupe';

	/// fr: 'Privé'
	String get privateTitle => 'Privé';

	/// fr: 'Toi et 1 personne.'
	String get privateOne => 'Toi et 1 personne.';

	/// fr: 'Toi et $n personnes.'
	String privateMany({required Object n}) => 'Toi et ${n} personnes.';

	/// fr: 'Toi seulement.'
	String get privateNone => 'Toi seulement.';

	/// fr: 'Jamais visible par $name.'
	String neverSeenBy({required Object name}) => 'Jamais visible par ${name}.';
}

// Path: giftGiven
class Translations$giftGiven$fr {
	Translations$giftGiven$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Fermer'
	String get close => 'Fermer';

	/// fr: 'Cadeau offert !'
	String get title => 'Cadeau offert !';

	/// fr: 'Anniversaire de $name'
	String birthdayChip({required Object name}) => 'Anniversaire de ${name}';

	/// fr: 'Noël de $name'
	String christmasChip({required Object name}) => 'Noël de ${name}';

	/// fr: 'Pour $name'
	String otherChip({required Object name}) => 'Pour ${name}';

	/// fr: 'Joyeux anniversaire à $name ! « $gift » rejoint tes cadeaux offerts.'
	String birthdayMessage({required Object name, required Object gift}) => 'Joyeux anniversaire à ${name} ! « ${gift} » rejoint tes cadeaux offerts.';

	/// fr: 'Joyeux Noël à $name ! « $gift » rejoint tes cadeaux offerts.'
	String christmasMessage({required Object name, required Object gift}) => 'Joyeux Noël à ${name} ! « ${gift} » rejoint tes cadeaux offerts.';

	/// fr: 'Belle attention pour $name ! « $gift » rejoint tes cadeaux offerts.'
	String otherMessage({required Object name, required Object gift}) => 'Belle attention pour ${name} ! « ${gift} » rejoint tes cadeaux offerts.';

	/// fr: 'Réservé le $date, offert aujourd'hui'
	String reservedThenGiven({required Object date}) => 'Réservé le ${date}, offert aujourd\'hui';

	/// fr: 'Offert aujourd'hui'
	String get givenToday => 'Offert aujourd\'hui';

	/// fr: 'Voir mes autres réservations'
	String get seeReservations => 'Voir mes autres réservations';
}

// Path: groupSetup
class Translations$groupSetup$fr {
	Translations$groupSetup$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ta famille'
	String get step => 'Ta famille';

	late final Translations$groupSetup$choice$fr choice = Translations$groupSetup$choice$fr.internal(_root);
	late final Translations$groupSetup$create$fr create = Translations$groupSetup$create$fr.internal(_root);
	late final Translations$groupSetup$join$fr join = Translations$groupSetup$join$fr.internal(_root);
	late final Translations$groupSetup$ready$fr ready = Translations$groupSetup$ready$fr.internal(_root);
}

// Path: home
class Translations$home$fr {
	Translations$home$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Bonjour $name'
	String greetingMorning({required Object name}) => 'Bonjour ${name}';

	/// fr: 'Bonsoir $name'
	String greetingEvening({required Object name}) => 'Bonsoir ${name}';

	/// fr: 'Notifications'
	String get notifications => 'Notifications';

	/// fr: 'Mon profil'
	String get profile => 'Mon profil';

	/// fr: 'Note une idée…'
	String get quickNote => 'Note une idée…';

	/// fr: 'Aujourd'hui'
	String get today => 'Aujourd\'hui';

	/// fr: 'Demain'
	String get tomorrow => 'Demain';

	/// fr: 'Dans $n jours'
	String inDays({required Object n}) => 'Dans ${n} jours';

	/// fr: 'Prochains anniversaires'
	String get upcoming => 'Prochains anniversaires';

	/// fr: 'Aucun anniversaire renseigné dans tes groupes pour l'instant.'
	String get noBirthdays => 'Aucun anniversaire renseigné dans tes groupes pour l\'instant.';

	/// fr: 'Bonjour'
	String get greetingAnonymous => 'Bonjour';

	/// fr: 'Qui veux-tu gâter ?'
	String get title => 'Qui veux-tu gâter ?';

	/// fr: 'Anniversaire de $name'
	String birthdayOf({required Object name}) => 'Anniversaire de ${name}';

	/// fr: 'Dans $n mois'
	String inMonths({required Object n}) => 'Dans ${n} mois';

	/// fr: 'Aucune idée pour l'instant'
	String get availableNone => 'Aucune idée pour l\'instant';

	/// fr: '1 idée disponible'
	String get availableOne => '1 idée disponible';

	/// fr: '$n idées disponibles'
	String availableMany({required Object n}) => '${n} idées disponibles';

	/// fr: 'Aucune idée'
	String get ideasNone => 'Aucune idée';

	/// fr: '1 idée dispo'
	String get ideasOne => '1 idée dispo';

	/// fr: '$n idées dispo'
	String ideasMany({required Object n}) => '${n} idées dispo';

	/// fr: 'Tout voir'
	String get seeAll => 'Tout voir';

	/// fr: '$day $month'
	String dateOf({required Object day, required Object month}) => '${day} ${month}';

	/// fr: 'Coller un lien'
	String get pasteLinkTitle => 'Coller un lien';

	/// fr: 'On remplit l'idée pour toi à partir de la page.'
	String get pasteLinkSubtitle => 'On remplit l\'idée pour toi à partir de la page.';

	/// fr: 'Lien copié'
	String get copiedLink => 'Lien copié';

	/// fr: 'Utiliser'
	String get useLink => 'Utiliser';

	/// fr: 'ou colle-le ici'
	String get orPasteHere => 'ou colle-le ici';

	/// fr: 'https://…'
	String get linkFieldHint => 'https://…';

	/// fr: 'Continuer'
	String get kContinue => 'Continuer';

	/// fr: 'C'est l'anniversaire de $name'
	String heroNow({required Object name}) => 'C\'est l\'anniversaire de ${name}';

	/// fr: '$when, $date'
	String heroDate({required Object when, required Object date}) => '${when}, ${date}';

	/// fr: 'Tu as réservé un cadeau, pense à l'acheter.'
	String get reservedToBuy => 'Tu as réservé un cadeau, pense à l\'acheter.';

	/// fr: 'Tu as réservé un cadeau, pense à l'emballer.'
	String get reservedToWrap => 'Tu as réservé un cadeau, pense à l\'emballer.';

	/// fr: 'Voir sa liste'
	String get seeList => 'Voir sa liste';

	/// fr: 'Noël dans $n jours'
	String christmasIn({required Object n}) => 'Noël dans ${n} jours';

	/// fr: 'Noël, c'est demain'
	String get christmasTomorrow => 'Noël, c\'est demain';

	/// fr: 'Joyeux Noël !'
	String get christmasToday => 'Joyeux Noël !';

	/// fr: '25 déc.'
	String get christmasDate => '25 déc.';

	/// fr: '$covered personne sur $total a son cadeau'
	String christmasCoveredOne({required Object covered, required Object total}) => '${covered} personne sur ${total} a son cadeau';

	/// fr: '$covered personnes sur $total ont leur cadeau'
	String christmasCoveredMany({required Object covered, required Object total}) => '${covered} personnes sur ${total} ont leur cadeau';

	/// fr: '$name n'a aucune idée'
	String noIdeaTitle({required Object name}) => '${name} n\'a aucune idée';

	/// fr: 'Note la première'
	String get noIdeaHint => 'Note la première';

	/// fr: 'Ajouter'
	String get add => 'Ajouter';

	/// fr: '1 réservation'
	String get reservationCountOne => '1 réservation';

	/// fr: '$n réservations'
	String reservationCountMany({required Object n}) => '${n} réservations';

	/// fr: '0 réservation'
	String get reservationCountNone => '0 réservation';

	/// fr: 'À acheter'
	String get toBuy => 'À acheter';

	/// fr: 'Tout est acheté'
	String get allBought => 'Tout est acheté';

	/// fr: 'Rien encore'
	String get nothingReserved => 'Rien encore';

	/// fr: '1 souhait'
	String get wishCountOne => '1 souhait';

	/// fr: '$n souhaits'
	String wishCountMany({required Object n}) => '${n} souhaits';

	/// fr: '0 souhait'
	String get wishCountNone => '0 souhait';

	/// fr: 'À compléter'
	String get toComplete => 'À compléter';

	/// fr: 'Voir ma liste'
	String get myList => 'Voir ma liste';

	/// fr: '1 idée libre'
	String get freeIdeasOne => '1 idée libre';

	/// fr: '$n idées libres'
	String freeIdeasMany({required Object n}) => '${n} idées libres';

	/// fr: 'Cadeau réservé'
	String get giftReserved => 'Cadeau réservé';

	/// fr: 'Dans la famille'
	String get familyTitle => 'Dans la famille';

	/// fr: 'a réservé une idée pour $name'
	String activityReserved({required Object name}) => 'a réservé une idée pour ${name}';

	/// fr: 'a ajouté 1 souhait à sa liste'
	String get activityWishesOne => 'a ajouté 1 souhait à sa liste';

	/// fr: 'a ajouté $n souhaits à sa liste'
	String activityWishesMany({required Object n}) => 'a ajouté ${n} souhaits à sa liste';

	/// fr: 'a ajouté une idée pour $name'
	String activityIdeaOne({required Object name}) => 'a ajouté une idée pour ${name}';

	/// fr: 'a ajouté $n idées pour $name'
	String activityIdeasMany({required Object n, required Object name}) => 'a ajouté ${n} idées pour ${name}';

	/// fr: 'À l'instant'
	String get agoNow => 'À l\'instant';

	/// fr: 'Il y a $n min'
	String agoMinutes({required Object n}) => 'Il y a ${n} min';

	/// fr: 'Il y a $n h'
	String agoHours({required Object n}) => 'Il y a ${n} h';

	/// fr: 'Hier'
	String get agoYesterday => 'Hier';

	/// fr: 'Il y a $n jours'
	String agoDays({required Object n}) => 'Il y a ${n} jours';

	/// fr: 'Aucune idée libre'
	String get freeIdeasNone => 'Aucune idée libre';

	/// fr: 'Rien de nouveau dans la famille ces 30 derniers jours.'
	String get familyEmpty => 'Rien de nouveau dans la famille ces 30 derniers jours.';
}

// Path: myProfile
class Translations$myProfile$fr {
	Translations$myProfile$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Mon profil'
	String get title => 'Mon profil';

	/// fr: 'Photo de profil'
	String get photoTitle => 'Photo de profil';

	/// fr: 'Prendre une photo'
	String get takePhoto => 'Prendre une photo';

	/// fr: 'Choisir dans la galerie'
	String get gallery => 'Choisir dans la galerie';

	/// fr: 'Retirer la photo'
	String get removePhoto => 'Retirer la photo';

	/// fr: 'Prénom'
	String get firstName => 'Prénom';

	/// fr: 'Ton prénom'
	String get firstNameHint => 'Ton prénom';

	/// fr: 'Ajoute ton prénom.'
	String get nameRequired => 'Ajoute ton prénom.';

	/// fr: 'Date d'anniversaire'
	String get birthday => 'Date d\'anniversaire';

	/// fr: 'Ta famille reçoit un rappel 30 et 7 jours avant.'
	String get reminder => 'Ta famille reçoit un rappel 30 et 7 jours avant.';

	/// fr: 'Email'
	String get email => 'Email';

	/// fr: 'Enregistrer'
	String get save => 'Enregistrer';

	/// fr: 'Profil enregistré'
	String get saved => 'Profil enregistré';

	/// fr: 'Mon compte'
	String get accountTab => 'Mon compte';

	/// fr: 'Infos utiles'
	String get infoTab => 'Infos utiles';

	/// fr: 'Anniversaire le $date'
	String birthdayLine({required Object date}) => 'Anniversaire le ${date}';

	/// fr: 'Connecté avec Google'
	String get googleConnected => 'Connecté avec Google';

	/// fr: 'Connecté avec ton email'
	String get emailConnected => 'Connecté avec ton email';

	/// fr: 'Ta famille voit ces infos pour choisir le bon cadeau.'
	String get familySees => 'Ta famille voit ces infos pour choisir le bon cadeau.';

	/// fr: 'Écris comme tu veux : M, 38, 12 ans…'
	String get sizesHint => 'Écris comme tu veux : M, 38, 12 ans…';

	/// fr: 'haut $value'
	String topValue({required Object value}) => 'haut ${value}';

	/// fr: 'bas $value'
	String bottomValue({required Object value}) => 'bas ${value}';

	/// fr: 'pointure $value'
	String shoesValue({required Object value}) => 'pointure ${value}';

	/// fr: 'Infos enregistrées'
	String get infoSaved => 'Infos enregistrées';
}

// Path: notificationCenter
class Translations$notificationCenter$fr {
	Translations$notificationCenter$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Notifications'
	String get title => 'Notifications';

	/// fr: 'Tout marquer lu'
	String get markAllRead => 'Tout marquer lu';

	/// fr: 'Réglages des notifications'
	String get settings => 'Réglages des notifications';

	/// fr: 'Aujourd'hui'
	String get today => 'Aujourd\'hui';

	/// fr: 'Cette semaine'
	String get thisWeek => 'Cette semaine';

	/// fr: 'Plus tôt'
	String get earlier => 'Plus tôt';

	/// fr: 'Hier'
	String get yesterday => 'Hier';

	List<String> get weekdaysShort => [
		'Lun.',
		'Mar.',
		'Mer.',
		'Jeu.',
		'Ven.',
		'Sam.',
		'Dim.',
	];
	List<String> get monthsShort => [
		'janv.',
		'févr.',
		'mars',
		'avr.',
		'mai',
		'juin',
		'juil.',
		'août',
		'sept.',
		'oct.',
		'nov.',
		'déc.',
	];

	/// fr: '$day $month'
	String dateOf({required Object day, required Object month}) => '${day} ${month}';

	/// fr: 'Les notifications de plus de 30 jours sont effacées.'
	String get retention => 'Les notifications de plus de 30 jours sont effacées.';

	/// fr: 'Rien de neuf pour l'instant'
	String get emptyTitle => 'Rien de neuf pour l\'instant';

	/// fr: 'Tu verras ici les anniversaires qui approchent et les cadeaux réservés par ta famille.'
	String get emptyMessage => 'Tu verras ici les anniversaires qui approchent et les cadeaux réservés par ta famille.';

	/// fr: 'Régler mes notifications'
	String get emptyAction => 'Régler mes notifications';

	/// fr: 'Non lue'
	String get unread => 'Non lue';

	/// fr: 'Voir'
	String get see => 'Voir';

	/// fr: 'Cette personne n'est plus dans tes groupes.'
	String get personGone => 'Cette personne n\'est plus dans tes groupes.';
}

// Path: notificationsSetup
class Translations$notificationsSetup$fr {
	Translations$notificationsSetup$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Notifications'
	String get step => 'Notifications';

	/// fr: 'Ne rate aucun anniversaire'
	String get title => 'Ne rate aucun anniversaire';

	/// fr: 'Active les notifications pour être prévenu au bon moment.'
	String get subtitle => 'Active les notifications pour être prévenu au bon moment.';

	/// fr: 'Un anniversaire approche'
	String get birthdayTitle => 'Un anniversaire approche';

	/// fr: 'Un mois avant, pour trouver le bon cadeau'
	String get birthdayBody => 'Un mois avant, pour trouver le bon cadeau';

	/// fr: 'Un cadeau est réservé'
	String get reservedTitle => 'Un cadeau est réservé';

	/// fr: 'Pour ne jamais offrir la même chose'
	String get reservedBody => 'Pour ne jamais offrir la même chose';

	/// fr: 'Tu pourras les régler à tout moment dans ton profil.'
	String get note => 'Tu pourras les régler à tout moment dans ton profil.';

	/// fr: 'Activer les notifications'
	String get enable => 'Activer les notifications';

	/// fr: 'Pas maintenant'
	String get notNow => 'Pas maintenant';

	/// fr: 'Un cadeau se libère'
	String get releasedTitle => 'Un cadeau se libère';

	/// fr: 'Quand quelqu'un ne le prend plus'
	String get releasedBody => 'Quand quelqu\'un ne le prend plus';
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

// Path: person
class Translations$person$fr {
	Translations$person$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Retour'
	String get back => 'Retour';

	/// fr: 'Je le prends'
	String get take => 'Je le prends';

	/// fr: 'Réservé par toi'
	String get reservedByMe => 'Réservé par toi';

	/// fr: 'Réservé par $name'
	String reservedBy({required Object name}) => 'Réservé par ${name}';

	/// fr: 'Déjà réservé'
	String get reservedAnonymous => 'Déjà réservé';

	/// fr: 'Acheté par toi'
	String get boughtByMe => 'Acheté par toi';

	/// fr: 'Déjà acheté'
	String get boughtOther => 'Déjà acheté';

	/// fr: 'Ta liste de souhaits est vide.'
	String get emptyMine => 'Ta liste de souhaits est vide.';

	/// fr: 'Ajouter une idée pour $name'
	String addFor({required Object name}) => 'Ajouter une idée pour ${name}';

	/// fr: 'Ajouter un souhait'
	String get addWish => 'Ajouter un souhait';

	/// fr: 'jour'
	String get dayOne => 'jour';

	/// fr: 'jours'
	String get dayMany => 'jours';

	/// fr: 'Plus d'options'
	String get more => 'Plus d\'options';

	/// fr: 'Page secrète, $name ne la voit jamais'
	String secret({required Object name}) => 'Page secrète, ${name} ne la voit jamais';

	/// fr: 'Tes proches voient tes souhaits, mais qui les offre reste une surprise'
	String get mine => 'Tes proches voient tes souhaits, mais qui les offre reste une surprise';

	/// fr: 'Enfant'
	String get childTag => 'Enfant';

	/// fr: '$age le $date'
	String birthdayAge({required Object age, required Object date}) => '${age} le ${date}';

	/// fr: 'Anniversaire le $date'
	String birthdayOn({required Object date}) => 'Anniversaire le ${date}';

	/// fr: 'Aujourd'hui'
	String get todayValue => 'Aujourd\'hui';

	/// fr: 'c'est son anniversaire'
	String get todayTheirs => 'c\'est son anniversaire';

	/// fr: 'c'est ton anniversaire'
	String get todayMine => 'c\'est ton anniversaire';

	/// fr: 'avant son anniversaire'
	String get beforeTheirs => 'avant son anniversaire';

	/// fr: 'avant ton anniversaire'
	String get beforeMine => 'avant ton anniversaire';

	/// fr: '$reserved sur $total'
	String reservedValue({required Object reserved, required Object total}) => '${reserved} sur ${total}';

	/// fr: 'idée déjà réservée'
	String get reservedLabelOne => 'idée déjà réservée';

	/// fr: 'idées déjà réservées'
	String get reservedLabelMany => 'idées déjà réservées';

	/// fr: 'dans ta liste'
	String get wishesLabel => 'dans ta liste';

	/// fr: 'À prendre'
	String get toTake => 'À prendre';

	/// fr: 'Déjà réservé'
	String get alreadyReserved => 'Déjà réservé';

	/// fr: 'Tes souhaits'
	String get myWishes => 'Tes souhaits';

	/// fr: '1 idée'
	String get ideasCountOne => '1 idée';

	/// fr: '$n idées'
	String ideasCountMany({required Object n}) => '${n} idées';

	/// fr: '1 souhait'
	String get wishesCountOne => '1 souhait';

	/// fr: '$n souhaits'
	String wishesCountMany({required Object n}) => '${n} souhaits';

	/// fr: 'son souhait'
	String get originWishLower => 'son souhait';

	/// fr: 'ton souhait'
	String get originMyWishLower => 'ton souhait';

	/// fr: 'ton idée'
	String get originMineLower => 'ton idée';

	/// fr: 'idée de $name'
	String originOfLower({required Object name}) => 'idée de ${name}';

	/// fr: 'Disponible'
	String get availableChip => 'Disponible';

	/// fr: 'Haut $size'
	String sizeTop({required Object size}) => 'Haut ${size}';

	/// fr: 'Bas $size'
	String sizeBottom({required Object size}) => 'Bas ${size}';

	/// fr: 'Pointure $size'
	String sizeShoes({required Object size}) => 'Pointure ${size}';

	/// fr: 'Aucune idée pour l'instant. Ajoute la première !'
	String get emptyIdeas => 'Aucune idée pour l\'instant. Ajoute la première !';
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

// Path: reservations
class Translations$reservations$fr {
	Translations$reservations$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'À offrir'
	String get title => 'À offrir';

	/// fr: 'Tes réservations'
	String get subtitle => 'Tes réservations';

	/// fr: 'À acheter'
	String get tabToBuy => 'À acheter';

	/// fr: 'Achetés'
	String get tabBought => 'Achetés';

	/// fr: 'Offerts'
	String get tabGiven => 'Offerts';

	/// fr: 'Pour $name'
	String forName({required Object name}) => 'Pour ${name}';

	/// fr: 'un proche'
	String get someone => 'un proche';

	/// fr: 'Noël'
	String get christmas => 'Noël';

	/// fr: 'Anniv.'
	String get birthday => 'Anniv.';

	/// fr: 'Événement'
	String get other => 'Événement';

	/// fr: '$occasion, aujourd'hui'
	String chipToday({required Object occasion}) => '${occasion}, aujourd\'hui';

	/// fr: '$occasion, demain'
	String chipTomorrow({required Object occasion}) => '${occasion}, demain';

	/// fr: '$occasion, dans $n j'
	String chipDays({required Object occasion, required Object n}) => '${occasion}, dans ${n} j';

	/// fr: 'Le $date'
	String chipDate({required Object date}) => 'Le ${date}';

	/// fr: 'Offert'
	String get givenBadge => 'Offert';

	/// fr: 'J'ai acheté'
	String get markBought => 'J\'ai acheté';

	/// fr: 'C'est offert'
	String get markGiven => 'C\'est offert';

	/// fr: 'Ouvrir le lien'
	String get openLink => 'Ouvrir le lien';

	/// fr: 'Anniversaire de $name'
	String bannerBirthday({required Object name}) => 'Anniversaire de ${name}';

	/// fr: 'Noël de $name'
	String bannerChristmas({required Object name}) => 'Noël de ${name}';

	/// fr: 'Pour $name'
	String bannerOther({required Object name}) => 'Pour ${name}';

	/// fr: '$gift, à offrir aujourd'hui'
	String bannerToday({required Object gift}) => '${gift}, à offrir aujourd\'hui';

	/// fr: '$gift, à offrir demain'
	String bannerTomorrow({required Object gift}) => '${gift}, à offrir demain';

	/// fr: 'Offert'
	String get bannerAction => 'Offert';

	/// fr: 'C'est noté, cadeau acheté.'
	String get boughtDone => 'C\'est noté, cadeau acheté.';

	/// fr: 'Rien à acheter pour l'instant'
	String get emptyTitle => 'Rien à acheter pour l\'instant';

	/// fr: 'Quand tu réserves un cadeau pour un proche, il apparaît ici pour que tu n'oublies pas de l'acheter.'
	String get emptyBody => 'Quand tu réserves un cadeau pour un proche, il apparaît ici pour que tu n\'oublies pas de l\'acheter.';

	/// fr: 'Voir les idées de ma famille'
	String get emptyAction => 'Voir les idées de ma famille';

	/// fr: 'Rien à acheter pour l'instant.'
	String get emptyToBuy => 'Rien à acheter pour l\'instant.';

	/// fr: 'Aucun cadeau acheté en attente d'être offert.'
	String get emptyBought => 'Aucun cadeau acheté en attente d\'être offert.';

	/// fr: 'Aucun cadeau offert pour l'instant.'
	String get emptyGiven => 'Aucun cadeau offert pour l\'instant.';
}

// Path: shell
class Translations$shell$fr {
	Translations$shell$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Accueil'
	String get home => 'Accueil';

	/// fr: 'À offrir'
	String get reservations => 'À offrir';

	/// fr: 'Souhaits'
	String get wishes => 'Souhaits';

	/// fr: 'Groupes'
	String get groups => 'Groupes';

	/// fr: 'Noter une idée'
	String get add => 'Noter une idée';

	/// fr: 'Bientôt disponible'
	String get comingSoon => 'Bientôt disponible';
}

// Path: usefulInfo
class Translations$usefulInfo$fr {
	Translations$usefulInfo$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Haut'
	String get top => 'Haut';

	/// fr: 'Bas'
	String get bottom => 'Bas';

	/// fr: 'Pointure'
	String get shoes => 'Pointure';

	/// fr: 'Bon à savoir'
	String get goodToKnow => 'Bon à savoir';

	/// fr: 'Bon à savoir pour $name'
	String goodToKnowFor({required Object name}) => 'Bon à savoir pour ${name}';

	/// fr: 'Tout voir'
	String get seeAll => 'Tout voir';

	/// fr: 'Tailles'
	String get sizes => 'Tailles';

	/// fr: 'Couleurs préférées'
	String get colorsTitle => 'Couleurs préférées';

	/// fr: 'Allergies et à éviter'
	String get allergiesTitle => 'Allergies et à éviter';

	/// fr: 'A déjà'
	String get ownedTitle => 'A déjà';

	/// fr: 'A déjà : $item'
	String ownedShort({required Object item}) => 'A déjà : ${item}';

	/// fr: 'A déjà : $item +$n'
	String ownedMore({required Object item, required Object n}) => 'A déjà : ${item} +${n}';

	/// fr: 'Mes infos utiles'
	String get ownTitle => 'Mes infos utiles';

	/// fr: 'Ses infos utiles'
	String get childTitle => 'Ses infos utiles';

	/// fr: 'Visible par ta famille'
	String get visibleToFamily => 'Visible par ta famille';

	/// fr: 'Pour que tes proches tombent juste à chaque cadeau. Tout est facultatif.'
	String get ownSubtitle => 'Pour que tes proches tombent juste à chaque cadeau. Tout est facultatif.';

	/// fr: 'Pour que la famille tombe juste à chaque cadeau. Tout est facultatif.'
	String get childSubtitle => 'Pour que la famille tombe juste à chaque cadeau. Tout est facultatif.';

	/// fr: 'Mes tailles'
	String get ownSizes => 'Mes tailles';

	/// fr: 'Ses tailles'
	String get childSizes => 'Ses tailles';

	/// fr: 'Mes couleurs préférées'
	String get ownColors => 'Mes couleurs préférées';

	/// fr: 'Ses couleurs préférées'
	String get childColors => 'Ses couleurs préférées';

	/// fr: 'Parfums, aliments, matières…'
	String get allergiesHint => 'Parfums, aliments, matières…';

	/// fr: 'Ex. : fruits à coque, laine…'
	String get allergyPrompt => 'Ex. : fruits à coque, laine…';

	/// fr: 'J'ai déjà…'
	String get ownOwned => 'J\'ai déjà…';

	/// fr: 'A déjà…'
	String get childOwned => 'A déjà…';

	/// fr: 'Pour éviter les doublons'
	String get ownedHint => 'Pour éviter les doublons';

	/// fr: 'Ex. : machine à café, Kindle…'
	String get ownedPrompt => 'Ex. : machine à café, Kindle…';

	/// fr: 'Ajouter'
	String get add => 'Ajouter';

	/// fr: 'Retirer $item'
	String remove({required Object item}) => 'Retirer ${item}';

	/// fr: 'Terminé'
	String get done => 'Terminé';

	Map<String, String> get colorNames => {
		'navy': 'Bleu nuit',
		'sky': 'Bleu ciel',
		'forest': 'Vert sapin',
		'khaki': 'Kaki',
		'camel': 'Camel',
		'beige': 'Beige',
		'black': 'Noir',
		'grey': 'Gris',
		'white': 'Blanc',
		'red': 'Rouge',
		'burgundy': 'Bordeaux',
		'pink': 'Rose',
		'lavender': 'Lavande',
		'mustard': 'Moutarde',
		'orange': 'Orange',
		'gold': 'Doré',
	};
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

// Path: wishes
class Translations$wishes$fr {
	Translations$wishes$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Mes souhaits'
	String get title => 'Mes souhaits';

	/// fr: 'Ta famille voit ta liste, jamais qui réserve.'
	String get subtitle => 'Ta famille voit ta liste, jamais qui réserve.';

	/// fr: 'Tout'
	String get all => 'Tout';

	/// fr: 'Anniversaire'
	String get birthday => 'Anniversaire';

	/// fr: 'Noël'
	String get christmas => 'Noël';

	/// fr: 'Autre'
	String get other => 'Autre';

	/// fr: 'Ajouter'
	String get add => 'Ajouter';

	/// fr: 'Fais ta liste d'envies'
	String get emptyTitle => 'Fais ta liste d\'envies';

	/// fr: 'Note ce qui te ferait plaisir : ta famille saura quoi t'offrir, et tu garderas la surprise de qui l'a réservé.'
	String get emptyBody => 'Note ce qui te ferait plaisir : ta famille saura quoi t\'offrir, et tu garderas la surprise de qui l\'a réservé.';

	/// fr: 'Ajouter mon premier souhait'
	String get emptyAction => 'Ajouter mon premier souhait';

	/// fr: 'Aucun souhait pour cette occasion.'
	String get filteredEmpty => 'Aucun souhait pour cette occasion.';

	/// fr: 'Ouvrir le lien'
	String get openLink => 'Ouvrir le lien';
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

// Path: common.errorPage
class Translations$common$errorPage$fr {
	Translations$common$errorPage$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$common$errorPage$generic$fr generic = Translations$common$errorPage$generic$fr.internal(_root);
	late final Translations$common$errorPage$network$fr network = Translations$common$errorPage$network$fr.internal(_root);
	late final Translations$common$errorPage$permission$fr permission = Translations$common$errorPage$permission$fr.internal(_root);
	late final Translations$common$errorPage$session$fr session = Translations$common$errorPage$session$fr.internal(_root);
	late final Translations$common$errorPage$notFound$fr notFound = Translations$common$errorPage$notFound$fr.internal(_root);

	/// fr: 'Réessayer'
	String get retry => 'Réessayer';

	/// fr: 'Se reconnecter'
	String get reconnect => 'Se reconnecter';

	/// fr: 'Retour'
	String get back => 'Retour';
}

// Path: family.group
class Translations$family$group$fr {
	Translations$family$group$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Renommer'
	String get rename => 'Renommer';

	/// fr: 'Renommer le groupe'
	String get renameTitle => 'Renommer le groupe';

	/// fr: 'Nom du groupe'
	String get renameHint => 'Nom du groupe';

	/// fr: 'Groupe renommé'
	String get renamed => 'Groupe renommé';

	/// fr: 'Enregistrer'
	String get save => 'Enregistrer';

	/// fr: 'Annuler'
	String get cancel => 'Annuler';

	/// fr: 'Nouveau code créé'
	String get regenerated => 'Nouveau code créé';

	/// fr: 'Rejoins « ${name} » sur MemoryGifts avec le code ${code}'
	String shareMessage({required Object name, required Object code}) => 'Rejoins « ${name} » sur MemoryGifts avec le code ${code}';

	/// fr: 'Membres'
	String get membersTitle => 'Membres';

	/// fr: '${name} (toi)'
	String you({required Object name}) => '${name} (toi)';

	/// fr: 'Admin'
	String get admin => 'Admin';

	/// fr: 'Enfant'
	String get child => 'Enfant';

	/// fr: 'toi'
	String get youLower => 'toi';

	/// fr: 'parents : ${names}'
	String parents({required Object names}) => 'parents : ${names}';

	/// fr: ' et '
	String get and => ' et ';

	/// fr: 'Nommer administrateur'
	String get makeAdmin => 'Nommer administrateur';

	/// fr: 'Retirer du groupe'
	String get removeMember => 'Retirer du groupe';

	/// fr: '${name} est maintenant administrateur'
	String promoted({required Object name}) => '${name} est maintenant administrateur';

	/// fr: '${name} a été retiré du groupe'
	String removed({required Object name}) => '${name} a été retiré du groupe';

	/// fr: 'Quitter le groupe'
	String get leave => 'Quitter le groupe';

	/// fr: 'Quitter « ${name} » ?'
	String leaveTitle({required Object name}) => 'Quitter « ${name} » ?';

	/// fr: 'Tu ne verras plus les idées et les souhaits partagés dans ce groupe.'
	String get leaveBody => 'Tu ne verras plus les idées et les souhaits partagés dans ce groupe.';

	/// fr: 'Quitter'
	String get leaveConfirm => 'Quitter';

	/// fr: 'Tu as quitté le groupe'
	String get left => 'Tu as quitté le groupe';

	/// fr: 'Ce groupe n'est plus disponible.'
	String get gone => 'Ce groupe n\'est plus disponible.';

	/// fr: 'Retour'
	String get back => 'Retour';

	/// fr: 'Tu es administrateur'
	String get youAreAdminShort => 'Tu es administrateur';

	/// fr: 'Tu es membre'
	String get youAreMember => 'Tu es membre';

	/// fr: 'Touche un membre pour voir sa liste'
	String get membersHint => 'Touche un membre pour voir sa liste';

	/// fr: '${date}, ${when}'
	String birthdayIn({required Object date, required Object when}) => '${date}, ${when}';

	/// fr: 'aujourd'hui'
	String get today => 'aujourd\'hui';

	/// fr: 'demain'
	String get tomorrow => 'demain';

	/// fr: 'dans ${n} j'
	String inDays({required Object n}) => 'dans ${n} j';

	/// fr: '1 souhait'
	String get wishesOne => '1 souhait';

	/// fr: '${n} souhaits'
	String wishesMany({required Object n}) => '${n} souhaits';

	/// fr: 'Aucune idée'
	String get ideasNone => 'Aucune idée';

	/// fr: '1 idée'
	String get ideasOne => '1 idée';

	/// fr: '${n} idées'
	String ideasMany({required Object n}) => '${n} idées';

	/// fr: '1 réservée'
	String get reservedOne => '1 réservée';

	/// fr: '${n} réservées'
	String reservedMany({required Object n}) => '${n} réservées';

	/// fr: 'Il manque quelqu'un ?'
	String get missingTitle => 'Il manque quelqu\'un ?';

	/// fr: 'Envoie-lui le code, il l'entrera à l'inscription.'
	String get missingBody => 'Envoie-lui le code, il l\'entrera à l\'inscription.';

	/// fr: 'Inviter'
	String get invite => 'Inviter';

	/// fr: 'Gestion du groupe'
	String get manageTitle => 'Gestion du groupe';

	/// fr: 'Changer le code'
	String get changeCode => 'Changer le code';

	/// fr: 'L'ancien code ne marchera plus'
	String get changeCodeHint => 'L\'ancien code ne marchera plus';

	/// fr: 'Tu ne verras plus les idées du groupe'
	String get leaveHint => 'Tu ne verras plus les idées du groupe';

	/// fr: 'Tu choisiras d'abord le prochain admin'
	String get leaveHintAdmin => 'Tu choisiras d\'abord le prochain admin';

	/// fr: 'Le groupe sera supprimé'
	String get leaveHintLast => 'Le groupe sera supprimé';

	/// fr: 'Choisis le prochain admin'
	String get nextAdminTitle => 'Choisis le prochain admin';

	/// fr: 'Il gérera les membres et le code, puis tu quitteras le groupe.'
	String get nextAdminBody => 'Il gérera les membres et le code, puis tu quitteras le groupe.';
}

// Path: family.settings
class Translations$family$settings$fr {
	Translations$family$settings$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Notifications'
	String get title => 'Notifications';

	/// fr: 'Choisis ce qui mérite de te déranger.'
	String get subtitle => 'Choisis ce qui mérite de te déranger.';

	/// fr: 'Rappels d'anniversaire et de Noël'
	String get reminders => 'Rappels d\'anniversaire et de Noël';

	/// fr: 'Un mois et une semaine avant, avec le nombre d'idées dispo'
	String get remindersHint => 'Un mois et une semaine avant, avec le nombre d\'idées dispo';

	/// fr: 'Réservations et annulations'
	String get reservations => 'Réservations et annulations';

	/// fr: 'Quand un proche prend ou relâche un cadeau'
	String get reservationsHint => 'Quand un proche prend ou relâche un cadeau';

	/// fr: 'Nouveaux membres'
	String get newMembers => 'Nouveaux membres';

	/// fr: 'Quand quelqu'un rejoint un de tes groupes'
	String get newMembersHint => 'Quand quelqu\'un rejoint un de tes groupes';

	/// fr: 'Le rappel d'une réservation non achetée reste toujours actif : il ne concerne que toi.'
	String get info => 'Le rappel d\'une réservation non achetée reste toujours actif : il ne concerne que toi.';
}

// Path: family.child
class Translations$family$child$fr {
	Translations$family$child$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ajouter un enfant'
	String get addTitle => 'Ajouter un enfant';

	/// fr: 'Modifier le profil'
	String get editTitle => 'Modifier le profil';

	/// fr: 'Il n'a pas de compte : ce sont ses parents qui gèrent son profil.'
	String get intro => 'Il n\'a pas de compte : ce sont ses parents qui gèrent son profil.';

	/// fr: 'Ajouter une photo'
	String get addPhoto => 'Ajouter une photo';

	/// fr: 'Changer la photo'
	String get changePhoto => 'Changer la photo';

	/// fr: 'Prénom'
	String get name => 'Prénom';

	/// fr: 'Son prénom'
	String get nameHint => 'Son prénom';

	/// fr: 'Date d'anniversaire'
	String get birthday => 'Date d\'anniversaire';

	/// fr: 'Autre parent'
	String get otherParent => 'Autre parent';

	/// fr: 'Facultatif'
	String get optional => 'Facultatif';

	/// fr: 'Parmi les adultes de tes groupes. Il pourra modifier le profil comme toi.'
	String get otherParentHint => 'Parmi les adultes de tes groupes. Il pourra modifier le profil comme toi.';

	/// fr: 'Personne d'autre dans tes groupes pour l'instant.'
	String get noAdults => 'Personne d\'autre dans tes groupes pour l\'instant.';

	/// fr: 'Dans quels groupes ?'
	String get groupsTitle => 'Dans quels groupes ?';

	/// fr: 'Ajouter ${name}'
	String submitNamed({required Object name}) => 'Ajouter ${name}';

	/// fr: 'Ajouter l'enfant'
	String get submit => 'Ajouter l\'enfant';

	/// fr: 'Enregistrer'
	String get save => 'Enregistrer';

	/// fr: '${name} a été ajouté'
	String added({required Object name}) => '${name} a été ajouté';

	/// fr: 'Modifications enregistrées'
	String get saved => 'Modifications enregistrées';

	/// fr: 'Supprimer le profil'
	String get delete => 'Supprimer le profil';

	/// fr: 'Supprimer ${name} ?'
	String deleteTitle({required Object name}) => 'Supprimer ${name} ?';

	/// fr: 'Son profil, ses idées et leurs réservations seront supprimés pour tout le monde, l'autre parent compris. C'est définitif.'
	String get deleteBody => 'Son profil, ses idées et leurs réservations seront supprimés pour tout le monde, l\'autre parent compris. C\'est définitif.';

	/// fr: 'Supprimer'
	String get deleteConfirm => 'Supprimer';

	/// fr: '${name} a été supprimé'
	String deleted({required Object name}) => '${name} a été supprimé';
}

// Path: groupSetup.choice
class Translations$groupSetup$choice$fr {
	Translations$groupSetup$choice$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ta famille sur MemoryGifts'
	String get title => 'Ta famille sur MemoryGifts';

	/// fr: 'Les idées cadeaux se partagent au sein d'un groupe familial. Tu en crées un ou tu rejoins celui de tes proches.'
	String get subtitle => 'Les idées cadeaux se partagent au sein d\'un groupe familial. Tu en crées un ou tu rejoins celui de tes proches.';

	/// fr: 'Créer un groupe'
	String get createTitle => 'Créer un groupe';

	/// fr: 'Tu es le premier de ta famille sur l'app ? Crée le groupe et invite les autres.'
	String get createBody => 'Tu es le premier de ta famille sur l\'app ? Crée le groupe et invite les autres.';

	/// fr: 'Rejoindre avec un code'
	String get joinTitle => 'Rejoindre avec un code';

	/// fr: 'Un proche t'a envoyé un code à 6 caractères ? Entre-le pour rejoindre sa famille.'
	String get joinBody => 'Un proche t\'a envoyé un code à 6 caractères ? Entre-le pour rejoindre sa famille.';

	/// fr: 'Tu pourras faire partie de plusieurs groupes, par exemple ta famille et ta belle-famille.'
	String get note => 'Tu pourras faire partie de plusieurs groupes, par exemple ta famille et ta belle-famille.';
}

// Path: groupSetup.create
class Translations$groupSetup$create$fr {
	Translations$groupSetup$create$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Comment s'appelle ta famille ?'
	String get title => 'Comment s\'appelle ta famille ?';

	/// fr: 'C'est le nom que verront tous les membres du groupe.'
	String get subtitle => 'C\'est le nom que verront tous les membres du groupe.';

	/// fr: 'Nom du groupe'
	String get label => 'Nom du groupe';

	/// fr: 'Famille Martin'
	String get hint => 'Famille Martin';

	/// fr: 'Suggestions'
	String get suggestionsLabel => 'Suggestions';

	List<String> get suggestions => [
		'Ma famille',
		'Côté papa',
		'Côté maman',
		'Belle-famille',
	];

	/// fr: 'Créer le groupe'
	String get submit => 'Créer le groupe';
}

// Path: groupSetup.join
class Translations$groupSetup$join$fr {
	Translations$groupSetup$join$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Entre le code de ta famille'
	String get title => 'Entre le code de ta famille';

	/// fr: 'Demande-le à un proche déjà inscrit : il le trouve dans l'onglet Groupes de son app.'
	String get subtitle => 'Demande-le à un proche déjà inscrit : il le trouve dans l\'onglet Groupes de son app.';

	/// fr: '6 caractères, lettres et chiffres.'
	String get hint => '6 caractères, lettres et chiffres.';

	/// fr: 'Le nom de la famille s'affichera ici dès que le code sera complet.'
	String get previewIdle => 'Le nom de la famille s\'affichera ici dès que le code sera complet.';

	/// fr: 'Recherche de la famille…'
	String get previewLoading => 'Recherche de la famille…';

	/// fr: 'Famille trouvée'
	String get previewFound => 'Famille trouvée';

	/// fr: 'Rejoindre la famille'
	String get submit => 'Rejoindre la famille';
}

// Path: groupSetup.ready
class Translations$groupSetup$ready$fr {
	Translations$groupSetup$ready$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ton groupe est prêt !'
	String get createdTitle => 'Ton groupe est prêt !';

	/// fr: 'Bienvenue dans la famille !'
	String get joinedTitle => 'Bienvenue dans la famille !';

	/// fr: '${name} a été créée. Partage ce code avec tes proches pour qu'ils te rejoignent.'
	TextSpan created({required InlineSpan name}) => TextSpan(children: [
		name,
		const TextSpan(text: ' a été créée. Partage ce code avec tes proches pour qu\'ils te rejoignent.'),
	]);

	/// fr: 'Tu as rejoint ${name}. Partage ce code pour inviter d'autres proches.'
	TextSpan joined({required InlineSpan name}) => TextSpan(children: [
		const TextSpan(text: 'Tu as rejoint '),
		name,
		const TextSpan(text: '. Partage ce code pour inviter d\'autres proches.'),
	]);

	/// fr: 'Code du groupe'
	String get codeLabel => 'Code du groupe';

	/// fr: 'Copier'
	String get copy => 'Copier';

	/// fr: 'Code copié'
	String get copied => 'Code copié';

	/// fr: 'Tu le retrouveras à tout moment dans l'onglet Groupes.'
	String get note => 'Tu le retrouveras à tout moment dans l\'onglet Groupes.';

	/// fr: 'Partager le code'
	String get share => 'Partager le code';

	/// fr: 'Rejoins la famille « ${name} » sur MemoryGifts avec le code ${code}.'
	String shareMessage({required Object name, required Object code}) => 'Rejoins la famille « ${name} » sur MemoryGifts avec le code ${code}.';

	/// fr: 'Continuer'
	String get done => 'Continuer';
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

// Path: common.errorPage.generic
class Translations$common$errorPage$generic$fr {
	Translations$common$errorPage$generic$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Oups, petit souci !'
	String get title => 'Oups, petit souci !';

	/// fr: 'Quelque chose ne s'est pas passé comme prévu. Pas d'inquiétude : tes idées et tes réservations sont bien gardées.'
	String get message => 'Quelque chose ne s\'est pas passé comme prévu. Pas d\'inquiétude : tes idées et tes réservations sont bien gardées.';
}

// Path: common.errorPage.network
class Translations$common$errorPage$network$fr {
	Translations$common$errorPage$network$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Pas de connexion'
	String get title => 'Pas de connexion';

	/// fr: 'Vérifie ta connexion internet puis réessaie. Tes idées et tes réservations sont bien gardées.'
	String get message => 'Vérifie ta connexion internet puis réessaie. Tes idées et tes réservations sont bien gardées.';
}

// Path: common.errorPage.permission
class Translations$common$errorPage$permission$fr {
	Translations$common$errorPage$permission$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Accès impossible'
	String get title => 'Accès impossible';

	/// fr: 'Tu n'as plus accès à ce contenu. Il a peut-être été retiré de ton groupe.'
	String get message => 'Tu n\'as plus accès à ce contenu. Il a peut-être été retiré de ton groupe.';
}

// Path: common.errorPage.session
class Translations$common$errorPage$session$fr {
	Translations$common$errorPage$session$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Session expirée'
	String get title => 'Session expirée';

	/// fr: 'Pour ta sécurité, reconnecte-toi pour retrouver ta famille et tes idées.'
	String get message => 'Pour ta sécurité, reconnecte-toi pour retrouver ta famille et tes idées.';
}

// Path: common.errorPage.notFound
class Translations$common$errorPage$notFound$fr {
	Translations$common$errorPage$notFound$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Introuvable'
	String get title => 'Introuvable';

	/// fr: 'Ce contenu n'existe plus. Il a peut-être été supprimé.'
	String get message => 'Ce contenu n\'existe plus. Il a peut-être été supprimé.';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appUpdate.version' => ({required Object version}) => 'Version ${version}',
			'appUpdate.availableTitle' => 'Nouvelle version disponible',
			'appUpdate.availableMessage' => 'Une nouvelle version de MemoryGifts t\'attend, avec quelques surprises.',
			'appUpdate.requiredTitle' => 'Mise à jour requise',
			'appUpdate.requiredMessage' => 'Cette version est nécessaire pour continuer à utiliser MemoryGifts.',
			'appUpdate.whatsNew' => 'Quoi de neuf ?',
			'appUpdate.update' => 'Mettre à jour',
			'appUpdate.later' => 'Plus tard',
			'appUpdate.openFailed' => 'Impossible d\'ouvrir le lien de téléchargement.',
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
			'birthdays.title' => 'Anniversaires',
			'birthdays.all' => 'Tous',
			'birthdays.christmas' => 'Noël',
			'birthdays.child' => 'Enfant',
			'birthdays.me' => 'Toi',
			'birthdays.weekdays.0' => 'lundi',
			'birthdays.weekdays.1' => 'mardi',
			'birthdays.weekdays.2' => 'mercredi',
			'birthdays.weekdays.3' => 'jeudi',
			'birthdays.weekdays.4' => 'vendredi',
			'birthdays.weekdays.5' => 'samedi',
			'birthdays.weekdays.6' => 'dimanche',
			'birthdays.monthsShort.0' => 'janv.',
			'birthdays.monthsShort.1' => 'févr.',
			'birthdays.monthsShort.2' => 'mars',
			'birthdays.monthsShort.3' => 'avr.',
			'birthdays.monthsShort.4' => 'mai',
			'birthdays.monthsShort.5' => 'juin',
			'birthdays.monthsShort.6' => 'juil.',
			'birthdays.monthsShort.7' => 'août',
			'birthdays.monthsShort.8' => 'sept.',
			'birthdays.monthsShort.9' => 'oct.',
			'birthdays.monthsShort.10' => 'nov.',
			'birthdays.monthsShort.11' => 'déc.',
			'birthdays.monthsChip.0' => 'Janv.',
			'birthdays.monthsChip.1' => 'Févr.',
			'birthdays.monthsChip.2' => 'Mars',
			'birthdays.monthsChip.3' => 'Avr.',
			'birthdays.monthsChip.4' => 'Mai',
			'birthdays.monthsChip.5' => 'Juin',
			'birthdays.monthsChip.6' => 'Juil.',
			'birthdays.monthsChip.7' => 'Août',
			'birthdays.monthsChip.8' => 'Sept.',
			'birthdays.monthsChip.9' => 'Oct.',
			'birthdays.monthsChip.10' => 'Nov.',
			'birthdays.monthsChip.11' => 'Déc.',
			'birthdays.date' => ({required Object weekday, required Object day, required Object month}) => '${weekday} ${day} ${month}',
			'birthdays.dateThisMonth' => ({required Object weekday, required Object day}) => '${weekday} ${day}',
			'birthdays.today' => 'Aujourd\'hui',
			'birthdays.tomorrow' => 'Demain',
			'birthdays.soonDate' => ({required Object when, required Object date}) => '${when}, ${date}',
			'birthdays.soonTitle' => 'Bientôt',
			'birthdays.soonHint' => 'Moins de 2 mois',
			'birthdays.laterTitle' => 'Plus tard',
			'birthdays.laterHint' => ({required Object month, required Object year}) => 'Jusqu\'en ${month} ${year}',
			'birthdays.dayOne' => 'jour',
			'birthdays.dayMany' => 'jours',
			'birthdays.months' => 'mois',
			'birthdays.coveredOne' => ({required Object covered, required Object total}) => '${covered} sur ${total} couvert',
			'birthdays.coveredMany' => ({required Object covered, required Object total}) => '${covered} sur ${total} couverts',
			'birthdays.reserved' => 'Réservé',
			'birthdays.freeOne' => '1 idée libre',
			'birthdays.freeMany' => ({required Object n}) => '${n} idées libres',
			'birthdays.noIdea' => 'Aucune idée',
			'birthdays.myList' => 'Ta liste',
			'birthdays.featuredReserved' => 'Tu lui as réservé un cadeau',
			'birthdays.featuredNone' => 'Aucune idée pour l\'instant',
			'birthdays.empty' => 'Aucun anniversaire renseigné dans tes groupes pour l\'instant.',
			'birthdays.emptyMonth' => 'Aucun anniversaire ce mois-ci.',
			'birthdays.age' => ({required Object n}) => '${n} ans',
			'birthdays.ageOne' => '1 an',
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
			'common.setupStep' => ({required Object step, required Object total, required Object label}) => 'Étape ${step} sur ${total} : ${label}',
			'common.later' => 'Plus tard',
			'common.setupStepShort' => ({required Object step, required Object total}) => 'Étape ${step} sur ${total}',
			'common.back' => 'Retour',
			'common.errorPage.generic.title' => 'Oups, petit souci !',
			'common.errorPage.generic.message' => 'Quelque chose ne s\'est pas passé comme prévu. Pas d\'inquiétude : tes idées et tes réservations sont bien gardées.',
			'common.errorPage.network.title' => 'Pas de connexion',
			'common.errorPage.network.message' => 'Vérifie ta connexion internet puis réessaie. Tes idées et tes réservations sont bien gardées.',
			'common.errorPage.permission.title' => 'Accès impossible',
			'common.errorPage.permission.message' => 'Tu n\'as plus accès à ce contenu. Il a peut-être été retiré de ton groupe.',
			'common.errorPage.session.title' => 'Session expirée',
			'common.errorPage.session.message' => 'Pour ta sécurité, reconnecte-toi pour retrouver ta famille et tes idées.',
			'common.errorPage.notFound.title' => 'Introuvable',
			'common.errorPage.notFound.message' => 'Ce contenu n\'existe plus. Il a peut-être été supprimé.',
			'common.errorPage.retry' => 'Réessayer',
			'common.errorPage.reconnect' => 'Se reconnecter',
			'common.errorPage.back' => 'Retour',
			'family.title' => 'Groupes',
			'family.birthdayLine' => ({required Object date}) => 'Anniversaire le ${date}',
			'family.myProfile' => 'Mon profil',
			'family.shortBirthday' => ({required Object date}) => 'Anniv. le ${date}',
			'family.membersOne' => '1 membre',
			'family.membersMany' => ({required Object n}) => '${n} membres',
			'family.roleAdmin' => 'Administrateur',
			'family.inviteCode' => 'Code d\'invitation',
			'family.invite' => 'Inviter',
			'family.openGroup' => ({required Object name}) => 'Ouvrir le groupe ${name}',
			'family.copyCode' => ({required Object code}) => 'Copier le code ${code}',
			'family.codeCopied' => 'Code copié',
			'family.joinOrCreate' => 'Rejoindre ou créer un groupe',
			'family.joinOrCreateAnother' => 'Rejoindre ou créer un autre groupe',
			'family.createGroup' => 'Créer un groupe',
			'family.createGroupHint' => 'Tu deviens administrateur et tu partages le code.',
			'family.joinGroup' => 'Rejoindre avec un code',
			'family.joinGroupHint' => 'Un proche t\'a donné un code à 6 caractères.',
			'family.noGroups' => 'Tu ne fais partie d\'aucun groupe pour l\'instant.',
			'family.childrenTitle' => 'Enfants que tu gères',
			'family.childAge' => ({required Object age, required Object date}) => '${age}, anniversaire le ${date}',
			'family.childWith' => ({required Object name, required Object groups}) => 'Avec ${name}, dans ${groups}',
			'family.childIn' => ({required Object groups}) => 'Dans ${groups}',
			'family.groupsOne' => '1 groupe',
			'family.groupsMany' => ({required Object n}) => '${n} groupes',
			'family.addChild' => 'Ajouter un enfant',
			'family.settingsTitle' => 'Réglages',
			'family.about' => 'À propos',
			'family.version' => ({required Object version}) => 'Version ${version}',
			'family.notifications' => 'Notifications',
			'family.activeNone' => 'Aucune active',
			'family.activeOne' => '1 active',
			'family.activeMany' => ({required Object n}) => '${n} actives',
			'family.signOut' => 'Se déconnecter',
			'family.group.rename' => 'Renommer',
			'family.group.renameTitle' => 'Renommer le groupe',
			'family.group.renameHint' => 'Nom du groupe',
			'family.group.renamed' => 'Groupe renommé',
			'family.group.save' => 'Enregistrer',
			'family.group.cancel' => 'Annuler',
			'family.group.regenerated' => 'Nouveau code créé',
			'family.group.shareMessage' => ({required Object name, required Object code}) => 'Rejoins « ${name} » sur MemoryGifts avec le code ${code}',
			'family.group.membersTitle' => 'Membres',
			'family.group.you' => ({required Object name}) => '${name} (toi)',
			'family.group.admin' => 'Admin',
			'family.group.child' => 'Enfant',
			'family.group.youLower' => 'toi',
			'family.group.parents' => ({required Object names}) => 'parents : ${names}',
			'family.group.and' => ' et ',
			'family.group.makeAdmin' => 'Nommer administrateur',
			'family.group.removeMember' => 'Retirer du groupe',
			'family.group.promoted' => ({required Object name}) => '${name} est maintenant administrateur',
			'family.group.removed' => ({required Object name}) => '${name} a été retiré du groupe',
			'family.group.leave' => 'Quitter le groupe',
			'family.group.leaveTitle' => ({required Object name}) => 'Quitter « ${name} » ?',
			'family.group.leaveBody' => 'Tu ne verras plus les idées et les souhaits partagés dans ce groupe.',
			'family.group.leaveConfirm' => 'Quitter',
			'family.group.left' => 'Tu as quitté le groupe',
			'family.group.gone' => 'Ce groupe n\'est plus disponible.',
			'family.group.back' => 'Retour',
			'family.group.youAreAdminShort' => 'Tu es administrateur',
			'family.group.youAreMember' => 'Tu es membre',
			'family.group.membersHint' => 'Touche un membre pour voir sa liste',
			'family.group.birthdayIn' => ({required Object date, required Object when}) => '${date}, ${when}',
			'family.group.today' => 'aujourd\'hui',
			'family.group.tomorrow' => 'demain',
			'family.group.inDays' => ({required Object n}) => 'dans ${n} j',
			'family.group.wishesOne' => '1 souhait',
			'family.group.wishesMany' => ({required Object n}) => '${n} souhaits',
			'family.group.ideasNone' => 'Aucune idée',
			'family.group.ideasOne' => '1 idée',
			'family.group.ideasMany' => ({required Object n}) => '${n} idées',
			'family.group.reservedOne' => '1 réservée',
			'family.group.reservedMany' => ({required Object n}) => '${n} réservées',
			'family.group.missingTitle' => 'Il manque quelqu\'un ?',
			'family.group.missingBody' => 'Envoie-lui le code, il l\'entrera à l\'inscription.',
			'family.group.invite' => 'Inviter',
			'family.group.manageTitle' => 'Gestion du groupe',
			'family.group.changeCode' => 'Changer le code',
			'family.group.changeCodeHint' => 'L\'ancien code ne marchera plus',
			'family.group.leaveHint' => 'Tu ne verras plus les idées du groupe',
			'family.group.leaveHintAdmin' => 'Tu choisiras d\'abord le prochain admin',
			'family.group.leaveHintLast' => 'Le groupe sera supprimé',
			'family.group.nextAdminTitle' => 'Choisis le prochain admin',
			'family.group.nextAdminBody' => 'Il gérera les membres et le code, puis tu quitteras le groupe.',
			'family.settings.title' => 'Notifications',
			'family.settings.subtitle' => 'Choisis ce qui mérite de te déranger.',
			'family.settings.reminders' => 'Rappels d\'anniversaire et de Noël',
			'family.settings.remindersHint' => 'Un mois et une semaine avant, avec le nombre d\'idées dispo',
			'family.settings.reservations' => 'Réservations et annulations',
			'family.settings.reservationsHint' => 'Quand un proche prend ou relâche un cadeau',
			'family.settings.newMembers' => 'Nouveaux membres',
			'family.settings.newMembersHint' => 'Quand quelqu\'un rejoint un de tes groupes',
			'family.settings.info' => 'Le rappel d\'une réservation non achetée reste toujours actif : il ne concerne que toi.',
			'family.child.addTitle' => 'Ajouter un enfant',
			'family.child.editTitle' => 'Modifier le profil',
			'family.child.intro' => 'Il n\'a pas de compte : ce sont ses parents qui gèrent son profil.',
			'family.child.addPhoto' => 'Ajouter une photo',
			'family.child.changePhoto' => 'Changer la photo',
			'family.child.name' => 'Prénom',
			'family.child.nameHint' => 'Son prénom',
			'family.child.birthday' => 'Date d\'anniversaire',
			'family.child.otherParent' => 'Autre parent',
			'family.child.optional' => 'Facultatif',
			'family.child.otherParentHint' => 'Parmi les adultes de tes groupes. Il pourra modifier le profil comme toi.',
			'family.child.noAdults' => 'Personne d\'autre dans tes groupes pour l\'instant.',
			'family.child.groupsTitle' => 'Dans quels groupes ?',
			'family.child.submitNamed' => ({required Object name}) => 'Ajouter ${name}',
			'family.child.submit' => 'Ajouter l\'enfant',
			'family.child.save' => 'Enregistrer',
			'family.child.added' => ({required Object name}) => '${name} a été ajouté',
			'family.child.saved' => 'Modifications enregistrées',
			'family.child.delete' => 'Supprimer le profil',
			'family.child.deleteTitle' => ({required Object name}) => 'Supprimer ${name} ?',
			'family.child.deleteBody' => 'Son profil, ses idées et leurs réservations seront supprimés pour tout le monde, l\'autre parent compris. C\'est définitif.',
			'family.child.deleteConfirm' => 'Supprimer',
			'family.child.deleted' => ({required Object name}) => '${name} a été supprimé',
			'giftDetail.back' => 'Retour',
			'giftDetail.more' => 'Plus d\'options',
			'giftDetail.available' => 'Disponible',
			'giftDetail.reservedByMe' => 'Réservé par toi',
			'giftDetail.reservedBy' => ({required Object name}) => 'Réservé par ${name}.',
			'giftDetail.boughtByMe' => 'Acheté par toi',
			'giftDetail.boughtBy' => ({required Object name}) => 'Acheté par ${name}.',
			'giftDetail.given' => 'Offert',
			'giftDetail.someone' => 'quelqu\'un',
			'giftDetail.yourIdea' => 'Ton idée',
			'giftDetail.ideaOf' => ({required Object name}) => 'Idée de ${name}',
			'giftDetail.yourWish' => 'Ton souhait',
			'giftDetail.wishOf' => ({required Object name}) => 'Souhait de ${name}',
			'giftDetail.givenAfter' => ({required Object date}) => 'Acheté. Il passera en « Offert » après le ${date}.',
			'giftDetail.seeOn' => ({required Object site}) => 'Voir sur ${site}',
			'giftDetail.openLink' => 'Ouvrir le lien',
			'giftDetail.linkError' => 'Impossible d\'ouvrir ce lien.',
			'giftDetail.steps.0' => 'Disponible',
			'giftDetail.steps.1' => 'Réservé',
			'giftDetail.steps.2' => 'Acheté',
			'giftDetail.steps.3' => 'Offert',
			'giftDetail.secretGroups' => ({required Object name, required Object groups}) => 'Secret pour ${name}, visible par ${groups}.',
			'giftDetail.secretPrivate' => ({required Object name}) => 'Secret pour ${name}, partagé en privé.',
			'giftDetail.wishGroups' => ({required Object groups}) => 'Visible par ${groups}.',
			'giftDetail.wishPrivate' => 'Partagé en privé.',
			'giftDetail.and' => 'et',
			'giftDetail.take' => 'Je le prends',
			'giftDetail.bought' => 'Je l\'ai acheté',
			'giftDetail.release' => 'Je ne le prends plus',
			'giftDetail.offered' => 'C\'est offert !',
			'giftDetail.cancelPurchase' => 'Annuler l\'achat',
			'giftDetail.edit' => 'Modifier',
			'giftDetail.delete' => 'Supprimer',
			'giftDetail.deleteIdeaTitle' => 'Supprimer cette idée ?',
			'giftDetail.deleteWishTitle' => 'Supprimer ce souhait ?',
			'giftDetail.deleteBody' => ({required Object title}) => '« ${title} » disparaîtra pour tous tes proches. Cette action est définitive.',
			'giftDetail.cancel' => 'Annuler',
			'giftDetail.deleted' => 'Supprimé',
			'giftDetail.gone' => 'Ce cadeau n\'existe plus.',
			'giftDetail.monthsShort.0' => 'janv.',
			'giftDetail.monthsShort.1' => 'févr.',
			'giftDetail.monthsShort.2' => 'mars',
			'giftDetail.monthsShort.3' => 'avr.',
			'giftDetail.monthsShort.4' => 'mai',
			'giftDetail.monthsShort.5' => 'juin',
			'giftDetail.monthsShort.6' => 'juil.',
			'giftDetail.monthsShort.7' => 'août',
			'giftDetail.monthsShort.8' => 'sept.',
			'giftDetail.monthsShort.9' => 'oct.',
			'giftDetail.monthsShort.10' => 'nov.',
			'giftDetail.monthsShort.11' => 'déc.',
			'giftDetail.forPerson' => ({required Object name}) => 'Pour ${name}',
			'giftDetail.forYou' => 'Pour toi',
			'giftDetail.birthdayOn' => ({required Object date}) => 'anniversaire le ${date}',
			'giftDetail.birthdayOccasion' => 'anniversaire',
			'giftDetail.christmasOn' => ({required Object date}) => 'Noël, le ${date}',
			'giftDetail.christmasOccasion' => 'Noël',
			'giftDetail.otherOccasion' => 'autre occasion',
			'giftDetail.reservedMessage' => ({required Object date}) => 'Tu l\'as réservé le ${date}, la famille est prévenue.',
			'giftDetail.reservedNowMessage' => 'Tu l\'as réservé, la famille est prévenue.',
			'giftDetail.givenMessage' => 'Il a été offert.',
			'giftDetail.yourNote' => 'Ta note',
			'giftDetail.noteOf' => ({required Object name}) => 'Note de ${name}',
			'giftForm.back' => 'Retour',
			'giftForm.newIdea' => 'Nouvelle idée',
			'giftForm.newWish' => 'Nouveau souhait',
			'giftForm.editIdea' => 'Modifier l\'idée',
			'giftForm.editWish' => 'Modifier le souhait',
			'giftForm.saveChanges' => 'Enregistrer les modifications',
			'giftForm.savedChanges' => 'Modifications enregistrées',
			'giftForm.required' => 'Obligatoire',
			'giftForm.optional' => 'Facultatif',
			'giftForm.forWho' => 'Pour qui ?',
			'giftForm.forMe' => 'Pour moi',
			'giftForm.child' => 'enfant',
			'giftForm.recipientError' => 'Choisis pour qui est ce cadeau.',
			'giftForm.secretIdea' => ({required Object name}) => 'Idée secrète : ${name} ne la verra jamais',
			'giftForm.wishNote' => 'Ton souhait : tes proches ne te diront pas qui l\'a pris',
			'giftForm.title' => 'Titre',
			'giftForm.titleHint' => 'Ex. Draisienne en bois',
			'giftForm.titleError' => 'Ajoute un titre.',
			'giftForm.photo' => 'Photo',
			'giftForm.takePhoto' => 'Prendre une photo',
			'giftForm.gallery' => 'Galerie',
			'giftForm.removePhoto' => 'Retirer la photo',
			'giftForm.link' => 'Lien',
			'giftForm.linkHint' => 'Colle un lien',
			'giftForm.price' => 'Prix indicatif',
			'giftForm.priceError' => 'Prix invalide.',
			'giftForm.occasion' => 'Occasion',
			'giftForm.birthday' => 'Anniv.',
			'giftForm.christmas' => 'Noël',
			'giftForm.other' => 'Autre',
			'giftForm.note' => 'Note',
			'giftForm.noteHint' => 'Taille, couleur, où l\'acheter…',
			'giftForm.whoSeesIdea' => 'Qui peut la voir ?',
			'giftForm.whoSeesWish' => 'Qui peut le voir ?',
			'giftForm.groups' => 'Groupes',
			'giftForm.private' => 'Privé',
			'giftForm.membersOne' => ({required Object n}) => '${n} membre',
			'giftForm.membersMany' => ({required Object n}) => '${n} membres',
			'giftForm.groupsDefault' => ({required Object name}) => 'Par défaut : les groupes que tu partages avec ${name}.',
			'giftForm.groupsDefaultMine' => 'Par défaut : tous tes groupes.',
			'giftForm.groupsError' => 'Coche au moins un groupe.',
			'giftForm.privateHint' => ({required Object name}) => 'Seuls toi et les personnes cochées verront cette idée. ${name} n\'est pas dans la liste.',
			'giftForm.privateHintMine' => 'Seuls toi et les personnes cochées verront ce souhait.',
			'giftForm.nobodyToInvite' => 'Personne d\'autre dans tes groupes pour l\'instant.',
			'giftForm.saveIdea' => 'Enregistrer l\'idée',
			'giftForm.saveWish' => 'Enregistrer le souhait',
			'giftForm.savedIdea' => 'Idée enregistrée',
			'giftForm.savedWish' => 'Souhait enregistré',
			'giftForm.filledFromLink' => 'Rempli depuis le lien',
			'giftForm.auto' => 'Auto',
			'giftForm.priceShort' => 'Prix',
			'giftForm.linkTitleHint' => 'Ex. : Liseuse noire',
			'giftForm.previewUnavailable' => 'Aperçu indisponible, ajoute un titre',
			'giftForm.clearLink' => 'Effacer le lien',
			'giftForm.noLinkShared' => 'Aucun lien trouvé dans ce partage.',
			'giftForm.close' => 'Fermer',
			'giftForm.linkBannerTitle' => 'Tu as trouvé l\'idée sur un site ?',
			'giftForm.linkBannerSubtitle' => 'Colle le lien, on remplit le titre, la photo et le prix.',
			'giftForm.paste' => 'Coller',
			'giftForm.noLinkPasted' => 'Aucun lien dans le presse-papiers.',
			'giftForm.priceHint' => 'Ex. 30',
			'giftForm.filledPhotoOnly' => 'Photo ajoutée',
			'giftForm.filledTitleOnly' => 'Titre ajouté',
			'giftForm.filledPriceOnly' => 'Prix ajouté',
			'giftForm.filledMany' => ({required Object items}) => '${items} ajoutés',
			'giftForm.filledPhoto' => 'photo',
			'giftForm.filledTitle' => 'titre',
			'giftForm.filledPrice' => 'prix',
			'giftForm.and' => 'et',
			'giftForm.checkOne' => 'Vérifie-le ci-dessous',
			'giftForm.checkMany' => 'Vérifie-les ci-dessous',
			'giftForm.sitePhoto' => 'Photo du site',
			'giftForm.yourPhoto' => 'Ta photo',
			'giftForm.change' => 'Changer',
			'giftForm.edit' => 'Modifier',
			'giftForm.allGroups' => 'Tous tes groupes',
			'giftForm.someGroupsOne' => '1 groupe',
			'giftForm.someGroupsMany' => ({required Object n}) => '${n} groupes',
			'giftForm.noGroup' => 'Aucun groupe',
			'giftForm.privateTitle' => 'Privé',
			'giftForm.privateOne' => 'Toi et 1 personne.',
			'giftForm.privateMany' => ({required Object n}) => 'Toi et ${n} personnes.',
			'giftForm.privateNone' => 'Toi seulement.',
			'giftForm.neverSeenBy' => ({required Object name}) => 'Jamais visible par ${name}.',
			'giftGiven.close' => 'Fermer',
			'giftGiven.title' => 'Cadeau offert !',
			'giftGiven.birthdayChip' => ({required Object name}) => 'Anniversaire de ${name}',
			'giftGiven.christmasChip' => ({required Object name}) => 'Noël de ${name}',
			'giftGiven.otherChip' => ({required Object name}) => 'Pour ${name}',
			'giftGiven.birthdayMessage' => ({required Object name, required Object gift}) => 'Joyeux anniversaire à ${name} ! « ${gift} » rejoint tes cadeaux offerts.',
			'giftGiven.christmasMessage' => ({required Object name, required Object gift}) => 'Joyeux Noël à ${name} ! « ${gift} » rejoint tes cadeaux offerts.',
			'giftGiven.otherMessage' => ({required Object name, required Object gift}) => 'Belle attention pour ${name} ! « ${gift} » rejoint tes cadeaux offerts.',
			'giftGiven.reservedThenGiven' => ({required Object date}) => 'Réservé le ${date}, offert aujourd\'hui',
			'giftGiven.givenToday' => 'Offert aujourd\'hui',
			'giftGiven.seeReservations' => 'Voir mes autres réservations',
			'groupSetup.step' => 'Ta famille',
			'groupSetup.choice.title' => 'Ta famille sur MemoryGifts',
			'groupSetup.choice.subtitle' => 'Les idées cadeaux se partagent au sein d\'un groupe familial. Tu en crées un ou tu rejoins celui de tes proches.',
			'groupSetup.choice.createTitle' => 'Créer un groupe',
			'groupSetup.choice.createBody' => 'Tu es le premier de ta famille sur l\'app ? Crée le groupe et invite les autres.',
			'groupSetup.choice.joinTitle' => 'Rejoindre avec un code',
			'groupSetup.choice.joinBody' => 'Un proche t\'a envoyé un code à 6 caractères ? Entre-le pour rejoindre sa famille.',
			'groupSetup.choice.note' => 'Tu pourras faire partie de plusieurs groupes, par exemple ta famille et ta belle-famille.',
			'groupSetup.create.title' => 'Comment s\'appelle ta famille ?',
			'groupSetup.create.subtitle' => 'C\'est le nom que verront tous les membres du groupe.',
			'groupSetup.create.label' => 'Nom du groupe',
			'groupSetup.create.hint' => 'Famille Martin',
			'groupSetup.create.suggestionsLabel' => 'Suggestions',
			'groupSetup.create.suggestions.0' => 'Ma famille',
			'groupSetup.create.suggestions.1' => 'Côté papa',
			'groupSetup.create.suggestions.2' => 'Côté maman',
			'groupSetup.create.suggestions.3' => 'Belle-famille',
			'groupSetup.create.submit' => 'Créer le groupe',
			'groupSetup.join.title' => 'Entre le code de ta famille',
			'groupSetup.join.subtitle' => 'Demande-le à un proche déjà inscrit : il le trouve dans l\'onglet Groupes de son app.',
			'groupSetup.join.hint' => '6 caractères, lettres et chiffres.',
			'groupSetup.join.previewIdle' => 'Le nom de la famille s\'affichera ici dès que le code sera complet.',
			'groupSetup.join.previewLoading' => 'Recherche de la famille…',
			'groupSetup.join.previewFound' => 'Famille trouvée',
			'groupSetup.join.submit' => 'Rejoindre la famille',
			'groupSetup.ready.createdTitle' => 'Ton groupe est prêt !',
			'groupSetup.ready.joinedTitle' => 'Bienvenue dans la famille !',
			'groupSetup.ready.created' => ({required InlineSpan name}) => TextSpan(children: [ name, const TextSpan(text: ' a été créée. Partage ce code avec tes proches pour qu\'ils te rejoignent.'), ]), 
			'groupSetup.ready.joined' => ({required InlineSpan name}) => TextSpan(children: [ const TextSpan(text: 'Tu as rejoint '), name, const TextSpan(text: '. Partage ce code pour inviter d\'autres proches.'), ]), 
			'groupSetup.ready.codeLabel' => 'Code du groupe',
			'groupSetup.ready.copy' => 'Copier',
			'groupSetup.ready.copied' => 'Code copié',
			'groupSetup.ready.note' => 'Tu le retrouveras à tout moment dans l\'onglet Groupes.',
			'groupSetup.ready.share' => 'Partager le code',
			'groupSetup.ready.shareMessage' => ({required Object name, required Object code}) => 'Rejoins la famille « ${name} » sur MemoryGifts avec le code ${code}.',
			'groupSetup.ready.done' => 'Continuer',
			'home.greetingMorning' => ({required Object name}) => 'Bonjour ${name}',
			'home.greetingEvening' => ({required Object name}) => 'Bonsoir ${name}',
			'home.notifications' => 'Notifications',
			'home.profile' => 'Mon profil',
			'home.quickNote' => 'Note une idée…',
			'home.today' => 'Aujourd\'hui',
			'home.tomorrow' => 'Demain',
			'home.inDays' => ({required Object n}) => 'Dans ${n} jours',
			'home.upcoming' => 'Prochains anniversaires',
			'home.noBirthdays' => 'Aucun anniversaire renseigné dans tes groupes pour l\'instant.',
			'home.greetingAnonymous' => 'Bonjour',
			'home.title' => 'Qui veux-tu gâter ?',
			'home.birthdayOf' => ({required Object name}) => 'Anniversaire de ${name}',
			'home.inMonths' => ({required Object n}) => 'Dans ${n} mois',
			'home.availableNone' => 'Aucune idée pour l\'instant',
			'home.availableOne' => '1 idée disponible',
			'home.availableMany' => ({required Object n}) => '${n} idées disponibles',
			'home.ideasNone' => 'Aucune idée',
			'home.ideasOne' => '1 idée dispo',
			'home.ideasMany' => ({required Object n}) => '${n} idées dispo',
			'home.seeAll' => 'Tout voir',
			'home.dateOf' => ({required Object day, required Object month}) => '${day} ${month}',
			'home.pasteLinkTitle' => 'Coller un lien',
			'home.pasteLinkSubtitle' => 'On remplit l\'idée pour toi à partir de la page.',
			'home.copiedLink' => 'Lien copié',
			'home.useLink' => 'Utiliser',
			'home.orPasteHere' => 'ou colle-le ici',
			'home.linkFieldHint' => 'https://…',
			'home.kContinue' => 'Continuer',
			'home.heroNow' => ({required Object name}) => 'C\'est l\'anniversaire de ${name}',
			'home.heroDate' => ({required Object when, required Object date}) => '${when}, ${date}',
			'home.reservedToBuy' => 'Tu as réservé un cadeau, pense à l\'acheter.',
			'home.reservedToWrap' => 'Tu as réservé un cadeau, pense à l\'emballer.',
			'home.seeList' => 'Voir sa liste',
			'home.christmasIn' => ({required Object n}) => 'Noël dans ${n} jours',
			'home.christmasTomorrow' => 'Noël, c\'est demain',
			'home.christmasToday' => 'Joyeux Noël !',
			'home.christmasDate' => '25 déc.',
			'home.christmasCoveredOne' => ({required Object covered, required Object total}) => '${covered} personne sur ${total} a son cadeau',
			'home.christmasCoveredMany' => ({required Object covered, required Object total}) => '${covered} personnes sur ${total} ont leur cadeau',
			'home.noIdeaTitle' => ({required Object name}) => '${name} n\'a aucune idée',
			'home.noIdeaHint' => 'Note la première',
			'home.add' => 'Ajouter',
			'home.reservationCountOne' => '1 réservation',
			'home.reservationCountMany' => ({required Object n}) => '${n} réservations',
			'home.reservationCountNone' => '0 réservation',
			'home.toBuy' => 'À acheter',
			'home.allBought' => 'Tout est acheté',
			'home.nothingReserved' => 'Rien encore',
			'home.wishCountOne' => '1 souhait',
			'home.wishCountMany' => ({required Object n}) => '${n} souhaits',
			'home.wishCountNone' => '0 souhait',
			'home.toComplete' => 'À compléter',
			'home.myList' => 'Voir ma liste',
			'home.freeIdeasOne' => '1 idée libre',
			'home.freeIdeasMany' => ({required Object n}) => '${n} idées libres',
			'home.giftReserved' => 'Cadeau réservé',
			'home.familyTitle' => 'Dans la famille',
			'home.activityReserved' => ({required Object name}) => 'a réservé une idée pour ${name}',
			'home.activityWishesOne' => 'a ajouté 1 souhait à sa liste',
			'home.activityWishesMany' => ({required Object n}) => 'a ajouté ${n} souhaits à sa liste',
			_ => null,
		} ?? switch (path) {
			'home.activityIdeaOne' => ({required Object name}) => 'a ajouté une idée pour ${name}',
			'home.activityIdeasMany' => ({required Object n, required Object name}) => 'a ajouté ${n} idées pour ${name}',
			'home.agoNow' => 'À l\'instant',
			'home.agoMinutes' => ({required Object n}) => 'Il y a ${n} min',
			'home.agoHours' => ({required Object n}) => 'Il y a ${n} h',
			'home.agoYesterday' => 'Hier',
			'home.agoDays' => ({required Object n}) => 'Il y a ${n} jours',
			'home.freeIdeasNone' => 'Aucune idée libre',
			'home.familyEmpty' => 'Rien de nouveau dans la famille ces 30 derniers jours.',
			'myProfile.title' => 'Mon profil',
			'myProfile.photoTitle' => 'Photo de profil',
			'myProfile.takePhoto' => 'Prendre une photo',
			'myProfile.gallery' => 'Choisir dans la galerie',
			'myProfile.removePhoto' => 'Retirer la photo',
			'myProfile.firstName' => 'Prénom',
			'myProfile.firstNameHint' => 'Ton prénom',
			'myProfile.nameRequired' => 'Ajoute ton prénom.',
			'myProfile.birthday' => 'Date d\'anniversaire',
			'myProfile.reminder' => 'Ta famille reçoit un rappel 30 et 7 jours avant.',
			'myProfile.email' => 'Email',
			'myProfile.save' => 'Enregistrer',
			'myProfile.saved' => 'Profil enregistré',
			'myProfile.accountTab' => 'Mon compte',
			'myProfile.infoTab' => 'Infos utiles',
			'myProfile.birthdayLine' => ({required Object date}) => 'Anniversaire le ${date}',
			'myProfile.googleConnected' => 'Connecté avec Google',
			'myProfile.emailConnected' => 'Connecté avec ton email',
			'myProfile.familySees' => 'Ta famille voit ces infos pour choisir le bon cadeau.',
			'myProfile.sizesHint' => 'Écris comme tu veux : M, 38, 12 ans…',
			'myProfile.topValue' => ({required Object value}) => 'haut ${value}',
			'myProfile.bottomValue' => ({required Object value}) => 'bas ${value}',
			'myProfile.shoesValue' => ({required Object value}) => 'pointure ${value}',
			'myProfile.infoSaved' => 'Infos enregistrées',
			'notificationCenter.title' => 'Notifications',
			'notificationCenter.markAllRead' => 'Tout marquer lu',
			'notificationCenter.settings' => 'Réglages des notifications',
			'notificationCenter.today' => 'Aujourd\'hui',
			'notificationCenter.thisWeek' => 'Cette semaine',
			'notificationCenter.earlier' => 'Plus tôt',
			'notificationCenter.yesterday' => 'Hier',
			'notificationCenter.weekdaysShort.0' => 'Lun.',
			'notificationCenter.weekdaysShort.1' => 'Mar.',
			'notificationCenter.weekdaysShort.2' => 'Mer.',
			'notificationCenter.weekdaysShort.3' => 'Jeu.',
			'notificationCenter.weekdaysShort.4' => 'Ven.',
			'notificationCenter.weekdaysShort.5' => 'Sam.',
			'notificationCenter.weekdaysShort.6' => 'Dim.',
			'notificationCenter.monthsShort.0' => 'janv.',
			'notificationCenter.monthsShort.1' => 'févr.',
			'notificationCenter.monthsShort.2' => 'mars',
			'notificationCenter.monthsShort.3' => 'avr.',
			'notificationCenter.monthsShort.4' => 'mai',
			'notificationCenter.monthsShort.5' => 'juin',
			'notificationCenter.monthsShort.6' => 'juil.',
			'notificationCenter.monthsShort.7' => 'août',
			'notificationCenter.monthsShort.8' => 'sept.',
			'notificationCenter.monthsShort.9' => 'oct.',
			'notificationCenter.monthsShort.10' => 'nov.',
			'notificationCenter.monthsShort.11' => 'déc.',
			'notificationCenter.dateOf' => ({required Object day, required Object month}) => '${day} ${month}',
			'notificationCenter.retention' => 'Les notifications de plus de 30 jours sont effacées.',
			'notificationCenter.emptyTitle' => 'Rien de neuf pour l\'instant',
			'notificationCenter.emptyMessage' => 'Tu verras ici les anniversaires qui approchent et les cadeaux réservés par ta famille.',
			'notificationCenter.emptyAction' => 'Régler mes notifications',
			'notificationCenter.unread' => 'Non lue',
			'notificationCenter.see' => 'Voir',
			'notificationCenter.personGone' => 'Cette personne n\'est plus dans tes groupes.',
			'notificationsSetup.step' => 'Notifications',
			'notificationsSetup.title' => 'Ne rate aucun anniversaire',
			'notificationsSetup.subtitle' => 'Active les notifications pour être prévenu au bon moment.',
			'notificationsSetup.birthdayTitle' => 'Un anniversaire approche',
			'notificationsSetup.birthdayBody' => 'Un mois avant, pour trouver le bon cadeau',
			'notificationsSetup.reservedTitle' => 'Un cadeau est réservé',
			'notificationsSetup.reservedBody' => 'Pour ne jamais offrir la même chose',
			'notificationsSetup.note' => 'Tu pourras les régler à tout moment dans ton profil.',
			'notificationsSetup.enable' => 'Activer les notifications',
			'notificationsSetup.notNow' => 'Pas maintenant',
			'notificationsSetup.releasedTitle' => 'Un cadeau se libère',
			'notificationsSetup.releasedBody' => 'Quand quelqu\'un ne le prend plus',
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
			'person.back' => 'Retour',
			'person.take' => 'Je le prends',
			'person.reservedByMe' => 'Réservé par toi',
			'person.reservedBy' => ({required Object name}) => 'Réservé par ${name}',
			'person.reservedAnonymous' => 'Déjà réservé',
			'person.boughtByMe' => 'Acheté par toi',
			'person.boughtOther' => 'Déjà acheté',
			'person.emptyMine' => 'Ta liste de souhaits est vide.',
			'person.addFor' => ({required Object name}) => 'Ajouter une idée pour ${name}',
			'person.addWish' => 'Ajouter un souhait',
			'person.dayOne' => 'jour',
			'person.dayMany' => 'jours',
			'person.more' => 'Plus d\'options',
			'person.secret' => ({required Object name}) => 'Page secrète, ${name} ne la voit jamais',
			'person.mine' => 'Tes proches voient tes souhaits, mais qui les offre reste une surprise',
			'person.childTag' => 'Enfant',
			'person.birthdayAge' => ({required Object age, required Object date}) => '${age} le ${date}',
			'person.birthdayOn' => ({required Object date}) => 'Anniversaire le ${date}',
			'person.todayValue' => 'Aujourd\'hui',
			'person.todayTheirs' => 'c\'est son anniversaire',
			'person.todayMine' => 'c\'est ton anniversaire',
			'person.beforeTheirs' => 'avant son anniversaire',
			'person.beforeMine' => 'avant ton anniversaire',
			'person.reservedValue' => ({required Object reserved, required Object total}) => '${reserved} sur ${total}',
			'person.reservedLabelOne' => 'idée déjà réservée',
			'person.reservedLabelMany' => 'idées déjà réservées',
			'person.wishesLabel' => 'dans ta liste',
			'person.toTake' => 'À prendre',
			'person.alreadyReserved' => 'Déjà réservé',
			'person.myWishes' => 'Tes souhaits',
			'person.ideasCountOne' => '1 idée',
			'person.ideasCountMany' => ({required Object n}) => '${n} idées',
			'person.wishesCountOne' => '1 souhait',
			'person.wishesCountMany' => ({required Object n}) => '${n} souhaits',
			'person.originWishLower' => 'son souhait',
			'person.originMyWishLower' => 'ton souhait',
			'person.originMineLower' => 'ton idée',
			'person.originOfLower' => ({required Object name}) => 'idée de ${name}',
			'person.availableChip' => 'Disponible',
			'person.sizeTop' => ({required Object size}) => 'Haut ${size}',
			'person.sizeBottom' => ({required Object size}) => 'Bas ${size}',
			'person.sizeShoes' => ({required Object size}) => 'Pointure ${size}',
			'person.emptyIdeas' => 'Aucune idée pour l\'instant. Ajoute la première !',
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
			'reservations.title' => 'À offrir',
			'reservations.subtitle' => 'Tes réservations',
			'reservations.tabToBuy' => 'À acheter',
			'reservations.tabBought' => 'Achetés',
			'reservations.tabGiven' => 'Offerts',
			'reservations.forName' => ({required Object name}) => 'Pour ${name}',
			'reservations.someone' => 'un proche',
			'reservations.christmas' => 'Noël',
			'reservations.birthday' => 'Anniv.',
			'reservations.other' => 'Événement',
			'reservations.chipToday' => ({required Object occasion}) => '${occasion}, aujourd\'hui',
			'reservations.chipTomorrow' => ({required Object occasion}) => '${occasion}, demain',
			'reservations.chipDays' => ({required Object occasion, required Object n}) => '${occasion}, dans ${n} j',
			'reservations.chipDate' => ({required Object date}) => 'Le ${date}',
			'reservations.givenBadge' => 'Offert',
			'reservations.markBought' => 'J\'ai acheté',
			'reservations.markGiven' => 'C\'est offert',
			'reservations.openLink' => 'Ouvrir le lien',
			'reservations.bannerBirthday' => ({required Object name}) => 'Anniversaire de ${name}',
			'reservations.bannerChristmas' => ({required Object name}) => 'Noël de ${name}',
			'reservations.bannerOther' => ({required Object name}) => 'Pour ${name}',
			'reservations.bannerToday' => ({required Object gift}) => '${gift}, à offrir aujourd\'hui',
			'reservations.bannerTomorrow' => ({required Object gift}) => '${gift}, à offrir demain',
			'reservations.bannerAction' => 'Offert',
			'reservations.boughtDone' => 'C\'est noté, cadeau acheté.',
			'reservations.emptyTitle' => 'Rien à acheter pour l\'instant',
			'reservations.emptyBody' => 'Quand tu réserves un cadeau pour un proche, il apparaît ici pour que tu n\'oublies pas de l\'acheter.',
			'reservations.emptyAction' => 'Voir les idées de ma famille',
			'reservations.emptyToBuy' => 'Rien à acheter pour l\'instant.',
			'reservations.emptyBought' => 'Aucun cadeau acheté en attente d\'être offert.',
			'reservations.emptyGiven' => 'Aucun cadeau offert pour l\'instant.',
			'shell.home' => 'Accueil',
			'shell.reservations' => 'À offrir',
			'shell.wishes' => 'Souhaits',
			'shell.groups' => 'Groupes',
			'shell.add' => 'Noter une idée',
			'shell.comingSoon' => 'Bientôt disponible',
			'usefulInfo.top' => 'Haut',
			'usefulInfo.bottom' => 'Bas',
			'usefulInfo.shoes' => 'Pointure',
			'usefulInfo.goodToKnow' => 'Bon à savoir',
			'usefulInfo.goodToKnowFor' => ({required Object name}) => 'Bon à savoir pour ${name}',
			'usefulInfo.seeAll' => 'Tout voir',
			'usefulInfo.sizes' => 'Tailles',
			'usefulInfo.colorsTitle' => 'Couleurs préférées',
			'usefulInfo.allergiesTitle' => 'Allergies et à éviter',
			'usefulInfo.ownedTitle' => 'A déjà',
			'usefulInfo.ownedShort' => ({required Object item}) => 'A déjà : ${item}',
			'usefulInfo.ownedMore' => ({required Object item, required Object n}) => 'A déjà : ${item} +${n}',
			'usefulInfo.ownTitle' => 'Mes infos utiles',
			'usefulInfo.childTitle' => 'Ses infos utiles',
			'usefulInfo.visibleToFamily' => 'Visible par ta famille',
			'usefulInfo.ownSubtitle' => 'Pour que tes proches tombent juste à chaque cadeau. Tout est facultatif.',
			'usefulInfo.childSubtitle' => 'Pour que la famille tombe juste à chaque cadeau. Tout est facultatif.',
			'usefulInfo.ownSizes' => 'Mes tailles',
			'usefulInfo.childSizes' => 'Ses tailles',
			'usefulInfo.ownColors' => 'Mes couleurs préférées',
			'usefulInfo.childColors' => 'Ses couleurs préférées',
			'usefulInfo.allergiesHint' => 'Parfums, aliments, matières…',
			'usefulInfo.allergyPrompt' => 'Ex. : fruits à coque, laine…',
			'usefulInfo.ownOwned' => 'J\'ai déjà…',
			'usefulInfo.childOwned' => 'A déjà…',
			'usefulInfo.ownedHint' => 'Pour éviter les doublons',
			'usefulInfo.ownedPrompt' => 'Ex. : machine à café, Kindle…',
			'usefulInfo.add' => 'Ajouter',
			'usefulInfo.remove' => ({required Object item}) => 'Retirer ${item}',
			'usefulInfo.done' => 'Terminé',
			'usefulInfo.colorNames.navy' => 'Bleu nuit',
			'usefulInfo.colorNames.sky' => 'Bleu ciel',
			'usefulInfo.colorNames.forest' => 'Vert sapin',
			'usefulInfo.colorNames.khaki' => 'Kaki',
			'usefulInfo.colorNames.camel' => 'Camel',
			'usefulInfo.colorNames.beige' => 'Beige',
			'usefulInfo.colorNames.black' => 'Noir',
			'usefulInfo.colorNames.grey' => 'Gris',
			'usefulInfo.colorNames.white' => 'Blanc',
			'usefulInfo.colorNames.red' => 'Rouge',
			'usefulInfo.colorNames.burgundy' => 'Bordeaux',
			'usefulInfo.colorNames.pink' => 'Rose',
			'usefulInfo.colorNames.lavender' => 'Lavande',
			'usefulInfo.colorNames.mustard' => 'Moutarde',
			'usefulInfo.colorNames.orange' => 'Orange',
			'usefulInfo.colorNames.gold' => 'Doré',
			'welcome.tagline' => 'N\'oublie plus jamais une idée de cadeau',
			'welcome.signIn' => 'Se connecter',
			'welcome.register' => 'Créer un compte',
			'wishes.title' => 'Mes souhaits',
			'wishes.subtitle' => 'Ta famille voit ta liste, jamais qui réserve.',
			'wishes.all' => 'Tout',
			'wishes.birthday' => 'Anniversaire',
			'wishes.christmas' => 'Noël',
			'wishes.other' => 'Autre',
			'wishes.add' => 'Ajouter',
			'wishes.emptyTitle' => 'Fais ta liste d\'envies',
			'wishes.emptyBody' => 'Note ce qui te ferait plaisir : ta famille saura quoi t\'offrir, et tu garderas la surprise de qui l\'a réservé.',
			'wishes.emptyAction' => 'Ajouter mon premier souhait',
			'wishes.filteredEmpty' => 'Aucun souhait pour cette occasion.',
			'wishes.openLink' => 'Ouvrir le lien',
			_ => null,
		};
	}
}
