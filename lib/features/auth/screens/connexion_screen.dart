import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme.dart';
import '../../../core/constants.dart';
import '../providers/connexion_controller.dart';

class ConnexionScreen extends ConsumerStatefulWidget {
  const ConnexionScreen({super.key});

  static const String routeName = 'connexion';
  static const String routePath = '/connexion';

  @override
  ConsumerState<ConnexionScreen> createState() => _ConnexionScreenState();
}

class _ConnexionScreenState extends ConsumerState<ConnexionScreen> {
  final _telephoneController = TextEditingController();
  final _pinController = TextEditingController();
  String? _erreurTelephone;
  String? _erreurPin;
  bool _pinVisible = false;

  @override
  void dispose() {
    _telephoneController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  bool _numeroValide(String v) =>
      v.replaceAll(RegExp(r'[^0-9]'), '').length == 10;

  Future<void> _onSeConnecter() async {
    final tel = _telephoneController.text.trim();
    final pin = _pinController.text.trim();

    setState(() {
      _erreurTelephone =
          _numeroValide(tel) ? null : 'Numéro à 10 chiffres requis';
      _erreurPin = pin.length >= 4 ? null : 'Code PIN de 4 chiffres minimum';
    });
    if (_erreurTelephone != null || _erreurPin != null) return;

    final chiffres = tel.replaceAll(RegExp(r'[^0-9]'), '');
    final telephoneComplet = '${AppConstants.prefixeTelephone}$chiffres';

    final succes = await ref
        .read(connexionControllerProvider.notifier)
        .envoyerCode(telephoneComplet);

    if (succes && mounted) {
      context.goNamed('accueil');
    }
  }

  @override
  Widget build(BuildContext context) {
    final etat = ref.watch(connexionControllerProvider);
    final enCours = etat.statut == ConnexionStatut.enCours;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: Column(
        children: [
          // ── Header vert ─────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
            decoration: const BoxDecoration(
              color: AppTheme.primaryGreen,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _KondroMiniLogo(),
                const SizedBox(height: 20),
                const Text(
                  'Bienvenue !',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Connectez-vous à votre compte',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // ── Formulaire ──────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Téléphone
                  const _FieldLabel('Téléphone'),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Text(
                          '+225',
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          controller: _telephoneController,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          decoration: InputDecoration(
                            hintText: 'XX XX XX XX XX',
                            errorText: _erreurTelephone,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Code PIN
                  const _FieldLabel('Code PIN'),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _pinController,
                    obscureText: !_pinVisible,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    decoration: InputDecoration(
                      hintText: '• • • •',
                      errorText: _erreurPin,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _pinVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                          size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _pinVisible = !_pinVisible),
                      ),
                    ),
                  ),

                  // Code PIN oublié
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: AppTheme.primaryGreen,
                        padding: const EdgeInsets.symmetric(vertical: 4),
                      ),
                      child: const Text('Code PIN oublié ?',
                          style: TextStyle(fontSize: 13)),
                    ),
                  ),

                  // Erreur API
                  if (etat.statut == ConnexionStatut.erreur) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.errorRed.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        etat.messageErreur ?? '',
                        style: const TextStyle(
                            color: AppTheme.errorRed, fontSize: 13),
                      ),
                    ),
                  ],

                  const SizedBox(height: 28),

                  // Bouton Se connecter
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: enCours ? null : _onSeConnecter,
                      child: enCours
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Se connecter'),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Lien inscription
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Pas encore de compte ? ',
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      GestureDetector(
                        onTap: () => context.goNamed('inscription'),
                        child: const Text(
                          'Créer un compte',
                          style: TextStyle(
                            color: AppTheme.primaryGreen,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widgets utilitaires locaux ────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Color(0xFF444444),
      ),
    );
  }
}

class _KondroMiniLogo extends StatelessWidget {
  const _KondroMiniLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.egg_alt_rounded,
              color: Colors.white, size: 22),
        ),
        const SizedBox(width: 10),
        const Text(
          'KONDRO VOLAILLE',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}