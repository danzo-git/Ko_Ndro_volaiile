import 'package:flutter_riverpod/legacy.dart';
import '../../../data/repositories/auth_repository.dart';
import 'connexion_controller.dart' show authRepositoryProvider;

enum InscriptionStatut { initial, enCours, succes, erreur }

class InscriptionState {
  const InscriptionState({
    this.statut = InscriptionStatut.initial,
    this.messageErreur,
  });

  final InscriptionStatut statut;
  final String? messageErreur;

  InscriptionState copyWith({
    InscriptionStatut? statut,
    String? messageErreur,
  }) {
    return InscriptionState(
      statut: statut ?? this.statut,
      messageErreur: messageErreur,
    );
  }
}

class InscriptionController extends StateNotifier<InscriptionState> {
  InscriptionController(this._authRepository)
      : super(const InscriptionState());

  final AuthRepository _authRepository;

  Future<bool> inscrire({
    required String nomEtablissement,
    required String telephone,
    required String adresse,
    required String typeEtablissement,
    required String pin,
  }) async {
    state = state.copyWith(statut: InscriptionStatut.enCours);
    try {
      await _authRepository.inscrireAcheteur(
        nomEtablissement: nomEtablissement,
        telephone: telephone,
        adresse: adresse,
        typeEtablissement: typeEtablissement,
        pin: pin,
      );
      state = state.copyWith(statut: InscriptionStatut.succes);
      return true;
    } catch (e) {
      state = state.copyWith(
        statut: InscriptionStatut.erreur,
        messageErreur: 'Inscription impossible. Vérifiez vos informations.',
      );
      return false;
    }
  }
}

final inscriptionControllerProvider =
    StateNotifierProvider<InscriptionController, InscriptionState>((ref) {
  return InscriptionController(ref.watch(authRepositoryProvider));
});
