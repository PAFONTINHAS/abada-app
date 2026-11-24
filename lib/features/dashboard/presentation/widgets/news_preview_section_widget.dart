import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';

class NewsPreviewSectionWidget extends StatelessWidget {
  const NewsPreviewSectionWidget({super.key});

  static const _highlights = [
    (
      scope: "Nacional",
      date: "24 ago 2026",
      title:
          "XV Jogos Mundiais ABADÁ-Capoeira reuniram atletas de mais de 10 países",
      description:
          "O encontro reuniu praticantes de diferentes regiões do Brasil e de países parceiros para competições, rodas e atividades pedagógicas.",
    ),
    (
      scope: "Social",
      date: "02 fev 2026",
      title:
          "Projeto Capoeira e Cidadania retorna às aulas fortalecendo a inclusão social",
      description:
          "A iniciativa voltou a atender crianças e jovens em comunidades por meio da educação, da arte e dos valores da capoeira.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _highlights.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => showModalBottomSheet<void>(
              context: context,
              showDragHandle: true,
              builder: (_) => Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: ColorConstants.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.description,
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        height: 1.45,
                        color: ColorConstants.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: ColorConstants.surfaceColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorConstants.borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstants.indigoLight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          item.scope,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: ColorConstants.indigoDark,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.date,
                        style: const TextStyle(
                          fontSize: 11,
                          color: ColorConstants.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: ColorConstants.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}


