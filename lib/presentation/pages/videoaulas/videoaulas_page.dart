import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/videoaulas.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';

class VideoaulasPage extends StatelessWidget {
  const VideoaulasPage({super.key});

  /// Abre o link no app do YouTube ou no navegador.
  ///
  /// Chamamos launchUrl direto (sem canLaunchUrl). No Android 11+, o
  /// canLaunchUrl responde "false" se o AndroidManifest não tiver <queries>,
  /// e aí o vídeo nunca abria.
  Future<void> _abrirVideo(BuildContext context, String url) async {
    bool abriu;
    try {
      abriu = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      abriu = false;
    }
    if (!abriu && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir o vídeo.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PaginaAdaptativa(
      larguraMaxima: 1100,
      children: [
        Text('Videoaulas', style: TextStyles.title),
        const SizedBox(height: 5),
        Text('Aprenda assistindo explicações rápidas.', style: TextStyles.subtitle),
        const SizedBox(height: 20),

        // 1 coluna no celular, 2 no tablet, 3 no computador.
        GradeAdaptativa(
          larguraMinimaItem: 280,
          maxColunas: 3,
          espaco: 14,
          children: [
            for (final video in videoaulas)
              AppCard(
                onTap: () => _abrirVideo(context, video.url),
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 140,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                        ),
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      child: const Center(
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.play_arrow,
                            color: AppColors.primary,
                            size: 34,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(17),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  video.titulo,
                                  style:
                                      TextStyles.heading.copyWith(fontSize: 16),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  video.descricao,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyles.small,
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.open_in_new, color: AppColors.primary),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
