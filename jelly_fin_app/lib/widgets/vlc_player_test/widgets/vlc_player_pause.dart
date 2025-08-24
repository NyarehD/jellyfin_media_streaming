import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';

class VlcPlayerPause extends StatefulWidget {
  const VlcPlayerPause({
    super.key,
    required VlcPlayerController vlcPlayerController,
  }) : _vlcPlayerController = vlcPlayerController;

  final VlcPlayerController _vlcPlayerController;

  @override
  State<VlcPlayerPause> createState() => _VlcPlayerPauseState();
}

class _VlcPlayerPauseState extends State<VlcPlayerPause> {
  bool _isPlaying = true;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () async {
        final isPLaying = await widget._vlcPlayerController.isPlaying();
        if (isPLaying != null && isPLaying) {
          widget._vlcPlayerController.pause();
        } else {
          widget._vlcPlayerController.play();
        }
        setState(() {
          _isPlaying = isPLaying ?? false;
        });
      },
      icon: _isPlaying ? Icon(Icons.play_arrow) : Icon(Icons.pause),
    );
  }
}
