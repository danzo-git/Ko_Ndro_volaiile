import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme.dart';
import '../../../core/constants.dart';
import '../providers/panier_provider.dart';

class PanierScreen extends ConsumerStatefulWidget {
  const PanierScreen({super.key});

  @override
  ConsumerState<PanierScreen> createState() => _PanierScreenState();
}

class _PanierScreenState extends ConsumerState<PanierScreen> {
  @override
  Widget build(BuildContext context) {
    final panier = ref.watch(panierControllerProvider);
    final controller = ref.read(panierControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ─────────────────────────────────────────────
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  const Expanded(
                    child: Text(
                      'Mon panier',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            // ── Liste des articles ─────────────────────────────────
            Expanded(
              child: panier.articles.isEmpty
                  ? const _PanierVide()
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      itemCount: panier.articles.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final article = panier.articles[i];
                        return _ArticleRow(
                          article: article,
                          onPlus: () =>
                              controller.ajouterQuantite(article.id),
                          onMoins: () =>
                              controller.retirerQuantite(article.id),
                          onSupprimer: () =>
                              controller.supprimerArticle(article.id),
                        );
                      },
                    ),
            ),

            // ── Récapitulatif ──────────────────────────────────────
            if (panier.articles.isNotEmpty) ...[
              // Alerte seuil
              if (!panier.seuilAtteint)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.accentOrange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: AppTheme.accentOrange.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.warning_amber_rounded,
                          color: AppTheme.accentOrange, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Commande minimum : ${AppConstants.seuilMinPoulets} poulets, '
                          '${AppConstants.seuilMinPlateauxOeufs} plateaux d\'œufs, ou '
                          '${_formatPrix(AppConstants.seuilMinGmvFcfa.toInt())} FCFA',
                          style: const TextStyle(
                            color: AppTheme.accentOrange,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _RecapRow(
                      label: 'Sous-total',
                      valeur: '${_formatPrix(panier.sousTotal)} FCFA',
                    ),
                    const SizedBox(height: 6),
                    _RecapRow(
                      label: 'Frais de livraison',
                      valeur: '${_formatPrix(panier.fraisLivraison)} FCFA',
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(),
                    ),
                    _RecapRow(
                      label: 'Total',
                      valeur: '${_formatPrix(panier.total)} FCFA',
                      gras: true,
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: panier.seuilAtteint ? () {} : null,
                        child: const Text('Commander'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatPrix(int prix) {
    final s = prix.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}

// ── Article Row ──────────────────────────────────────────────────────────────

class _ArticleRow extends StatelessWidget {
  const _ArticleRow({
    required this.article,
    required this.onPlus,
    required this.onMoins,
    required this.onSupprimer,
  });

  final ArticlePanier article;
  final VoidCallback onPlus;
  final VoidCallback onMoins;
  final VoidCallback onSupprimer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icône produit
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.egg_alt_rounded,
                color: AppTheme.primaryGreen, size: 28),
          ),
          const SizedBox(width: 12),

          // Infos produit
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.nom,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 14),
                ),
                const SizedBox(height: 2),
                Text(
                  article.vendeur,
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 6),
                Text(
                  '${article.prixUnitaire} ${article.unite}',
                  style: const TextStyle(
                    color: AppTheme.primaryGreen,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // Sélecteur quantité
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Supprimer
              GestureDetector(
                onTap: onSupprimer,
                child: const Icon(Icons.close,
                    size: 16, color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _QtyButton(
                      icon: Icons.remove,
                      onTap: onMoins,
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '${article.quantite}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                    ),
                    _QtyButton(
                      icon: Icons.add,
                      onTap: onPlus,
                      highlight: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Bouton quantité ─────────────────────────────────────────────────────────

class _QtyButton extends StatelessWidget {
  const _QtyButton({
    required this.icon,
    required this.onTap,
    this.highlight = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: highlight
              ? AppTheme.primaryGreen
              : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          size: 16,
          color: highlight ? Colors.white : Colors.grey.shade600,
        ),
      ),
    );
  }
}

// ── Ligne récapitulative ────────────────────────────────────────────────────

class _RecapRow extends StatelessWidget {
  const _RecapRow({
    required this.label,
    required this.valeur,
    this.gras = false,
  });

  final String label;
  final String valeur;
  final bool gras;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: gras ? 15 : 13,
            fontWeight: gras ? FontWeight.w700 : FontWeight.w400,
            color: gras ? AppTheme.textPrimary : AppTheme.textSecondary,
          ),
        ),
        Text(
          valeur,
          style: TextStyle(
            fontSize: gras ? 15 : 13,
            fontWeight: gras ? FontWeight.w700 : FontWeight.w500,
            color: gras ? AppTheme.primaryGreen : AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}

// ── Panier vide ─────────────────────────────────────────────────────────────

class _PanierVide extends StatelessWidget {
  const _PanierVide();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_basket_outlined,
              size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            'Votre panier est vide',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Ajoutez des produits depuis le catalogue',
            style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}
