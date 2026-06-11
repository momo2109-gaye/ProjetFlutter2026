import 'package:flutter/material.dart';
import '../models/commande.dart';
import '../theme/app_theme.dart';

class DetailCommandeScreen extends StatefulWidget {
  final Commande commande;

  const DetailCommandeScreen({super.key, required this.commande});

  @override
  State<DetailCommandeScreen> createState() => _DetailCommandeScreenState();
}

class _DetailCommandeScreenState extends State<DetailCommandeScreen> {
  /// Ouvre un DatePicker et met à jour la date de livraison prévue
  Future<void> _modifierDateLivraison() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.commande.dateLivraisonPrevue,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
      helpText: 'Choisir la nouvelle date de livraison',
      confirmText: 'Confirmer',
      cancelText: 'Annuler',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.brun,
              onPrimary: AppTheme.blanc,
              onSurface: Color(0xFF3E2723),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null &&
        picked != widget.commande.dateLivraisonPrevue) {
      setState(() {
        widget.commande.dateLivraisonPrevue = picked;
      });
      // Notifie l'écran précédent qu'une mise à jour a eu lieu
      if (mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final enRetard = widget.commande.statut == StatutCommande.enRetard;

    return Scaffold(
      appBar: AppBar(
        title: Text('Commande ${widget.commande.id}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Alerte en retard
            if (enRetard)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade300),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded,
                        color: Colors.red, size: 24),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Cette commande dépasse sa date de livraison prévue et n\'a pas encore été livrée.',
                        style: TextStyle(
                          color: Colors.red[800],
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Carte principale
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow(
                      icon: Icons.person,
                      label: "Client",
                      value: widget.commande.client,
                    ),
                    const Divider(height: 24),
                    _buildDetailRow(
                      icon: Icons.checkroom,
                      label: "Modèle",
                      value: widget.commande.modele,
                    ),
                    const Divider(height: 24),
                    _buildDetailRow(
                      icon: Icons.attach_money,
                      label: "Prix",
                      value: "${widget.commande.prix} FCFA",
                    ),
                    const Divider(height: 24),
                    // Ligne date de livraison avec bouton modifier
                    Row(
                      children: [
                        const Icon(Icons.calendar_today,
                            size: 20, color: Colors.grey),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Date de livraison',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          widget.commande.dateLivraisonPrevue
                              .toString()
                              .substring(0, 10),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Tooltip(
                          message: 'Modifier la date',
                          child: InkWell(
                            onTap: _modifierDateLivraison,
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Color(0xFFF3EAE7),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.edit_calendar,
                                size: 18,
                                color: AppTheme.brun,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    _buildDetailRow(
                      icon: Icons.event_note,
                      label: "Commandé le",
                      value: widget.commande.dateCommande
                          .toString()
                          .substring(0, 10),
                    ),
                    const Divider(height: 24),
                    // Statut avec badge
                    Row(
                      children: [
                        const Icon(Icons.info_outline,
                            size: 20, color: Colors.grey),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Statut',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 5),
                          decoration: BoxDecoration(
                            color: widget.commande.statutColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: widget.commande.statutColor, width: 1.2),
                          ),
                          child: Text(
                            widget.commande.statutText,
                            style: TextStyle(
                              color: widget.commande.statutColor,
                              fontWeight: FontWeight.bold,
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

            const SizedBox(height: 20),

            // Carte étape de fabrication
            Row(
              children: [
                const Text(
                  'Étape de fabrication',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.brunFonce,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3EAE7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Appuyez pour changer',
                    style: TextStyle(fontSize: 10, color: AppTheme.brun),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildEtapesInteractives(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(label,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  /// Grille interactive permettant de sélectionner l'étape actuelle
  Widget _buildEtapesInteractives() {
    final etapes = EtapeCommande.values;
    final indexActuel = widget.commande.etape.index;

    return Column(
      children: [
        // Barre de progression visuelle
        Row(
          children: List.generate(etapes.length * 2 - 1, (i) {
            if (i.isOdd) {
              final passee = (i ~/ 2) < indexActuel;
              return Expanded(
                child: Container(
                  height: 3,
                  color: passee ? AppTheme.brun : Colors.grey[300],
                ),
              );
            }
            final idx = i ~/ 2;
            final etape = etapes[idx];
            final active = idx == indexActuel;
            final passee = idx < indexActuel;
            return GestureDetector(
              onTap: () => _changerEtape(etape),
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    width: active ? 44 : 36,
                    height: active ? 44 : 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active
                          ? etape.color
                          : passee
                              ? Colors.pink[200]
                              : Colors.grey[200],
                      boxShadow: active
                          ? [
                              BoxShadow(
                                color: etape.color.withOpacity(0.4),
                                blurRadius: 8,
                                spreadRadius: 2,
                              )
                            ]
                          : [],
                    ),
                    child: Icon(
                      etape.icon,
                      size: active ? 22 : 16,
                      color: active || passee ? Colors.white : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    etape.label.split(' ').first,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight:
                          active ? FontWeight.bold : FontWeight.normal,
                      color: active ? etape.color : Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        // Tuiles détaillées cliquables
        ...etapes.map((etape) {
          final active = etape == widget.commande.etape;
          final passee = etape.index < indexActuel;
          return GestureDetector(
            onTap: () => _changerEtape(etape),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(bottom: 10),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: active
                    ? etape.color.withOpacity(0.1)
                    : Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: active ? etape.color : Colors.grey[200]!,
                  width: active ? 2 : 1,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: active
                        ? etape.color
                        : passee
                            ? AppTheme.brunClair
                            : Colors.grey[200],
                    child: Icon(
                      etape.icon,
                      size: 18,
                      color: active || passee ? Colors.white : Colors.grey,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          etape.label,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: active ? etape.color : Colors.black87,
                          ),
                        ),
                        if (passee && !active)
                          Text(
                            'Terminée',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppTheme.brun,
                            ),
                          )
                        else if (!active)
                          Text(
                            'À venir',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[400],
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (active)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: etape.color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'En cours',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  else
                    Icon(
                      passee ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: passee ? AppTheme.brun : Colors.grey[300],
                      size: 22,
                    ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  /// Met à jour l'étape de la commande
  void _changerEtape(EtapeCommande nouvelleEtape) {
    if (nouvelleEtape == widget.commande.etape) return;
    setState(() {
      widget.commande.etape = nouvelleEtape;
    });
    // Notifie la liste pour qu'elle se rafraîchisse
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Étape mise à jour : ${nouvelleEtape.label}'),
        backgroundColor: nouvelleEtape.color,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}