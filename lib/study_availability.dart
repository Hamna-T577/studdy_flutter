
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

class _StudyAvailabilityScreenState
    extends State<StudyAvailabilityScreen> {

  late List<AvailabilityDay> days;

  bool isLoading = false;
  bool isSaving = false;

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

  // Convert HH:mm into TimeOfDay
  TimeOfDay parseTime(
      String value, TimeOfDay fallback) {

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

  // Convert TimeOfDay into HH:mm
  String apiTime(TimeOfDay time) {

    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }

  // Load saved availability
  Future<void> loadAvailability() async {

    setState(() {
      isLoading = true;
    });

    try {

      SharedPreferences prefs =
      await SharedPreferences.getInstance();

      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      var response = await http.post(
        Uri.parse(baseUrl + '/view_study_availability'),
        body: {
          'uid': uid,
        },
      );

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

        List<dynamic> saved =
            data['availability'] ?? [];

        if (!mounted) return;

        setState(() {

          for (var day in days) {

            day.enabled = false;
            day.hasBreak = false;
          }

          for (var item in saved) {

            AvailabilityDay? day = days.cast<AvailabilityDay?>().firstWhere(
                  (d) => d!.name == item['day_of_week'],
              orElse: () => null,
            );

            if (day == null) continue;

            day.enabled = true;

            day.startTime = parseTime(
              item['start_time'],
              day.startTime,
            );

            day.endTime = parseTime(
              item['end_time'],
              day.endTime,
            );

            String breakStart =
                item['break_start']?.toString() ?? '';

            String breakEnd =
                item['break_end']?.toString() ?? '';

            day.hasBreak =
                breakStart.isNotEmpty && breakEnd.isNotEmpty;

            if (day.hasBreak) {

              day.breakStart = parseTime(
                breakStart,
                day.breakStart,
              );

              day.breakEnd = parseTime(
                breakEnd,
                day.breakEnd,
              );
            }

            day.sessionDuration =
                int.tryParse(
                  item['session_duration'].toString(),
                ) ?? 60;
          }
        });

      } else {

        throw Exception(
          data['message'] ?? 'Unable to load availability',
        );
      }

    } catch (e) {

      if (mounted) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.toString().replaceFirst('Exception: ', ''),
            ),
          ),
        );
      }

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Select a time
  Future<void> selectTime(
      AvailabilityDay day, String field) async {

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

    TimeOfDay? selected = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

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

  // Build time selection button
  Widget timeButton(
      String title,
      TimeOfDay time,
      VoidCallback onPressed) {

    return OutlinedButton(
      onPressed: onPressed,
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            time.format(context),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Build each weekday card
  Widget buildDayCard(AvailabilityDay day) {

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [

            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                day.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                day.enabled
                    ? 'Available for studying'
                    : 'Not available',
              ),
              value: day.enabled,
              onChanged: (value) {
                setState(() {
                  day.enabled = value ?? false;
                });
              },
            ),

            if (day.enabled) ...[

              const Divider(),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Available Study Hours',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Wrap(
                spacing: 12,
                children: [

                  timeButton(
                    'Start Time',
                    day.startTime,
                        () => selectTime(day, 'start'),
                  ),

                  timeButton(
                    'End Time',
                    day.endTime,
                        () => selectTime(day, 'end'),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Include a break'),
                value: day.hasBreak,
                onChanged: (value) {
                  setState(() {
                    day.hasBreak = value ?? false;
                  });
                },
              ),

              if (day.hasBreak) ...[

                Wrap(
                  spacing: 12,
                  children: [

                    timeButton(
                      'Break Start',
                      day.breakStart,
                          () => selectTime(day, 'break_start'),
                    ),

                    timeButton(
                      'Break End',
                      day.breakEnd,
                          () => selectTime(day, 'break_end'),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 10),

              DropdownButtonFormField<int>(
                value: day.sessionDuration,
                decoration: const InputDecoration(
                  labelText: 'Preferred Study Session Duration',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  25, 30, 45, 60, 90, 120,
                ].map((duration) {

                  return DropdownMenuItem<int>(
                    value: duration,
                    child: Text('$duration minutes'),
                  );

                }).toList(),
                onChanged: (value) {

                  if (value != null) {
                    setState(() {
                      day.sessionDuration = value;
                    });
                  }
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Save availability
  Future<void> saveAvailability() async {

    List<AvailabilityDay> selectedDays =
    days.where((day) => day.enabled).toList();

    if (selectedDays.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one available day'),
        ),
      );

      return;
    }

    // Validate each selected day
    for (var day in selectedDays) {

      int start = day.startTime.hour * 60 +
          day.startTime.minute;

      int end = day.endTime.hour * 60 +
          day.endTime.minute;

      if (start >= end) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Invalid study hours for ${day.name}',
            ),
          ),
        );
        return;
      }

      if (day.hasBreak) {

        int breakStart = day.breakStart.hour * 60 +
            day.breakStart.minute;

        int breakEnd = day.breakEnd.hour * 60 +
            day.breakEnd.minute;

        if (breakStart >= breakEnd ||
            breakStart < start ||
            breakEnd > end) {

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Invalid break time for ${day.name}',
              ),
            ),
          );

          return;
        }
      }
    }

    setState(() {
      isSaving = true;
    });

    try {

      SharedPreferences prefs =
      await SharedPreferences.getInstance();

      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      List<Map<String, dynamic>> slots = [];

      for (var day in selectedDays) {

        slots.add({

          'day_of_week': day.name,

          'start_time': apiTime(day.startTime),

          'end_time': apiTime(day.endTime),

          'break_start': day.hasBreak
              ? apiTime(day.breakStart)
              : '',

          'break_end': day.hasBreak
              ? apiTime(day.breakEnd)
              : '',

          'session_duration': day.sessionDuration,
        });
      }

      var response = await http.post(
        Uri.parse(baseUrl + '/save_study_availability'),
        body: {
          'uid': uid,
          'availability': jsonEncode(slots),
        },
      );

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Study availability saved successfully!',
            ),
          ),
        );

      } else {

        throw Exception(
          data['message'] ?? 'Unable to save availability',
        );
      }

    } catch (e) {

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.toString().replaceFirst('Exception: ', ''),
            ),
          ),
        );
      }

    } finally {

      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Study Availability'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: isLoading

          ? const Center(
        child: CircularProgressIndicator(),
      )

          : ListView(
        padding: const EdgeInsets.only(
          top: 10,
          bottom: 20,
        ),
        children: [

          const Padding(
            padding: EdgeInsets.all(14),
            child: Text(
              'Select the days and hours when you are available to study. '
                  'You can also configure breaks and your preferred session duration.',
              style: TextStyle(fontSize: 14),
            ),
          ),

          ...days.map(
                (day) => buildDayCard(day),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: isSaving
                  ? null
                  : saveAvailability,
              icon: const Icon(Icons.save),
              label: Text(
                isSaving
                    ? 'Saving...'
                    : 'Save Availability',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
