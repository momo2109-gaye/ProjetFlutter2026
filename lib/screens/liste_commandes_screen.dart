import 'package:flutter/material.dart';
import '../models/commande.dart';
import '../widgets/commande_card.dart';
import '../theme/app_theme.dart';

class ListeCommandesScreen extends StatefulWidget {
  const ListeCommandesScreen({super.key});

  @override
  State<ListeCommandesScreen> createState() => _ListeCommandesScreenState();
}

class _ListeCommandesScreenState extends State<ListeCommandesScreen> {
  List<Commande> commandes = [];
  bool showOnlyRetard = false;

  @override
  void initState() {
    super.initState();
    _chargerDonneesInitiales();
    // Afficher l'alerte après le premier rendu
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _verifierCommandesEnRetard();
    });
  }

  void _chargerDonneesInitiales() {
    setState(() {
      commandes = [
        Commande(
          id: "CMD001",
          client: "Aissatou Fall",
          modele: "Robe de soirée en wax",
          dateLivraisonPrevue: DateTime(2026, 6, 20),
          prix: 85000,
          etape: EtapeCommande.essayage,
        ),
        Commande(
          id: "AAA001",
          client: "Kossi Viagbo",
          modele: "Costume traditionnel homme",
          dateLivraisonPrevue: DateTime.now().subtract(const Duration(days: 4)),
          prix: 50000,
          etape: EtapeCommande.retouche,
        ),
        Commande(
          id: "AAB002",
          client: "Moussa Ndao",
          modele: "Boubou en bazin",
          dateLivraisonPrevue: DateTime(2026, 6, 12),
          prix: 45000,
          livree: true,
          etape: EtapeCommande.pret,
        ),
        Commande(
          id: "AAC003",
          client: "Moha Fall",
          modele: "Boubou nigerian",
          dateLivraisonPrevue: DateTime.now().add(const Duration(days: 2)),
          prix: 100000,
          etape: EtapeCommande.mesures,
        ),
      ];
    });
  }

  /// Alerte si des commandes sont en retard et non livrées
  void _verifierCommandesEnRetard() {
    final enRetard = commandes
        .where((c) => c.statut == StatutCommande.enRetard)
        .toList();

    if (enRetard.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 28),
            const SizedBox(width: 8),
            const Text(
              'Commandes en retard',
              style: TextStyle(color: Colors.red, fontSize: 18),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${enRetard.length} commande(s) dépassent la date de livraison :',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            ...enRetard.map(
              (c) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Icon(Icons.circle, color: Colors.red, size: 8),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${c.client} — ${c.modele}',
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer', style: TextStyle(color: AppTheme.brun)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => showOnlyRetard = true);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Voir les retards'),
          ),
        ],
      ),
    );
  }

  List<Commande> get commandesFiltrees {
    if (showOnlyRetard) {
      return commandes.where((c) => c.statut == StatutCommande.enRetard).toList();
    }
    return commandes;
  }

  /// Chiffre d'affaires livré (réalisé)
  double get chiffreAffairesLivre {
    return commandes.where((c) => c.livree).fold(0, (sum, c) => sum + c.prix);
  }

  /// Chiffre d'affaires en attente (non livré)
  double get chiffreAffairesEnAttente {
    return commandes.where((c) => !c.livree).fold(0, (sum, c) => sum + c.prix);
  }

  @override
  Widget build(BuildContext context) {
    final nbRetard = commandes
        .where((c) => c.statut == StatutCommande.enRetard)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion des Commandes'),
        actions: [
          Tooltip(
            message: showOnlyRetard ? 'Voir toutes' : 'Filtrer : en retard',
            child: IconButton(
              icon: Icon(
                showOnlyRetard ? Icons.filter_list_off : Icons.filter_list,
                color: showOnlyRetard ? Colors.yellow : Colors.white,
              ),
              onPressed: () {
                setState(() => showOnlyRetard = !showOnlyRetard);
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.pushNamed(context, '/apropos'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Bandeau statistiques
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF3EAE7),
              border: Border(
                bottom: BorderSide(color: AppTheme.brunClair, width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard(
                  "Total",
                  commandes.length.toString(),
                  Icons.list_alt,
                ),
                _buildStatCard(
                  "En retard",
                  nbRetard.toString(),
                  Icons.warning_amber_rounded,
                  color: Colors.red,
                ),
                _buildStatCard(
                  "CA livré",
                  "${chiffreAffairesLivre ~/ 1000}k FCFA",
                  Icons.check_circle,
                  color: Colors.green,
                ),
                _buildStatCard(
                  "En attente",
                  "${chiffreAffairesEnAttente ~/ 1000}k FCFA",
                  Icons.hourglass_top,
                  color: Colors.orange,
                ),
              ],
            ),
          ),

          // Filtre actif — bandeau indicateur
          if (showOnlyRetard)
            Container(
              color: Colors.red[50],
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  const Icon(Icons.filter_alt, color: Colors.red, size: 16),
                  const SizedBox(width: 6),
                  const Expanded(
                    child: Text(
                      'Filtre actif : commandes en retard uniquement',
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() => showOnlyRetard = false),
                    child: const Text('Effacer', style: TextStyle(fontSize: 12, color: AppTheme.brun)),
                  ),
                ],
              ),
            ),

          // Liste
          Expanded(
            child: commandesFiltrees.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.inbox, size: 60, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          "Aucune commande trouvée",
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: commandesFiltrees.length,
                    itemBuilder: (context, index) {
                      final commande = commandesFiltrees[index];
                      return CommandeCard(
                        commande: commande,
                        onTap: () => _ouvrirDetail(commande),
                        onToggleLivree: () => _toggleLivree(commande),
                        onDelete: () => _supprimerCommande(commande),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouterCommande,
        icon: const Icon(Icons.add),
        label: const Text('Nouvelle commande'),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon,
      {Color? color}) {
    return Column(
      children: [
        Icon(icon, color: color ?? AppTheme.brun, size: 26),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }

  void _ajouterCommande() async {
    final nouvelleCommande = await Navigator.pushNamed(context, '/formulaire');
    if (nouvelleCommande != null) {
      setState(() {
        commandes.add(nouvelleCommande as Commande);
      });
    }
  }

  void _ouvrirDetail(Commande commande) async {
    final updated = await Navigator.pushNamed(context, '/detail', arguments: commande);
    if (updated == true) {
      setState(() {}); // Rafraîchit les statuts (retard, etc.)
    }
  }

  void _toggleLivree(Commande commande) {
    setState(() {
      commande.livree = !commande.livree;
      if (commande.livree) commande.etape = EtapeCommande.pret;
    });
  }

  void _supprimerCommande(Commande commande) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Confirmation'),
        content: Text('Supprimer la commande de ${commande.client} ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                commandes.remove(commande);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Commande ${commande.id} supprimée'),
                  backgroundColor: Colors.red[400],
                ),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}