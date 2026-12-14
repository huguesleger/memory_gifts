class AuthIllustration {
  const AuthIllustration({
    required this.asset,
    required this.height,
    required this.visibleFraction,
  });

  const AuthIllustration.family()
    : this(
        asset: 'assets/illustrations/welcome_family.png',
        height: 220,
        visibleFraction: 0.8,
      );

  const AuthIllustration.forgotPassword()
    : this(
        asset: 'assets/illustrations/forgot_password.png',
        height: 250,
        visibleFraction: 0.875,
      );

  final String asset;
  final double height;
  final double visibleFraction;
}
