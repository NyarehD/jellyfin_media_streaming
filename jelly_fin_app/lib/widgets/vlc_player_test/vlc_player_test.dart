import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:jelly_fin_app/constants/video_url.dart';
import 'package:jelly_fin_app/widgets/vlc_player_test/widgets/vlc_player_pause.dart';
import 'package:jelly_fin_app/widgets/vlc_player_test/widgets/vlc_player_seek_forward.dart';

class VlcPlayerTest extends StatefulWidget {
  const VlcPlayerTest({super.key});

  @override
  State<VlcPlayerTest> createState() => _VlcPlayerTestState();
}

class _VlcPlayerTestState extends State<VlcPlayerTest> {
  late VlcPlayerController _vlcPlayerController;

  @override
  void initState() {
    super.initState();

    _vlcPlayerController = VlcPlayerController.network(
      videoUrl,
      options: VlcPlayerOptions(),
    );

    _vlcPlayerController.addListener(() {
      final position = _vlcPlayerController.value.position;
      final duration = _vlcPlayerController.value.duration;

      // You can calculate percentage loaded
      final percent = position.inMilliseconds / duration.inMilliseconds;
      print('Loaded: ${(percent * 100).toStringAsFixed(1)}%');
        });
  }

  @override
  void dispose() async {
    super.dispose();
    await _vlcPlayerController.stopRendererScanning();
    await _vlcPlayerController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          VlcPlayer(
            controller: _vlcPlayerController,
            aspectRatio: 16 / 9,
            placeholder: Center(child: CircularProgressIndicator()),
          ),
          Center(
            child: Row(
              children: [
                VlcPlayerPause(vlcPlayerController: _vlcPlayerController),
                VlcPlayerSeekForward(vlcPlayerController: _vlcPlayerController),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
