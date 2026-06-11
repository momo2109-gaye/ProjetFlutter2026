import 'package:flutter/material.dart';
import '../models/commande.dart';

class FormulaireCommandeScreen extends StatefulWidget {
  final Commande? commande; // Pour la modification

  const FormulaireCommandeScreen({super.key, this.commande});

  @override
  State<FormulaireCommandeScreen> createState() =>
      _FormulaireCommandeScreenState();
}

class _FormulaireCommandeScreenState extends State<FormulaireCommandeScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _clientController;
  late TextEditingController _modeleController;
  late TextEditingController _prixController;
  DateTime _dateLivraison = DateTime.now().add(const Duration(days: 7));
  EtapeCommande _etapeSelectionnee = EtapeCommande.mesures;

  @override
  void initState() {
    super.initState();
    final commande = widget.commande;
    _clientController = TextEditingController(text: commande?.client);
    _modeleController = TextEditingController(text: commande?.modele);
    _prixController =
        TextEditingController(text: commande?.prix.toString());
    if (commande != null) {
      _dateLivraison = commande.dateLivraisonPrevue;
      _etapeSelectionnee = commande.etape;
    }
  }

  @override
  void dispose() {
    _clientController.dispose();
    _modeleController.dispose();
    _prixController.dispose();
    super.dispose();
  }

  void _sauvegarderCommande() {
    if (_formKey.currentState!.validate()) {
      final commande = Commande(
        id: widget.commande?.id ??
            "CMD${DateTime.now().millisecondsSinceEpoch}",
        client: _clientController.text.trim(),
        modele: _modeleController.text.trim(),
        dateLivraisonPrevue: _dateLivraison,
        prix: int.parse(_prixController.text),
        livree: widget.commande?.livree ?? false,
        etape: _etapeSelectionnee,
      );

      Navigator.pop(context, commande);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.commande == null ? 'Nouvelle Commande' : 'Modifier Commande',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Infos client
              const _SectionTitle(icon: Icons.person, label: 'Informations client'),
              const SizedBox(height: 12),
              TextFormField(
                controller: _clientController,
                decoration: const InputDecoration(
                  labelText: 'Nom du client',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Ce champ est obligatoire' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _modeleController,
                decoration: const InputDecoration(
                  labelText: 'Modèle / Type de vêtement',
                  prefixIcon: Icon(Icons.checkroom),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Ce champ est obligatoire' : null,
              ),

              const SizedBox(height: 24),
              // ── Prix & date
              const _SectionTitle(icon: Icons.payments, label: 'Prix & livraison'),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prixController,
                decoration: const InputDecoration(
                  labelText: 'Prix (FCFA)',
                  prefixIcon: Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Ce champ est obligatoire';
                  if (int.tryParse(value) == null) {
                    return 'Veuillez entrer un nombre valide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _dateLivraison,
                    firstDate: DateTime.now(),
                    lastDate:
                        DateTime.now().add(const Duration(days: 365)),
                  );
                  if (picked != null) {
                    setState(() => _dateLivraison = picked);
                  }
                },
                borderRadius: BorderRadius.circular(12),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Date de livraison prévue',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Text(
                    _dateLivraison.toString().substring(0, 10),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 24),
              // ── Étape de fabrication
              const _SectionTitle(
                icon: Icons.timeline,
                label: "Étape de fabrication",
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<EtapeCommande>(
                value: _etapeSelectionnee,
                decoration: const InputDecoration(
                  labelText: 'Étape actuelle',
                  prefixIcon: Icon(Icons.straighten),
                ),
                items: EtapeCommande.values.map((etape) {
                  return DropdownMenuItem(
                    value: etape,
                    child: Row(
                      children: [
                        Icon(etape.icon, color: etape.color, size: 20),
                        const SizedBox(width: 10),
                        Text(etape.label),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _etapeSelectionnee = val);
                },
              ),

              // Indicateur visuel de progression des étapes
              const SizedBox(height: 20),
              _EtapeProgresseur(etapeActuelle: _etapeSelectionnee),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _sauvegarderCommande,
                  icon: Icon(
                    widget.commande == null ? Icons.add_circle : Icons.save,
                  ),
                  label: Text(
                    widget.commande == null
                        ? 'Créer la commande'
                        : 'Modifier la commande',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// Titre de section avec icône
class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SectionTitle({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.pink),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.pink,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(child: Divider()),
      ],
    );
  }
}

/// Affiche les 4 étapes avec l'étape actuelle mise en valeur
class _EtapeProgresseur extends StatelessWidget {
  final EtapeCommande etapeActuelle;
  const _EtapeProgresseur({required this.etapeActuelle});

  @override
  Widget build(BuildContext context) {
    final etapes = EtapeCommande.values;
    final indexActuel = etapeActuelle.index;

    return Row(
      children: List.generate(etapes.length * 2 - 1, (i) {
        // Connecteur entre étapes
        if (i.isOdd) {
          final passee = (i ~/ 2) < indexActuel;
          return Expanded(
            child: Container(
              height: 3,
              color: passee ? Colors.pink : Colors.grey[300],
            ),
          );
        }
        final idx = i ~/ 2;
        final etape = etapes[idx];
        final active = idx == indexActuel;
        final passee = idx < indexActuel;
        return Column(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: active
                  ? etape.color
                  : passee
                      ? Colors.pink[200]
                      : Colors.grey[200],
              child: Icon(
                etape.icon,
                size: 16,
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
        );
      }),
    );
  }
}