import 'dart:async';

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:universal_io/io.dart';

/// Class used to convert any audio file to wav
class WhisperAudioConvert {
  ///
  const WhisperAudioConvert({required this.audioInput, required this.audioOutput});

  /// Input audio file
  final File audioInput;

  /// Output audio file
  /// Overwritten if already exist
  final File audioOutput;

  /// convert [audioInput] to wav file
  Future<File?> convert() async {
    final  session = await FFmpegKit.execute(
      ['-y', '-i', audioInput.path, '-ar', '16000', '-ac', '1', '-c:a', 'pcm_s16le', audioOutput.path].join(' '),
    );

    final ReturnCode? returnCode = await session.getReturnCode();

    if (ReturnCode.isSuccess(returnCode)) {
      return audioOutput;
    } else if (ReturnCode.isCancel(returnCode)) {
      // logger.debug('File conversion canceled');
    } else {
      // logger.error(
      //   'File conversion error with returnCode ${returnCode?.getValue()}',
      // );
    }

    return null;
  }
}
