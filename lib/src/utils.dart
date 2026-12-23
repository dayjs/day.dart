import 'day.dart';
import 'constants.dart' show Unit;
import 'package:day/plugins/is_leap_year.dart' show isLeapYearFunc;

Duration? durationFromUnit(int val, String unit) {
  switch (unit) {
    case Unit.d:
      return Duration(days: val);
    case Unit.week:
      return Duration(days: val * 7);
    case Unit.h:
      return Duration(hours: val);
    case Unit.min:
      return Duration(minutes: val);
    case Unit.s:
      return Duration(seconds: val);
    case Unit.ms:
      return Duration(milliseconds: val);
    default:
      return null;
  }
}

int processDiffDuration(Duration duration, String unit) {
  switch (unit) {
    case Unit.d:
      return duration.inDays;
    case Unit.h:
      return duration.inHours;
    case Unit.min:
      return duration.inMinutes;
    case Unit.s:
      return duration.inSeconds;
    case Unit.ms:
      return duration.inMilliseconds;
    default:
      return duration.inMilliseconds;
  }
}

String processMatchFromFormat(Match m, Day day) {
  final locale = day.getLocale();
  final mm = m[0]; // First match

  if (mm != null && mm.startsWith('[') && mm.endsWith(']')) {
    return mm.substring(1, mm.length - 1);
  }

  switch (mm) {
    case 'Y':
    case 'YY':
      final year = day.year().toString();

      return year.substring(year.length - 2, year.length);
    case 'YYY':
    case 'YYYY':
      return day.year().toString();
    case 'M':
      return day.month().toString();
    case 'MM':
      return day.month().toString().padLeft(2, '0');
    case 'MMM':
      if (locale['Name'] == 'en') {
        return locale['Months'][day.month()].substring(0, 3);
      }
      return locale['MonthsShortFormat'] == null
          ? locale['MonthsShort'][day.month()]
          : _monthName(m, day, 'MonthsShort');
    case 'MMMM':
      return locale['MonthsFormat'] == null
          ? locale['Months'][day.month()]
          : _monthName(m, day, 'Months');
    case 'D':
      return day.date().toString();
    case 'DD':
      return day.date().toString().padLeft(2, '0');
    case 'W':
      return day.weekday().toString();
    case 'WW':
      return locale['Name'] == 'en'
          ? locale['Weekdays'][day.weekday()].substring(0, 2)
          : locale['WeekdaysMin'][day.weekday()];
    case 'WWW':
      return locale['Name'] == 'en'
          ? locale['Weekdays'][day.weekday()].substring(0, 3)
          : locale['WeekdaysShort'][day.weekday()];
    case 'WWWW':
      return locale['Weekdays'][day.weekday()];
    case 'H':
      return day.hour().toString();
    case 'HH':
      return day.hour().toString().padLeft(2, '0');
    case 'h':
      return _getHourAs12(day.hour()).toString();
    case 'hh':
      return _getHourAs12(day.hour()).toString().padLeft(2, '0');
    case 'm':
      return day.minute().toString();
    case 'mm':
      return day.minute().toString().padLeft(2, '0');
    case 's':
      return day.second().toString();
    case 'ss':
      return day.second().toString().padLeft(2, '0');
    case 'SSS':
      return day.millisecond().toString().padLeft(3, '0');
    case 'A':
      return _toAMOrPM(day.hour(), locale);
    case 'a':
      return _toAMOrPM(day.hour(), locale, true);
    default:
      return day.toIso8601String();
  }
}

// A day number followed by whitespace or bracketed literals before the month.
final _monthInDate = RegExp(r'D{1,2}(?:\[[^\[\]]*\]|\s)+$');

String _monthName(Match match, Day day, String key) {
  final locale = day.getLocale();
  final inDate = _monthInDate.hasMatch(match.input.substring(0, match.start));
  final months = inDate ? locale['${key}Format'] : locale[key];
  return months[day.month()];
}

int _getHourAs12(int hour) {
  final hour12 = hour % 12;

  return hour12 == 0 ? 12 : hour12;
}

String _toAMOrPM(int hour, dynamic locale, [bool toLowercase = false]) {
  final result = hour < 12 ? locale['AM'] : locale['PM'];

  return toLowercase ? result.toLowerCase() : result;
}

bool isDateOverflow(int year, int month, int date) {
  var isOverflow = false;

  switch (month) {
    case 2:
      isOverflow = isLeapYearFunc(year) ? date > 29 : date > 28;

      break;
    case 4:
    case 6:
    case 9:
    case 11:
      isOverflow = date > 30;

      break;
  }

  return isOverflow;
}

int daysInMonth(int year, int month) {
  switch (month) {
    case 2:
      return isLeapYearFunc(year) ? 29 : 28;
    case 4:
    case 6:
    case 9:
    case 11:
      return 30;
    default:
      return 31;
  }
}
