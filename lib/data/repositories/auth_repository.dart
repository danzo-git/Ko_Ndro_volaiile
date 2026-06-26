import '../../core/api_client.dart';

class AuthRepository {
  AuthRepository({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  /// Demande l'envoi d'un code OTP par SMS au numéro donné.
  /// Le numéro doit être au format international, ex: +2250712345678
  Future<void> demanderCodeOtp(String telephone) async {
    await _apiClient.dio.post(
      '/auth/otp/request',
      data: {'telephone': telephone},
    );
  }

  /// Inscription d'un nouvel acheteur (compte établissement B2B).
  /// Route : POST /auth/acheteur/register
  Future<void> inscrireAcheteur({
    required String nomEtablissement,
    required String telephone,
    required String adresse,
    required String typeEtablissement,
    required String pin,
  }) async {
    await _apiClient.dio.post(
      '/auth/acheteur/register',
      data: {
        'nom_etablissement': nomEtablissement,
        'telephone': telephone,
        'adresse': adresse,
        'type_etablissement': typeEtablissement,
        'pin': pin,
      },
    );
  }
}