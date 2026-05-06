import 'package:intl/intl.dart';

class DateHelper {
  static String formatDay(DateTime dt) {
    return DateFormat('EEEE').format(dt);
  }

  static String formatShortDay(DateTime dt) {
    return DateFormat('EEE').format(dt);
  }

  static String formatTime(DateTime dt) {
    return DateFormat('h:mm a').format(dt);
  }

  static String formatDate(DateTime dt) {
    return DateFormat('MMMM d').format(dt);
  }

  static String formatDateShort(DateTime dt) {
    return DateFormat('MMM d').format(dt);
  }

  static String formatFullDate(DateTime dt) {
    return DateFormat('EEEE, MMMM d, yyyy').format(dt);
  }

  static bool isToday(DateTime dt) {
    final now = DateTime.now();
    return dt.year == now.year && dt.month == now.month && dt.day == now.day;
  }

  static bool isTomorrow(DateTime dt) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return dt.year == tomorrow.year &&
        dt.month == tomorrow.month &&
        dt.day == tomorrow.day;
  }

  static bool isDaytime(DateTime dt) {
    final hour = dt.hour;
    return hour >= 6 && hour < 20;
  }

  static DateTime fromUnix(int timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);
  }

  static int toUnix(DateTime dt) {
    return dt.millisecondsSinceEpoch ~/ 1000;
  }

  static String formatRelativeTime(DateTime dt) {
    final now = DateTime.now();
    final difference = now.difference(dt);

    if (difference.inSeconds < 60) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return formatDate(dt);
    }
  }
}
