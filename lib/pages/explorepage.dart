import 'package:flutter/material.dart';
import 'package:taxawu/models/espece_model.dart';
import 'package:taxawu/helpers/especes_helper.dart';
import 'package:taxawu/pages/detailspage.dart';
import 'package:taxawu/theme/app_colors.dart';

class explorePage extends StatefulWidget {
  const explorePage({super.key});

  @override
  State<explorePage> createState() => _explorePageState();
}

class _explorePageState extends State<explorePage> {
  final TextEditingController searchController = TextEditingController();

  String categorieSelectionnee = "Tout";
  String recherche = "";

  final List<String> categories = ["Tout"];

  @override
  void initState() {
    super.initState();
    setState(() {
      categories.addAll(EspeceHelper.families);
      categorieSelectionnee = 'Tout';
    });
  }

  List<Espece> get especesFiltrees {
    return EspeceHelper.allSpecies().where((espece) {
      final correspondRecherche =
          espece.nom.toLowerCase().contains(recherche.toLowerCase());

      final correspondCategorie = categorieSelectionnee == "Tout" ||
          espece.famille?.toLowerCase() == categorieSelectionnee.toLowerCase();

      return correspondRecherche && correspondCategorie;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grisClair,
      appBar: AppBar(
        backgroundColor: AppColors.grisClair,
        elevation: 0,
        title: const Text(
          "Explorer",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.vertFonce,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Barre de recherche
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    recherche = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: "Rechercher une espèce...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.blanc,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Catégories
            SizedBox(
              height: 55,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final categorie = categories[index];
                  final selectionnee = categorieSelectionnee == categorie;

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                    ),
                    child: ChoiceChip(
                      label: Text(categorie),
                      selected: selectionnee,
                      selectedColor: AppColors.vertFonce,
                      backgroundColor: AppColors.blanc,
                      labelStyle: TextStyle(
                        color: selectionnee
                            ? AppColors.blanc
                            : AppColors.vertFonce,
                      ),
                      onSelected: (_) {
                        setState(() {
                          categorieSelectionnee = categorie;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            // Liste des espèces
            Expanded(
              child: especesFiltrees.isEmpty
                  ? const Center(
                      child: Text("Aucune espèce trouvée"),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(15),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: especesFiltrees.length,
                      itemBuilder: (context, index) {
                        final espece = especesFiltrees[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailsPage(espece: espece),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.blanc,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(15),
                                    ),
                                    child: espece.image != null &&
                                            espece.image!.isNotEmpty
                                        ? Image.network(
                                            espece.image!,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) {
                                              return const Center(
                                                child: Text(
                                                  "Aucune image",
                                                ),
                                              );
                                            },
                                          )
                                        : const Center(
                                            child: Text(
                                              "Aucune image",
                                            ),
                                          ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        espece.nom,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.vertFonce,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        espece.categorie,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
