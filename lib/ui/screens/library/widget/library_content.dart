import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app/ui/widgets/song_tile.dart';

import '../../../states/settings_state.dart';
import '../../../theme/theme.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override
  Widget build(BuildContext context) {
    final libraryViewModel = context.watch<LibraryViewModel>();
    final settingsState = context.watch<AppSettingsState>();

    final songs = libraryViewModel.songs;

    return Container(
      color: settingsState.theme.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Text(
            "Library",
            style: AppTextStyles.heading,
          ),
          const SizedBox(height: 40),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: songs.length,
              itemBuilder: (context, index) {
                final song = songs[index];

                return SongTile(
                  song: song,
                  isPlaying: libraryViewModel.currentSong == song,
                  onTap: () => libraryViewModel.playSong(song),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}