import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';

class VlcPlayerSeekForward extends StatelessWidget {
  final VlcPlayerController _vlcPlayerController;

  const VlcPlayerSeekForward({
    super.key,
    required VlcPlayerController vlcPlayerController,
  }) : _vlcPlayerController = vlcPlayerController;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () async {
        final currentTimeStamp = await _vlcPlayerController.getTime();
        _vlcPlayerController.seekTo(
          Duration(milliseconds: currentTimeStamp + 10000),
        );
      },
      icon: Icon(Icons.keyboard_double_arrow_right_outlined),
    );
  }
}
