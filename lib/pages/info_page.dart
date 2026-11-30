import 'package:flutter/material.dart';
import 'package:taxawu/theme/app_colors.dart';

class ArticleDetailPage extends StatelessWidget {
  final Map<String, dynamic> article;

  const ArticleDetailPage({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grisClair,
      body: CustomScrollView(
        slivers: [
          // IMAGE ET NAVIGATION
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.vertFonce,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.share_outlined,
                  color: Colors.white,
                ),
                onPressed: () {
                  // Fonction de partage à ajouter
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                article["image"] ?? "",
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Container(
                    color: AppColors.vertFonce,
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.white,
                      size: 50,
                    ),
                  );
                },
              ),
            ),
          ),

          // CONTENU DE L'ARTICLE
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.grisClair,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // CATÉGORIE
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.orange.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      article["category"] ?? "Actualité",
                      style: const TextStyle(
                        color: AppColors.orange,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // TITRE
                  Text(
                    article["title"] ?? "Sans titre",
                    style: const TextStyle(
                      fontSize: 25,
                      height: 1.3,
                      fontWeight: FontWeight.bold,
                      color: AppColors.vertFonce,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // DATE ET TEMPS DE LECTURE
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        article["date"] ?? "",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 15),
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        article["readingTime"] ?? "",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // INTRODUCTION
                  Text(
                    article["introduction"] ?? "",
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                      fontWeight: FontWeight.w500,
                      color: AppColors.vertFonce,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // CONTENU
                  ..._buildParagraphs(
                    article["content"] ?? [],
                  ),

                  const SizedBox(height: 25),

                  // SOURCE
                  if ((article["source"] ?? "").toString().isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Source",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.vertFonce,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            article["source"],
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildParagraphs(dynamic content) {
    if (content is! List) return [];

    return content.map<Widget>((paragraph) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Text(
          paragraph.toString(),
          textAlign: TextAlign.justify,
          style: const TextStyle(
            fontSize: 15,
            height: 1.8,
            color: Colors.black87,
          ),
        ),
      );
    }).toList();
  }
}
