import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme.dart';

// ── Modèles de données locaux (statiques, en attente du vrai backend) ─────────

class _Categorie {
  const _Categorie(this.label, this.icon, this.couleur);
  final String label;
  final IconData icon;
  final Color couleur;
}

class _Produit {
  const _Produit({
    required this.nom,
    required this.prix,
    required this.unite,
    required this.vendeur,
    required this.icon,
    required this.couleurFond,
  });
  final String nom;
  final int prix;
  final String unite;
  final String vendeur;
  final IconData icon;
  final Color couleurFond;
}

// ── Données statiques de démonstration ───────────────────────────────────────

const List<_Categorie> _categories = [
  _Categorie('Poulet vivant',  Icons.flutter_dash,     Color(0xFFFFF3E0)),
  _Categorie('Poulet découpé', Icons.restaurant,        Color(0xFFE8F5E9)),
  _Categorie('Œufs',          Icons.egg_alt_rounded,   Color(0xFFFCE4EC)),
];

const List<_Produit> _produitsPopulaires = [
  _Produit(
    nom: 'Poulet vivant',
    prix: 1600,
    unite: 'FCFA/kg',
    vendeur: 'Élevage Alpha',
    icon: Icons.flutter_dash,
    couleurFond: Color(0xFFF1F8E9),
  ),
  _Produit(
    nom: 'Poulet découpé',
    prix: 2500,
    unite: 'FCFA/kg',
    vendeur: 'Élevage Bombé',
    icon: Icons.restaurant,
    couleurFond: Color(0xFFE8F5E9),
  ),
  _Produit(
    nom: "Plateau d'œufs",
    prix: 2000,
    unite: 'FCFA/plt',
    vendeur: 'Élevage Riviera',
    icon: Icons.egg_alt_rounded,
    couleurFond: Color(0xFFFFF9C4),
  ),
  _Produit(
    nom: 'Œufs frais',
    prix: 100,
    unite: 'FCFA/u',
    vendeur: 'Élevage Nord',
    icon: Icons.egg,
    couleurFond: Color(0xFFFCE4EC),
  ),
];

// ── Écran Accueil ─────────────────────────────────────────────────────────────

class AccueilScreen extends ConsumerStatefulWidget {
  const AccueilScreen({super.key});

  @override
  ConsumerState<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends ConsumerState<AccueilScreen> {
  int _selectedCategorie = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── AppBar personnalisée ───────────────────────────────
            SliverToBoxAdapter(child: _buildHeader()),

            // ── Barre de recherche ────────────────────────────────
            SliverToBoxAdapter(child: _buildSearchBar()),

            // ── Catégories ────────────────────────────────────────
            SliverToBoxAdapter(child: _buildSectionHeader('Catégories', onVoirTout: () {})),
            SliverToBoxAdapter(child: _buildCategories()),

            // ── Produits populaires ───────────────────────────────
            SliverToBoxAdapter(child: _buildSectionHeader('Produits populaires', onVoirTout: () {})),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, i) => _ProduitCard(produit: _produitsPopulaires[i]),
                  childCount: _produitsPopulaires.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.82,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      color: Colors.white,
      child: Row(
        children: [
          // Avatar établissement
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.storefront_rounded,
                color: AppTheme.primaryGreen, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bonjour,',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const Text(
                  'Restaurant Chez Awa',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          // Bouton panier
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () => context.goNamed('panier'),
                icon: const Icon(Icons.shopping_basket_outlined,
                    color: AppTheme.textPrimary),
              ),
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: AppTheme.accentOrange,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      '3',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Barre de recherche ──────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Rechercher un produit...',
          prefixIcon:
              const Icon(Icons.search, color: Colors.grey, size: 20),
          suffixIcon: const Icon(Icons.tune, color: Colors.grey, size: 20),
          filled: true,
          fillColor: AppTheme.backgroundLight,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ── En-tête de section ──────────────────────────────────────────────────────

  Widget _buildSectionHeader(String titre, {VoidCallback? onVoirTout}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titre,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w700)),
          if (onVoirTout != null)
            GestureDetector(
              onTap: onVoirTout,
              child: const Text(
                'Voir tout',
                style: TextStyle(
                    color: AppTheme.primaryGreen,
                    fontSize: 13,
                    fontWeight: FontWeight.w500),
              ),
            ),
        ],
      ),
    );
  }

  // ── Catégories horizontales ─────────────────────────────────────────────────

  Widget _buildCategories() {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemCount: _categories.length,
        itemBuilder: (context, i) {
          final cat = _categories[i];
          final selected = _selectedCategorie == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategorie = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 90,
              decoration: BoxDecoration(
                color: selected
                    ? AppTheme.primaryGreen.withValues(alpha: 0.1)
                    : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: selected
                      ? AppTheme.primaryGreen
                      : Colors.grey.shade200,
                  width: selected ? 1.5 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: cat.couleur,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(cat.icon,
                        color: AppTheme.primaryGreen, size: 22),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    cat.label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: selected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: selected
                          ? AppTheme.primaryGreen
                          : AppTheme.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Carte Produit ─────────────────────────────────────────────────────────────

class _ProduitCard extends StatelessWidget {
  const _ProduitCard({required this.produit});
  final _Produit produit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image / icône produit
          Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: produit.couleurFond,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Center(
              child: Icon(produit.icon,
                  size: 48, color: AppTheme.primaryGreen),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  produit.nom,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  produit.vendeur,
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_formatPrix(produit.prix)} FCFA',
                          style: const TextStyle(
                            color: AppTheme.primaryGreen,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          produit.unite,
                          style: const TextStyle(
                              fontSize: 10, color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add,
                            color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatPrix(int prix) {
    if (prix >= 1000) {
      return '${(prix / 1000).toStringAsFixed(prix % 1000 == 0 ? 0 : 1)}K';
    }
    return prix.toString();
  }
}
