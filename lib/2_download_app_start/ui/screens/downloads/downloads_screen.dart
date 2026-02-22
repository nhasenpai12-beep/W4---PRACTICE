import 'package:flutter/material.dart';
import '../../providers/theme_color_provider.dart';
import '../../theme/theme.dart';
import 'widgets/download_controler.dart';
import 'widgets/download_tile.dart';

class DownloadsScreen extends StatelessWidget {
  // Create the list of fake ressources
  final List<Ressource> ressources = [
    Ressource(name: 'image1.png', size: 120),
    Ressource(name: 'image2.png', size: 500),
    Ressource(name: 'image3.png', size: 12000),
  ];

  final List<DownloadController> controllers = [];

  DownloadsScreen({super.key}) {
    for (Ressource ressource in ressources) {
      controllers.add(DownloadController(ressource));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeColorProvider,
      builder: (context, _) {
        final theme = themeColorProvider.current;
        return Container(
          color: theme.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              Text(
                'Downloads',
                style: AppTextStyles.heading.copyWith(color: theme.color),
              ),
              const SizedBox(height: 50),
              ...controllers.map((c) => DownloadTile(controller: c)),
            ],
          ),
        );
      },
    );
  }
}
