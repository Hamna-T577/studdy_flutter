//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class AvailabilityDay {
//
//   String name;
//   bool enabled;
//
//   TimeOfDay startTime;
//   TimeOfDay endTime;
//
//   bool hasBreak;
//   TimeOfDay breakStart;
//   TimeOfDay breakEnd;
//
//   int sessionDuration;
//
//   AvailabilityDay(this.name)
//       : enabled = false,
//         startTime = const TimeOfDay(hour: 9, minute: 0),
//         endTime = const TimeOfDay(hour: 17, minute: 0),
//         hasBreak = false,
//         breakStart = const TimeOfDay(hour: 13, minute: 0),
//         breakEnd = const TimeOfDay(hour: 14, minute: 0),
//         sessionDuration = 60;
// }
//
// class StudyAvailabilityScreen extends StatefulWidget {
//   const StudyAvailabilityScreen({super.key});
//
//   @override
//   State<StudyAvailabilityScreen> createState() =>
//       _StudyAvailabilityScreenState();
// }
//
// class _StudyAvailabilityScreenState
//     extends State<StudyAvailabilityScreen> {
//
//   late List<AvailabilityDay> days;
//
//   bool isLoading = false;
//   bool isSaving = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     days = [
//       AvailabilityDay('Monday'),
//       AvailabilityDay('Tuesday'),
//       AvailabilityDay('Wednesday'),
//       AvailabilityDay('Thursday'),
//       AvailabilityDay('Friday'),
//       AvailabilityDay('Saturday'),
//       AvailabilityDay('Sunday'),
//     ];
//
//     loadAvailability();
//   }
//
//   // Convert HH:mm into TimeOfDay
//   TimeOfDay parseTime(
//       String value, TimeOfDay fallback) {
//
//     try {
//       List<String> parts = value.split(':');
//
//       return TimeOfDay(
//         hour: int.parse(parts[0]),
//         minute: int.parse(parts[1]),
//       );
//
//     } catch (e) {
//       return fallback;
//     }
//   }
//
//   // Convert TimeOfDay into HH:mm
//   String apiTime(TimeOfDay time) {
//
//     return '${time.hour.toString().padLeft(2, '0')}:'
//         '${time.minute.toString().padLeft(2, '0')}';
//   }
//
//   // Load saved availability
//   Future<void> loadAvailability() async {
//
//     setState(() {
//       isLoading = true;
//     });
//
//     try {
//
//       SharedPreferences prefs =
//       await SharedPreferences.getInstance();
//
//       String baseUrl = prefs.getString('ip') ?? '';
//       String uid = prefs.getString('uid') ?? '';
//
//       if (baseUrl.isEmpty || uid.isEmpty) {
//         throw Exception('Student ID or server IP not found');
//       }
//
//       var response = await http.post(
//         Uri.parse(baseUrl + '/view_study_availability'),
//         body: {
//           'uid': uid,
//         },
//       );
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         List<dynamic> saved =
//             data['availability'] ?? [];
//
//         if (!mounted) return;
//
//         setState(() {
//
//           for (var day in days) {
//
//             day.enabled = false;
//             day.hasBreak = false;
//           }
//
//           for (var item in saved) {
//
//             AvailabilityDay? day = days.cast<AvailabilityDay?>().firstWhere(
//                   (d) => d!.name == item['day_of_week'],
//               orElse: () => null,
//             );
//
//             if (day == null) continue;
//
//             day.enabled = true;
//
//             day.startTime = parseTime(
//               item['start_time'],
//               day.startTime,
//             );
//
//             day.endTime = parseTime(
//               item['end_time'],
//               day.endTime,
//             );
//
//             String breakStart =
//                 item['break_start']?.toString() ?? '';
//
//             String breakEnd =
//                 item['break_end']?.toString() ?? '';
//
//             day.hasBreak =
//                 breakStart.isNotEmpty && breakEnd.isNotEmpty;
//
//             if (day.hasBreak) {
//
//               day.breakStart = parseTime(
//                 breakStart,
//                 day.breakStart,
//               );
//
//               day.breakEnd = parseTime(
//                 breakEnd,
//                 day.breakEnd,
//               );
//             }
//
//             day.sessionDuration =
//                 int.tryParse(
//                   item['session_duration'].toString(),
//                 ) ?? 60;
//           }
//         });
//
//       } else {
//
//         throw Exception(
//           data['message'] ?? 'Unable to load availability',
//         );
//       }
//
//     } catch (e) {
//
//       if (mounted) {
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               e.toString().replaceFirst('Exception: ', ''),
//             ),
//           ),
//         );
//       }
//
//     } finally {
//
//       if (mounted) {
//         setState(() {
//           isLoading = false;
//         });
//       }
//     }
//   }
//
//   // Select a time
//   Future<void> selectTime(
//       AvailabilityDay day, String field) async {
//
//     TimeOfDay initialTime;
//
//     switch (field) {
//
//       case 'start':
//         initialTime = day.startTime;
//         break;
//
//       case 'end':
//         initialTime = day.endTime;
//         break;
//
//       case 'break_start':
//         initialTime = day.breakStart;
//         break;
//
//       default:
//         initialTime = day.breakEnd;
//     }
//
//     TimeOfDay? selected = await showTimePicker(
//       context: context,
//       initialTime: initialTime,
//     );
//
//     if (!mounted || selected == null) return;
//
//     setState(() {
//
//       switch (field) {
//
//         case 'start':
//           day.startTime = selected;
//           break;
//
//         case 'end':
//           day.endTime = selected;
//           break;
//
//         case 'break_start':
//           day.breakStart = selected;
//           break;
//
//         case 'break_end':
//           day.breakEnd = selected;
//           break;
//       }
//     });
//   }
//
//   // Build time selection button
//   Widget timeButton(
//       String title,
//       TimeOfDay time,
//       VoidCallback onPressed) {
//
//     return OutlinedButton(
//       onPressed: onPressed,
//       child: Column(
//         children: [
//           Text(
//             title,
//             style: const TextStyle(fontSize: 12),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             time.format(context),
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Build each weekday card
//   Widget buildDayCard(AvailabilityDay day) {
//
//     return Card(
//       margin: const EdgeInsets.symmetric(
//         horizontal: 12,
//         vertical: 6,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(10),
//         child: Column(
//           children: [
//
//             CheckboxListTile(
//               contentPadding: EdgeInsets.zero,
//               title: Text(
//                 day.name,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               subtitle: Text(
//                 day.enabled
//                     ? 'Available for studying'
//                     : 'Not available',
//               ),
//               value: day.enabled,
//               onChanged: (value) {
//                 setState(() {
//                   day.enabled = value ?? false;
//                 });
//               },
//             ),
//
//             if (day.enabled) ...[
//
//               const Divider(),
//
//               const Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Available Study Hours',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 8),
//
//               Wrap(
//                 spacing: 12,
//                 children: [
//
//                   timeButton(
//                     'Start Time',
//                     day.startTime,
//                         () => selectTime(day, 'start'),
//                   ),
//
//                   timeButton(
//                     'End Time',
//                     day.endTime,
//                         () => selectTime(day, 'end'),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 8),
//
//               CheckboxListTile(
//                 contentPadding: EdgeInsets.zero,
//                 title: const Text('Include a break'),
//                 value: day.hasBreak,
//                 onChanged: (value) {
//                   setState(() {
//                     day.hasBreak = value ?? false;
//                   });
//                 },
//               ),
//
//               if (day.hasBreak) ...[
//
//                 Wrap(
//                   spacing: 12,
//                   children: [
//
//                     timeButton(
//                       'Break Start',
//                       day.breakStart,
//                           () => selectTime(day, 'break_start'),
//                     ),
//
//                     timeButton(
//                       'Break End',
//                       day.breakEnd,
//                           () => selectTime(day, 'break_end'),
//                     ),
//                   ],
//                 ),
//               ],
//
//               const SizedBox(height: 10),
//
//               DropdownButtonFormField<int>(
//                 value: day.sessionDuration,
//                 decoration: const InputDecoration(
//                   labelText: 'Preferred Study Session Duration',
//                   border: OutlineInputBorder(),
//                 ),
//                 items: const [
//                   25, 30, 45, 60, 90, 120,
//                 ].map((duration) {
//
//                   return DropdownMenuItem<int>(
//                     value: duration,
//                     child: Text('$duration minutes'),
//                   );
//
//                 }).toList(),
//                 onChanged: (value) {
//
//                   if (value != null) {
//                     setState(() {
//                       day.sessionDuration = value;
//                     });
//                   }
//                 },
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Save availability
//   Future<void> saveAvailability() async {
//
//     List<AvailabilityDay> selectedDays =
//     days.where((day) => day.enabled).toList();
//
//     if (selectedDays.isEmpty) {
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select at least one available day'),
//         ),
//       );
//
//       return;
//     }
//
//     // Validate each selected day
//     for (var day in selectedDays) {
//
//       int start = day.startTime.hour * 60 +
//           day.startTime.minute;
//
//       int end = day.endTime.hour * 60 +
//           day.endTime.minute;
//
//       if (start >= end) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'Invalid study hours for ${day.name}',
//             ),
//           ),
//         );
//         return;
//       }
//
//       if (day.hasBreak) {
//
//         int breakStart = day.breakStart.hour * 60 +
//             day.breakStart.minute;
//
//         int breakEnd = day.breakEnd.hour * 60 +
//             day.breakEnd.minute;
//
//         if (breakStart >= breakEnd ||
//             breakStart < start ||
//             breakEnd > end) {
//
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 'Invalid break time for ${day.name}',
//               ),
//             ),
//           );
//
//           return;
//         }
//       }
//     }
//
//     setState(() {
//       isSaving = true;
//     });
//
//     try {
//
//       SharedPreferences prefs =
//       await SharedPreferences.getInstance();
//
//       String baseUrl = prefs.getString('ip') ?? '';
//       String uid = prefs.getString('uid') ?? '';
//
//       List<Map<String, dynamic>> slots = [];
//
//       for (var day in selectedDays) {
//
//         slots.add({
//
//           'day_of_week': day.name,
//
//           'start_time': apiTime(day.startTime),
//
//           'end_time': apiTime(day.endTime),
//
//           'break_start': day.hasBreak
//               ? apiTime(day.breakStart)
//               : '',
//
//           'break_end': day.hasBreak
//               ? apiTime(day.breakEnd)
//               : '',
//
//           'session_duration': day.sessionDuration,
//         });
//       }
//
//       var response = await http.post(
//         Uri.parse(baseUrl + '/save_study_availability'),
//         body: {
//           'uid': uid,
//           'availability': jsonEncode(slots),
//         },
//       );
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         if (!mounted) return;
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text(
//               'Study availability saved successfully!',
//             ),
//           ),
//         );
//
//       } else {
//
//         throw Exception(
//           data['message'] ?? 'Unable to save availability',
//         );
//       }
//
//     } catch (e) {
//
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               e.toString().replaceFirst('Exception: ', ''),
//             ),
//           ),
//         );
//       }
//
//     } finally {
//
//       if (mounted) {
//         setState(() {
//           isSaving = false;
//         });
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text('Study Availability'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//
//       body: isLoading
//
//           ? const Center(
//         child: CircularProgressIndicator(),
//       )
//
//           : ListView(
//         padding: const EdgeInsets.only(
//           top: 10,
//           bottom: 20,
//         ),
//         children: [
//
//           const Padding(
//             padding: EdgeInsets.all(14),
//             child: Text(
//               'Select the days and hours when you are available to study. '
//                   'You can also configure breaks and your preferred session duration.',
//               style: TextStyle(fontSize: 14),
//             ),
//           ),
//
//           ...days.map(
//                 (day) => buildDayCard(day),
//           ),
//
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: ElevatedButton.icon(
//               onPressed: isSaving
//                   ? null
//                   : saveAvailability,
//               icon: const Icon(Icons.save),
//               label: Text(
//                 isSaving
//                     ? 'Saving...'
//                     : 'Save Availability',
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.all(15),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }













import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AvailabilityDay {
  String name;
  bool enabled;
  TimeOfDay startTime;
  TimeOfDay endTime;
  bool hasBreak;
  TimeOfDay breakStart;
  TimeOfDay breakEnd;
  int sessionDuration;

  AvailabilityDay(this.name)
      : enabled = false,
        startTime = const TimeOfDay(hour: 9, minute: 0),
        endTime = const TimeOfDay(hour: 17, minute: 0),
        hasBreak = false,
        breakStart = const TimeOfDay(hour: 13, minute: 0),
        breakEnd = const TimeOfDay(hour: 14, minute: 0),
        sessionDuration = 60;
}

class StudyAvailabilityScreen extends StatefulWidget {
  const StudyAvailabilityScreen({super.key});

  @override
  State<StudyAvailabilityScreen> createState() =>
      _StudyAvailabilityScreenState();
}

class _StudyAvailabilityScreenState extends State<StudyAvailabilityScreen> {
  late List<AvailabilityDay> days;
  bool isLoading = false;
  bool isSaving = false;

  static const Color _primary = Color(0xFF2563EB);
  static const Color _bg = Color(0xFFF4F6FB);
  static const Color _textDark = Color(0xFF1F2937);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _border = Color(0xFFE5E7EB);
  static const Color _red = Color(0xFFDC2626);
  static const Color _green = Color(0xFF16A34A);

  @override
  void initState() {
    super.initState();
    days = [
      AvailabilityDay('Monday'),
      AvailabilityDay('Tuesday'),
      AvailabilityDay('Wednesday'),
      AvailabilityDay('Thursday'),
      AvailabilityDay('Friday'),
      AvailabilityDay('Saturday'),
      AvailabilityDay('Sunday'),
    ];
    loadAvailability();
  }

  TimeOfDay parseTime(String value, TimeOfDay fallback) {
    try {
      List<String> parts = value.split(':');
      return TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
    } catch (e) {
      return fallback;
    }
  }

  String apiTime(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

  Future<void> loadAvailability() async {
    setState(() => isLoading = true);
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      var response = await http.post(
        Uri.parse(baseUrl + '/view_study_availability'),
        body: {'uid': uid},
      );
      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        List<dynamic> saved = data['availability'] ?? [];
        if (!mounted) return;

        setState(() {
          for (var day in days) {
            day.enabled = false;
            day.hasBreak = false;
          }
          for (var item in saved) {
            AvailabilityDay? day = days
                .cast<AvailabilityDay?>()
                .firstWhere((d) => d!.name == item['day_of_week'],
                orElse: () => null);
            if (day == null) continue;

            day.enabled = true;
            day.startTime = parseTime(item['start_time'], day.startTime);
            day.endTime = parseTime(item['end_time'], day.endTime);

            String bs = item['break_start']?.toString() ?? '';
            String be = item['break_end']?.toString() ?? '';
            day.hasBreak = bs.isNotEmpty && be.isNotEmpty;

            if (day.hasBreak) {
              day.breakStart = parseTime(bs, day.breakStart);
              day.breakEnd = parseTime(be, day.breakEnd);
            }
            day.sessionDuration =
                int.tryParse(item['session_duration'].toString()) ?? 60;
          }
        });
      } else {
        throw Exception(data['message'] ?? 'Unable to load availability');
      }
    } catch (e) {
      if (mounted) _snack(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _snack(String msg, {bool ok = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: ok ? _green : _red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> selectTime(AvailabilityDay day, String field) async {
    TimeOfDay initialTime;
    switch (field) {
      case 'start':
        initialTime = day.startTime;
        break;
      case 'end':
        initialTime = day.endTime;
        break;
      case 'break_start':
        initialTime = day.breakStart;
        break;
      default:
        initialTime = day.breakEnd;
    }

    TimeOfDay? selected =
    await showTimePicker(context: context, initialTime: initialTime);
    if (!mounted || selected == null) return;

    setState(() {
      switch (field) {
        case 'start':
          day.startTime = selected;
          break;
        case 'end':
          day.endTime = selected;
          break;
        case 'break_start':
          day.breakStart = selected;
          break;
        case 'break_end':
          day.breakEnd = selected;
          break;
      }
    });
  }

  Future<void> saveAvailability() async {
    List<AvailabilityDay> selectedDays =
    days.where((day) => day.enabled).toList();

    if (selectedDays.isEmpty) {
      _snack('Please select at least one day');
      return;
    }

    for (var day in selectedDays) {
      int start = day.startTime.hour * 60 + day.startTime.minute;
      int end = day.endTime.hour * 60 + day.endTime.minute;
      if (start >= end) {
        _snack('Invalid study hours for ${day.name}');
        return;
      }
      if (day.hasBreak) {
        int bs = day.breakStart.hour * 60 + day.breakStart.minute;
        int be = day.breakEnd.hour * 60 + day.breakEnd.minute;
        if (bs >= be || bs < start || be > end) {
          _snack('Invalid break time for ${day.name}');
          return;
        }
      }
    }

    setState(() => isSaving = true);
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      List<Map<String, dynamic>> slots = [];
      for (var day in selectedDays) {
        slots.add({
          'day_of_week': day.name,
          'start_time': apiTime(day.startTime),
          'end_time': apiTime(day.endTime),
          'break_start': day.hasBreak ? apiTime(day.breakStart) : '',
          'break_end': day.hasBreak ? apiTime(day.breakEnd) : '',
          'session_duration': day.sessionDuration,
        });
      }

      var response = await http.post(
        Uri.parse(baseUrl + '/save_study_availability'),
        body: {'uid': uid, 'availability': jsonEncode(slots)},
      );

      var data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['status'] == 'ok') {
        if (!mounted) return;
        _snack('Availability saved', ok: true);
      } else {
        throw Exception(data['message'] ?? 'Unable to save');
      }
    } catch (e) {
      if (mounted) _snack(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    int enabledCount = days.where((d) => d.enabled).length;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: _textDark,
        centerTitle: true,
        title: const Text(
          'Study Availability',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.calendar_month_rounded,
                      color: _primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Weekly Availability',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$enabledCount of 7 days available',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: _textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...days.map((d) => _dayCard(d)),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: isSaving ? null : saveAvailability,
                icon: isSaving
                    ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.2,
                  ),
                )
                    : const Icon(Icons.save_rounded, size: 20),
                label: Text(
                  isSaving ? 'Saving...' : 'Save Availability',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dayCard(AvailabilityDay day) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: day.enabled
            ? Border.all(color: _primary.withOpacity(0.3), width: 1.4)
            : null,
        boxShadow: [
          BoxShadow(
            color: day.enabled
                ? _primary.withOpacity(0.08)
                : Colors.black12,
            blurRadius: day.enabled ? 16 : 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
            child: Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: day.enabled
                        ? _primary.withOpacity(0.12)
                        : _bg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      day.name.substring(0, 2),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: day.enabled ? _primary : _textGrey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        day.name,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: _textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        day.enabled
                            ? '${day.startTime.format(context)} – ${day.endTime.format(context)}'
                            : 'Not available',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: day.enabled ? _primary : _textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: day.enabled,
                  activeColor: _primary,
                  onChanged: (v) => setState(() => day.enabled = v),
                ),
              ],
            ),
          ),
          if (day.enabled) ...[
            const Divider(height: 1, color: _border),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _miniLabel('Available Study Hours'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _timeChip(
                          'Start',
                          day.startTime,
                              () => selectTime(day, 'start'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _timeChip(
                          'End',
                          day.endTime,
                              () => selectTime(day, 'end'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(child: Text('Include Break')),
                      Switch(
                        value: day.hasBreak,
                        activeColor: _primary,
                        onChanged: (v) => setState(() => day.hasBreak = v),
                      ),
                    ],
                  ),
                  if (day.hasBreak) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _timeChip(
                            'Break start',
                            day.breakStart,
                                () => selectTime(day, 'break_start'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _timeChip(
                            'Break end',
                            day.breakEnd,
                                () => selectTime(day, 'break_end'),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  _miniLabel('Session Duration'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: _bg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _border),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: day.sessionDuration,
                        isExpanded: true,
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: _primary,
                        ),
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: _textDark,
                        ),
                        items: [25, 30, 45, 60, 90, 120].map((d) {
                          return DropdownMenuItem<int>(
                            value: d,
                            child: Text('$d minutes'),
                          );
                        }).toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setState(() => day.sessionDuration = v);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _miniLabel(String text) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w800,
        color: _textGrey,
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _timeChip(String label, TimeOfDay time, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label.toUpperCase(),
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                color: _textGrey,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                const Icon(Icons.access_time_rounded,
                    size: 14, color: _primary),
                const SizedBox(width: 5),
                Text(
                  time.format(context),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _textDark,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}