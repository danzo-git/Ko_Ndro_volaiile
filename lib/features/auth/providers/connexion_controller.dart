import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../data/repositories/auth_repository.dart';

enum ConnexionStatut { initial, enCours, succes, erreur }

class ConnexionState {
  const ConnexionState({
    this.statut = ConnexionStatut.initial,
    this.messageErreur,
  });

  final ConnexionStatut statut;
  final String? messageErreur;

  ConnexionState copyWith({
    ConnexionStatut? statut,
    String? messageErreur,
  }) {
    return ConnexionState(
      statut: statut ?? this.statut,
      messageErreur: messageErreur,
    );
  }
}

class ConnexionController extends StateNotifier<ConnexionState> {
  ConnexionController(this._authRepository) : super(const ConnexionState());

  final AuthRepository _authRepository;

  Future<bool> envoyerCode(String telephone) async {
    state = state.copyWith(statut: ConnexionStatut.enCours);
    try {
      await _authRepository.demanderCodeOtp(telephone);
      state = state.copyWith(statut: ConnexionStatut.succes);
      return true;
    } catch (_) {
      state = state.copyWith(
        statut: ConnexionStatut.erreur,
        messageErreur: 'Impossible d envoyer le code. Vérifiez votre connexion.',
      );
      return false;
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

final connexionControllerProvider =
    StateNotifierProvider<ConnexionController, ConnexionState>((ref) {
  return ConnexionController(ref.watch(authRepositoryProvider));
});