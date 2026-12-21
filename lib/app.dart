import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/theme/app_theme.dart';
import 'package:memory_gifts/features/app_update/data/firebase_app_update_repository.dart';
import 'package:memory_gifts/features/app_update/domain/repository/app_update_repository.dart';
import 'package:memory_gifts/features/app_update/presentation/app_update_gate.dart';
import 'package:memory_gifts/features/app_update/presentation/cubit/app_update_cubit.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/util/navigation/app_route_observer.dart';
import 'package:memory_gifts/features/auth/data/firebase_auth_repository.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/child/data/firestore_child_repository.dart';
import 'package:memory_gifts/features/child/domain/repository/child_repository.dart';
import 'package:memory_gifts/features/gift/data/firestore_gift_repository.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/people/data/firestore_people_repository.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:memory_gifts/features/group/data/firebase_group_repository.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/link_preview/data/cloud_link_preview_repository.dart';
import 'package:memory_gifts/features/link_preview/data/fallback_link_preview_repository.dart';
import 'package:memory_gifts/features/link_preview/data/webview_link_preview_repository.dart';
import 'package:memory_gifts/features/link_preview/domain/repository/link_preview_repository.dart';
import 'package:memory_gifts/features/notifications/data/firebase_notification_repository.dart';
import 'package:memory_gifts/features/notifications/data/firestore_inbox_repository.dart';
import 'package:memory_gifts/features/notifications/domain/repository/inbox_repository.dart';
import 'package:memory_gifts/features/notifications/domain/repository/notification_repository.dart';
import 'package:memory_gifts/features/onboarding/data/shared_preferences_onboarding_repository.dart';
import 'package:memory_gifts/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:memory_gifts/features/profile/data/firestore_profile_repository.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:memory_gifts/features/share/data/platform_share_repository.dart';
import 'package:memory_gifts/features/share/domain/share_repository.dart';
import 'package:memory_gifts/features/session/presentation/session_page_route.dart';
import 'package:memory_gifts/features/session/presentation/widgets/splash_remover.dart';
import 'package:toastification/toastification.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MultiRepositoryProvider(
    providers: [
      RepositoryProvider<AuthRepository>(
        create: (_) => FirebaseAuthRepository(),
      ),
      RepositoryProvider<ProfileRepository>(
        create: (_) => FirestoreProfileRepository(),
      ),
      RepositoryProvider<GroupRepository>(
        create: (_) => FirebaseGroupRepository(),
      ),
      RepositoryProvider<NotificationRepository>(
        create: (_) => FirebaseNotificationRepository(),
      ),
      RepositoryProvider<InboxRepository>(
        create: (_) => FirestoreInboxRepository(),
      ),
      RepositoryProvider<LinkPreviewRepository>(
        create: (_) => FallbackLinkPreviewRepository(
          primary: CloudLinkPreviewRepository(),
          fallback: WebViewLinkPreviewRepository(),
        ),
      ),
      RepositoryProvider<ShareRepository>(
        create: (_) => PlatformShareRepository(),
      ),
      RepositoryProvider<OnboardingRepository>(
        create: (_) => SharedPreferencesOnboardingRepository(),
      ),
      RepositoryProvider<PeopleRepository>(
        create: (_) => FirestorePeopleRepository(),
      ),
      RepositoryProvider<GiftRepository>(
        create: (_) => FirestoreGiftRepository(),
      ),
      RepositoryProvider<ChildRepository>(
        create: (_) => FirestoreChildRepository(),
      ),
      RepositoryProvider(create: (_) => ImagePickerService()),
      RepositoryProvider<AppUpdateRepository>(
        create: (_) => FirebaseAppUpdateRepository(),
      ),
    ],
    child: MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SessionCubit(
            authRepository: context.read<AuthRepository>(),
            profileRepository: context.read<ProfileRepository>(),
            onboardingRepository: context.read<OnboardingRepository>(),
            notificationRepository: context.read<NotificationRepository>(),
          )..start(),
        ),
        BlocProvider(
          create: (context) =>
              AuthCubit(authRepository: context.read<AuthRepository>()),
        ),
        BlocProvider(
          create: (context) =>
              AppUpdateCubit(repository: context.read<AppUpdateRepository>())
                ..check(),
        ),
      ],
      child: const SplashRemover(child: _AppView()),
    ),
  );
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) => ToastificationWrapper(
    child: MaterialApp(
      title: t.common.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.defaultTheme,
      navigatorKey: appNavigatorKey,
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      navigatorObservers: [appRouteObserver],
      builder: (_, child) => AppUpdateGate(
        child: Option.fromNullable(child).getOrElse(SizedBox.shrink),
      ),
      home: const SessionPageRoute(),
    ),
  );
}
