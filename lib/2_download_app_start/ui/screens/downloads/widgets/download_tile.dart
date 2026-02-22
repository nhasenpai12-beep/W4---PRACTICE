import 'package:flutter/material.dart';
import '../../../providers/theme_color_provider.dart';
import 'download_controler.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({super.key, required this.controller});

  final DownloadController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, themeColorProvider]),
      builder: (context, _) {
        final theme = themeColorProvider.current;
        final progress = controller.progress;
        final name = controller.ressource.name;
        final size = controller.ressource.size;

        final double downloaded = progress * size;
        final String subtitle =
            '${(progress * 100).toStringAsFixed(1)} % completed'
            ' - ${downloaded.toStringAsFixed(1)} of $size MB';

        return GestureDetector(
          onTap: controller.startDownload,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(20),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                // File info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _buildActionIcon(controller.status, theme),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionIcon(DownloadStatus status, ThemeColor theme) {
    switch (status) {
      case DownloadStatus.notDownloaded:
        return Icon(Icons.download, color: theme.color, size: 28);
      case DownloadStatus.downloading:
        return SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(strokeWidth: 3, color: theme.color),
        );
      case DownloadStatus.downloaded:
        return Icon(Icons.check_circle, color: theme.color, size: 28);
    }
  }
}
