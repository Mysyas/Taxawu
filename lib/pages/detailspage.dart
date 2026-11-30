import 'package:flutter/material.dart';
import 'package:taxawu/models/espece_model.dart';
import 'package:taxawu/theme/app_colors.dart';

class DetailsPage extends StatefulWidget {
  final Espece espece;

  const DetailsPage({
    super.key,
    required this.espece,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  int selectedTab = 0;
  bool isFavorite = false;

  final List<String> tabs = [
    "Habitat",
    "Alimentation",
    "Carte",
    "Galerie",
  ];

  @override
  Widget build(BuildContext context) {
    final espece = widget.espece;

    return Scaffold(
      backgroundColor: AppColors.grisClair,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildHeader(espece),
              ),
              SliverToBoxAdapter(
                child: _buildTabs(),
              ),
              SliverToBoxAdapter(
                child: _buildDescription(espece),
              ),
              SliverToBoxAdapter(
                child: _buildInfoGrid(espece),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),

          // Bouton flottant
          Positioned(
            right: 20,
            bottom: 25,
            child: FloatingActionButton(
              backgroundColor: AppColors.orange,
              onPressed: () {
                // Action à définir
              },
              child: const Icon(
                Icons.add,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader(Espece espece) {
    return Stack(
      children: [
        SizedBox(
          height: 360,
          width: double.infinity,
          child: espece.image != null && espece.image!.isNotEmpty
              ? Image.network(
                  espece.image!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _imagePlaceholder(),
                )
              : _imagePlaceholder(),
        ),
        Container(
          height: 360,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.4),
                Colors.transparent,
                Colors.black.withOpacity(0.8),
              ],
            ),
          ),
        ),
        Positioned(
          top: 50,
          left: 20,
          child: _headerButton(
            Icons.arrow_back,
            () => Navigator.pop(context),
          ),
        ),
        Positioned(
          top: 50,
          right: 20,
          child: _headerButton(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
          ),
        ),
        Positioned(
          left: 20,
          bottom: 25,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  espece.categorie,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                espece.nom,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                espece.nomScientifique,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: Colors.grey.shade300,
      child: const Center(
        child: Text("Aucune image"),
      ),
    );
  }

  Widget _headerButton(
    IconData icon,
    VoidCallback onPressed,
  ) {
    return CircleAvatar(
      backgroundColor: Colors.white.withOpacity(0.9),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: AppColors.vertFonce,
        ),
      ),
    );
  }

  // ONGLETS
  Widget _buildTabs() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(tabs.length, (index) {
          final selected = selectedTab == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTab = index;
              });
            },
            child: Column(
              children: [
                Text(
                  tabs[index],
                  style: TextStyle(
                    color: selected ? AppColors.vertFonce : Colors.grey,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 5),
                if (selected)
                  Container(
                    height: 3,
                    width: 35,
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // DESCRIPTION
  Widget _buildDescription(Espece espece) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "À propos de cette espèce",
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppColors.vertFonce,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            espece.description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // INFORMATIONS
  Widget _buildInfoGrid(Espece espece) {
    final infos = [
      {
        "titre": "CATÉGORIE",
        "valeur": espece.categorie,
        "icone": Icons.category,
      },
      {
        "titre": "LOCALISATION",
        "valeur": espece.lieu,
        "icone": Icons.location_on,
      },
      {
        "titre": "FAMILLE",
        "valeur": espece.famille,
        "icone": Icons.account_tree,
      },
      {
        "titre": "NOM SCIENTIFIQUE",
        "valeur": espece.nomScientifique,
        "icone": Icons.science,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: infos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
        ),
        itemBuilder: (context, index) {
          final info = infos[index];

          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  info["icone"] as IconData,
                  color: AppColors.orange,
                ),
                const SizedBox(height: 8),
                Text(
                  info["titre"] as String,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  info["valeur"]?.toString() ?? "Non renseigné",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.vertFonce,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
