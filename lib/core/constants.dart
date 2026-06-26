class AppConstants {
  AppConstants._();

  // Seuils de commande minimum (B2B uniquement)
  static const int seuilMinPoulets = 10;
  static const int seuilMinPlateauxOeufs = 5;
  static const double seuilMinGmvFcfa = 20000;

  // Commission plateforme
  static const double tauxCommission = 0.05; // 5 %
  static const double plancherCommissionFcfa = 350;

  // Téléphone
  static const String prefixeTelephone = '+225';
}