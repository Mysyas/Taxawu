import 'package:flutter/material.dart';
import 'package:taxawu/pages/info_page.dart';
import 'package:taxawu/theme/app_colors.dart';

class NewsCard extends StatelessWidget {
  final String? image;
  final String title;
  final String update;
  final bool hasAction;

  const NewsCard(
      {super.key,
      this.image,
      required this.title,
      required this.update,
      this.hasAction = false});
  @override
  Widget build(BuildContext context) {
    return InkWell(
        borderRadius: BorderRadius.circular(25),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: AppColors.blanc,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: AppColors.noir.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ]),
          child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.blanc,
                      image: DecorationImage(
                          image: AssetImage(image!),
                          alignment: Alignment.center,
                          fit: BoxFit.fill)),
                ),
                Expanded(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                          color: AppColors.noir, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      update,
                      style: TextStyle(fontSize: 9, color: AppColors.gris),
                    )
                  ],
                )),
                if (hasAction)
                  IconButton(
                    onPressed: () {},
                    icon: Icon(hasAction ? Icons.chevron_right : null),
                  )
              ]),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ArticleDetailPage(article: {
                "title": "La protection des tortues marines au Sénégal",
                "category": "Conservation",
                "date": "25 Novembre 2026",
                "readingTime": "4 min",
                "image":
                    "https://images.unsplash.com/photo-1437622368342-7a3d73a34c8f",
                "introduction":
                    "Les tortues marines jouent un rôle essentiel dans l'équilibre des écosystèmes marins.",
                "content": [
                  "Le Sénégal abrite plusieurs espèces de tortues marines qui fréquentent ses eaux et ses plages.",
                  "La destruction des habitats, la pollution plastique et les captures accidentelles constituent des menaces importantes.",
                  "La sensibilisation des communautés locales et la protection des sites de ponte contribuent à leur conservation."
                ],
                "source": "Source à renseigner"
              }),
            ),
          );
        });
  }
}
