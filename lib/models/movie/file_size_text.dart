/// 480 -> "480 MB", 8600 -> "8.4 GB"
String fileSizeText(double mb) => mb >= 1024 ? '${(mb / 1024).toStringAsFixed(1)} GB' : '${mb.round()} MB';
