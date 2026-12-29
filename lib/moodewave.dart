import 'dart:async';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class MoodWaveScreen extends StatefulWidget {
  const MoodWaveScreen({super.key});

  @override
  State<MoodWaveScreen> createState() => _MoodWaveScreenState();
}

class _MoodWaveScreenState extends State<MoodWaveScreen> {
  final AudioPlayer player = AudioPlayer();

  PlayerState playerState = PlayerState.stopped;

  Duration duration = Duration.zero;
  Duration position = Duration.zero;

  double volume = 0.6;

  String selectedTrack = '';

  StreamSubscription<PlayerState>? stateSubscription;
  StreamSubscription<Duration>? durationSubscription;
  StreamSubscription<Duration>? positionSubscription;

  final List<Map<String, dynamic>> tracks = [
    {
      'name': 'Rain Sounds',
      'file': 'music/rain.mp3',
      'icon': Icons.water_drop,
      'description': 'Relax with peaceful rain sounds',
    },
    {
      'name': 'Ocean Waves',
      'file': 'music/ocean.mp3',
      'icon': Icons.waves,
      'description': 'Listen to calm ocean waves',
    },
    {
      'name': 'Forest Sounds',
      'file': 'music/forest.mp3',
      'icon': Icons.forest,
      'description': 'Enjoy relaxing nature sounds',
    },
  ];

  @override
  void initState() {
    super.initState();

    player.setReleaseMode(ReleaseMode.loop);

    stateSubscription =
        player.onPlayerStateChanged.listen((state) {
          if (mounted) {
            setState(() {
              playerState = state;
            });
          }
        });

    durationSubscription =
        player.onDurationChanged.listen((value) {
          if (mounted) {
            setState(() {
              duration = value;
            });
          }
        });

    positionSubscription =
        player.onPositionChanged.listen((value) {
          if (mounted) {
            setState(() {
              position = value;
            });
          }
        });
  }

  Future<void> playTrack(
      String name, String file) async {
    try {
      await player.stop();

      setState(() {
        selectedTrack = name;
        position = Duration.zero;
      });

      await player.play(AssetSource(file));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Audio not found. Check your music assets.',
          ),
        ),
      );
    }
  }

  Future<void> togglePlayback() async {
    if (selectedTrack.isEmpty) return;

    if (playerState == PlayerState.playing) {
      await player.pause();
    } else if (playerState == PlayerState.paused) {
      await player.resume();
    }
  }

  String formatTime(Duration time) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    return '${twoDigits(time.inMinutes)}:${twoDigits(time.inSeconds % 60)}';
  }

  @override
  void dispose() {
    stateSubscription?.cancel();
    durationSubscription?.cancel();
    positionSubscription?.cancel();
    player.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double maxDuration =
    duration.inMilliseconds > 0
        ? duration.inMilliseconds.toDouble()
        : 1;

    double currentPosition =
    position.inMilliseconds.toDouble();

    currentPosition =
        currentPosition.clamp(0, maxDuration).toDouble();

    return Scaffold(
      appBar: AppBar(
        title: const Text('MoodWave'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.spa,
                size: 80,
                color: Colors.teal,
              ),
            ),

            const Center(
              child: Text(
                'Relax Your Mind',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Center(
              child: Text(
                'Take a break and refresh yourself',
                style: TextStyle(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Choose Your Relaxation Sound',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ...tracks.map((track) {
              return Card(
                child: ListTile(
                  leading: Icon(
                    track['icon'] as IconData,
                    color: Colors.teal,
                    size: 35,
                  ),
                  title: Text(track['name']),
                  subtitle: Text(track['description']),
                  trailing: const Icon(Icons.play_circle),
                  onTap: () {
                    playTrack(
                      track['name'],
                      track['file'],
                    );
                  },
                ),
              );
            }),

            const SizedBox(height: 25),

            Card(
              color: Colors.teal.shade50,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Text(
                      'Now Playing',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      selectedTrack.isEmpty
                          ? 'Select a relaxation sound'
                          : selectedTrack,
                    ),

                    Slider(
                      min: 0,
                      max: maxDuration,
                      value: currentPosition,
                      onChanged: duration.inMilliseconds == 0
                          ? null
                          : (value) {
                        player.seek(
                          Duration(
                            milliseconds: value.toInt(),
                          ),
                        );
                      },
                    ),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(formatTime(position)),
                        Text(formatTime(duration)),
                      ],
                    ),

                    const SizedBox(height: 10),

                    IconButton(
                      iconSize: 55,
                      color: Colors.teal,
                      icon: Icon(
                        playerState == PlayerState.playing
                            ? Icons.pause_circle
                            : Icons.play_circle,
                      ),
                      onPressed: togglePlayback,
                    ),

                    const SizedBox(height: 10),

                    const Text('Volume'),

                    Slider(
                      value: volume,
                      min: 0,
                      max: 1,
                      onChanged: (value) {
                        setState(() {
                          volume = value;
                        });

                        player.setVolume(value);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}