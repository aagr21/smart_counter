import 'package:get/get.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

import 'package:vibration/vibration.dart';

class SoundController extends GetxController {
  static SoundController get to => Get.find<SoundController>();

  bool? hasVibrator;
  late final AudioPlayer player = AudioPlayer();

  @override
  void onInit() async {
    final session = await AudioSession.instance;
    await session.configure(
      const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionCategoryOptions:
            AVAudioSessionCategoryOptions.mixWithOthers,
        avAudioSessionMode: AVAudioSessionMode.defaultMode,
        androidAudioAttributes: AndroidAudioAttributes(
          usage: AndroidAudioUsage.notification,
          contentType: AndroidAudioContentType.sonification,
        ),
        androidWillPauseWhenDucked: false,
      ),
    );
    await player.setAsset('assets/audios/click.mp3');
    hasVibrator = await Vibration.hasVibrator();
    super.onInit();
  }

  Future<void> playSound() async {
    await player.seek(Duration.zero);
    await player.play();
    if (hasVibrator == true) {
      await Vibration.vibrate(
        pattern: const [0, 100],
        intensities: const [255, 255],
      );
    }
  }
}
