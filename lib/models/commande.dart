import 'package:flutter/material.dart';

enum StatutCommande { enCours, livree, enRetard }

/// Étapes réelles d'une commande chez un tailleur
enum EtapeCommande { mesures, essayage, retouche, pret }

extension EtapeCommandeExtension on EtapeCommande {
  String get label {
    switch (this) {
      case EtapeCommande.mesures:
        return 'Prise de mesures';
      case EtapeCommande.essayage:
        return 'Essayage';
      case EtapeCommande.retouche:
        return 'Retouche';
      case EtapeCommande.pret:
        return 'Prêt à livrer';
    }
  }

  IconData get icon {
    switch (this) {
      case EtapeCommande.mesures:
        return Icons.straighten;
      case EtapeCommande.essayage:
        return Icons.accessibility_new;
      case EtapeCommande.retouche:
        return Icons.cut;
      case EtapeCommande.pret:
        return Icons.check_circle_outline;
    }
  }

  Color get color {
    switch (this) {
      case EtapeCommande.mesures:
        return Colors.blue;
      case EtapeCommande.essayage:
        return Colors.purple;
      case EtapeCommande.retouche:
        return Colors.orange;
      case EtapeCommande.pret:
        return Colors.green;
    }
  }
}

class Commande {
  final String id;
  final String client;
  final String modele;
  DateTime dateLivraisonPrevue;
  final int prix;
  bool livree;
  EtapeCommande etape;
  final DateTime dateCommande;

  Commande({
    required this.id,
    required this.client,
    required this.modele,
    required this.dateLivraisonPrevue,
    required this.prix,
    this.livree = false,
    this.etape = EtapeCommande.mesures,
    DateTime? dateCommande,
  }) : dateCommande = dateCommande ?? DateTime.now();

  StatutCommande get statut {
    if (livree) return StatutCommande.livree;
    if (dateLivraisonPrevue.isBefore(DateTime.now())) {
      return StatutCommande.enRetard;
    }
    return StatutCommande.enCours;
  }

  String get statutText {
    switch (statut) {
      case StatutCommande.livree:
        return "Livré";
      case StatutCommande.enRetard:
        return "En retard";
      default:
        return "En cours";
    }
  }

  Color get statutColor {
    switch (statut) {
      case StatutCommande.livree:
        return Colors.green;
      case StatutCommande.enRetard:
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'client': client,
      'modele': modele,
      'dateLivraisonPrevue': dateLivraisonPrevue.toIso8601String(),
      'prix': prix,
      'livree': livree,
      'etape': etape.index,
      'dateCommande': dateCommande.toIso8601String(),
    };
  }

  factory Commande.fromMap(Map<String, dynamic> map) {
    return Commande(
      id: map['id'],
      client: map['client'],
      modele: map['modele'],
      dateLivraisonPrevue: DateTime.parse(map['dateLivraisonPrevue']),
      prix: map['prix'],
      livree: map['livree'],
      etape: EtapeCommande.values[map['etape'] ?? 0],
      dateCommande: DateTime.parse(map['dateCommande']),
    );
  }
}