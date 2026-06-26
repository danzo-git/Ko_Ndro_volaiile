import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme.dart';
import '../../../core/constants.dart';
import '../providers/inscription_controller.dart';

class InscriptionScreen extends ConsumerStatefulWidget {
  const InscriptionScreen({super.key});

  static const String routeName = 'inscription';
  static const String routePath = '/inscription';

  @override
  ConsumerState<InscriptionScreen> createState() => _InscriptionScreenState();
}

class _InscriptionScreenState extends ConsumerState<InscriptionScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nomEtablissementCtrl = TextEditingController();
  final _telephoneCtrl        = TextEditingController();
  final _adresseCtrl          = TextEditingController();
  final _pinCtrl              = TextEditingController();
  final _pinConfirmCtrl       = TextEditingController();

  String _typeEtablissement = 'Maquis';
  bool _pinVisible = false;
  bool _pinConfirmVisible = false;

  static const List<String> _typesEtablissement = [
    'Maquis',
    'Restaurant',
    'Hôtel',
  ];

  @override
  void dispose() {
    _nomEtablissementCtrl.dispose();
    _telephoneCtrl.dispose();
    _adresseCtrl.dispose();
    _pinCtrl.dispose();
    _pinConfirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _onCreerCompte() async {
    if (!_formKey.currentState!.validate()) return;

    final chiffres = _telephoneCtrl.text
        .trim()
        .replaceAll(RegExp(r'[^0-9]'), '');
    final telephoneComplet =
        '${AppConstants.prefixeTelephone}$chiffres';

    final succes = await ref
        .read(inscriptionControllerProvider.notifier)
        .inscrire(
          nomEtablissement: _nomEtablissementCtrl.text.trim(),
          telephone: telephoneComplet,
          adresse: _adresseCtrl.text.trim(),
          typeEtablissement: _typeEtablissement,
          pin: _pinCtrl.text.trim(),
        );

    if (succes && mounted) {
      context.goNamed('accueil');
    }
  }

  @override
  Widget build(BuildContext context) {
    final etat = ref.watch(inscriptionControllerProvider);
    final enCours = etat.statut == InscriptionStatut.enCours;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: Column(
        children: [
          // ── Header vert ─────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 28),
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
                // Bouton retour
                GestureDetector(
                  onTap: () => context.pop(),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
                      Text(
                        'Retour',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Créer mon compte',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Remplissez les informations',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // ── Formulaire ──────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nom de l'établissement
                    const _FieldLabel("Nom de l'établissement"),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _nomEtablissementCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        hintText: 'Restaurant Chez Awa',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Champ obligatoire'
                          : null,
                    ),
                    const SizedBox(height: 18),

                    // Téléphone
                    const _FieldLabel('Téléphone'),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 50,
                          padding:
                              const EdgeInsets.symmetric(horizontal: 12),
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
                            controller: _telephoneCtrl,
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            decoration: const InputDecoration(
                              hintText: 'XX XX XX XX XX',
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                            ),
                            validator: (v) {
                              final chiffres =
                                  (v ?? '').replaceAll(RegExp(r'[^0-9]'), '');
                              return chiffres.length == 10
                                  ? null
                                  : '10 chiffres requis';
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Adresse
                    const _FieldLabel('Adresse'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _adresseCtrl,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        hintText: 'Cocody Riviera 3, Abidjan',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Champ obligatoire'
                          : null,
                    ),
                    const SizedBox(height: 18),

                    // Nature de l'établissement
                    const _FieldLabel("Nature de l'établissement"),
                    const SizedBox(height: 8),
                    _TypeEtablissementSelector(
                      selected: _typeEtablissement,
                      options: _typesEtablissement,
                      onChanged: (v) =>
                          setState(() => _typeEtablissement = v),
                    ),
                    const SizedBox(height: 18),

                    // Code PIN
                    const _FieldLabel('Code PIN'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _pinCtrl,
                      obscureText: !_pinVisible,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                      ],
                      decoration: InputDecoration(
                        hintText: '• • • •',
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
                      validator: (v) => (v != null && v.length >= 4)
                          ? null
                          : 'PIN de 4 chiffres minimum',
                    ),
                    const SizedBox(height: 14),

                    // Confirmer le PIN
                    const _FieldLabel('Confirmer le PIN'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _pinConfirmCtrl,
                      obscureText: !_pinConfirmVisible,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                      ],
                      decoration: InputDecoration(
                        hintText: '• • • •',
                        suffixIcon: IconButton(
                          icon: Icon(
                            _pinConfirmVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                            size: 20,
                          ),
                          onPressed: () => setState(
                              () => _pinConfirmVisible = !_pinConfirmVisible),
                        ),
                      ),
                      validator: (v) => v == _pinCtrl.text
                          ? null
                          : 'Les codes PIN ne correspondent pas',
                    ),

                    // Erreur API
                    if (etat.statut == InscriptionStatut.erreur) ...[
                      const SizedBox(height: 14),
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

                    // Bouton Créer mon compte
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: enCours ? null : _onCreerCompte,
                        child: enCours
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Créer mon compte'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Lien connexion
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Déjà un compte ? ',
                          style:
                              TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                        GestureDetector(
                          onTap: () => context.goNamed('connexion'),
                          child: const Text(
                            'Se connecter',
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
          ),
        ],
      ),
    );
  }
}

// ── Sélecteur type établissement ─────────────────────────────────────────────

class _TypeEtablissementSelector extends StatelessWidget {
  const _TypeEtablissementSelector({
    required this.selected,
    required this.options,
    required this.onChanged,
  });

  final String selected;
  final List<String> options;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((opt) {
          final isSelected = opt == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () => onChanged(opt),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.primaryGreen
                      : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.primaryGreen
                        : Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  opt,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey.shade700,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.w400,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Label de champ réutilisable ───────────────────────────────────────────────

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
