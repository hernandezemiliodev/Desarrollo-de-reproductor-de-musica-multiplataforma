import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slider_drawer/flutter_slider_drawer.dart';

import '../blocs/player_state.dart';
import '../blocs/player_add_states.dart';
import '../blocs/player_bloc.dart';
import '../blocs/player_load_events.dart';

import '../models/audio_item.dart';
import '../theme/app_colors.dart';
import 'menu_drawer.dart';
import 'main_app_bar.dart';


class Player extends StatefulWidget {
  final AudioPlayer audioplayer;
  final List<AudioItem> audioList;

  const Player({Key? key, required this.audioplayer, required this.audioList}) : super(key: key);

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  PageController? pageController;
  double? _sliderValue;

  final GlobalKey<SliderDrawerState> _sliderDrawerKey = GlobalKey<SliderDrawerState>();


  late final PlayerBloc bloc = PlayerBloc(
    audioPlayer: widget.audioplayer,
    canciones: widget.audioList,
  );

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: 0);
    bloc.add(PlayerLoadEvent(0, Duration.zero, Duration.zero));
  }

  @override
  void dispose() {
    pageController?.dispose();
    bloc.close();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  Widget _buildPlayPauseButton(bool isPlaying, BuildContext context) {
    return GestureDetector(
      onTap: () {
        BlocProvider.of<PlayerBloc>(context).add(const PlayPauseEvent());
      },
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.backgroundGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.accentGold.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            isPlaying ? CupertinoIcons.pause_fill : CupertinoIcons.play_fill,
            color: AppColors.accentGold,
            size: 40,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PlayerBloc>.value(
      value: bloc,
      child: BlocBuilder<PlayerBloc, PlayState>(
        builder: (context, state) {
          if (state is InitlState) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: AppColors.accentGold),
              ),
            );
          } else if (state is LoadingState) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(color: AppColors.accentGold),
                    const SizedBox(height: 16),
                    Text(
                      'Cargando: ${widget.audioList[state.index].title}...',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.textPrimary),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is ErrorState) {
            return Scaffold(
              body: Center(
                child: Text('Error: ${state.msg}', style: const TextStyle(color: Colors.red)),
              ),
            );
          } else if (state is PlayingState) {
            final currentPosition = state.position;
            final totalDuration = state.duration;
            final isPlaying = state.playing;

            final displayValue = (_sliderValue ?? currentPosition.inSeconds.toDouble());


            return Scaffold(
              backgroundColor: AppColors.backgroundDark,
              body: SliderDrawer(
                key: _sliderDrawerKey,
                slider: MenuDrawer(
                  currentPitch: state.pitch,
                  currentVolume: state.volume,
                ),
                child: Column(
                  children: [
                    MainAppBar(sliderDrawerKey: _sliderDrawerKey),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: AppColors.backgroundGradient,
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 4,
                              child: PageView.builder(
                                controller: pageController,
                                itemCount: widget.audioList.length,
                                onPageChanged: (index) {
                                  if (index != state.currentIndex) {
                                    BlocProvider.of<PlayerBloc>(context).add(PlayerLoadEvent(index, Duration.zero, Duration.zero));
                                  }
                                },
                                itemBuilder: (context, index) {
                                  final audio = widget.audioList[index];

                                  return LayoutBuilder(
                                      builder: (context, constraints) {
                                        final maxAllowedSize = (constraints.maxHeight * 0.8).clamp(0.0, 400.0);
                                        final imageSize = (constraints.maxWidth * 0.7).clamp(0.0, maxAllowedSize);
                                        final finalImageSize = imageSize > 0 ? imageSize : 1.0;

                                        return SingleChildScrollView(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Container(
                                                  width: finalImageSize,
                                                  height: finalImageSize,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(20),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black.withOpacity(0.5),
                                                        spreadRadius: 5,
                                                        blurRadius: 15,
                                                        offset: const Offset(0, 8),
                                                      ),
                                                    ],
                                                    image: DecorationImage(
                                                      image: AssetImage(audio.imagePath),
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 30),
                                                Text(
                                                  audio.title,
                                                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                                    color: AppColors.textPrimary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  audio.artist,
                                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                    color: AppColors.textSecondary,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }
                                  );
                                },
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Slider(
                                        min: 0.0,
                                        max: totalDuration.inSeconds.toDouble(),
                                        value: displayValue.clamp(0.0, totalDuration.inSeconds.toDouble()),

                                        onChanged: (value) {
                                          setState(() {
                                            _sliderValue = value;
                                          });
                                        },

                                        onChangeEnd: (value) {
                                          BlocProvider.of<PlayerBloc>(context).add(seekEvent(Duration(seconds: value.toInt())));

                                          setState(() {
                                            _sliderValue = null;
                                          });
                                        },
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            _formatDuration(Duration(seconds: displayValue.toInt())),
                                            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                                          ),
                                          Text(
                                            _formatDuration(totalDuration),
                                            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 20),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [

                                        IconButton(
                                          iconSize: 48,
                                          icon: const Icon(CupertinoIcons.backward_fill, color: AppColors.accentGold),
                                          onPressed: () {
                                            BlocProvider.of<PlayerBloc>(context).add(const PrevEvent());
                                          },
                                        ),
                                        const SizedBox(width: 20),
                                        _buildPlayPauseButton(isPlaying, context),
                                        const SizedBox(width: 20),
                                        IconButton(
                                          iconSize: 48,
                                          icon: const Icon(CupertinoIcons.forward_fill, color: AppColors.accentGold),
                                          onPressed: () {
                                            BlocProvider.of<PlayerBloc>(context).add(const NextEvent());
                                          },
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 40),
                                  ],
                                ),
                              ),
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
          return const SizedBox.shrink();
        },
      ),
    );
  }
}