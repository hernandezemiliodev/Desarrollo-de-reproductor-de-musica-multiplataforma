import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_playoor_database_bloc/view/player.dart';

import '../blocs/audio_list_bloc.dart';
import '../blocs/audio_list_event.dart';
import '../blocs/audio_list_state.dart';

import '../database/database_helper.dart';
import '../models/audio_item.dart';
import '../theme/app_colors.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  AudioPlayer? audioplayer;
  late final AudioListBloc _audioListBloc;

  @override
  void initState() {
    super.initState();

    audioplayer = AudioPlayer();
    audioplayer?.setReleaseMode(ReleaseMode.stop);

    _audioListBloc = AudioListBloc(databaseHelper: DatabaseHelper.instance);

    _audioListBloc.add(LoadAudioList());
  }

  @override
  void dispose() {
    audioplayer?.dispose();
    _audioListBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AudioListBloc>(
      create: (context) => _audioListBloc,
      child: BlocBuilder<AudioListBloc, AudioListState>(
        builder: (context, state) {
          if (state is AudioListLoading) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: AppColors.accentGold),
              ),
            );
          } else if (state is AudioListError) {
            return Scaffold(
              body: Center(
                child: Text(
                  'Error al cargar audios: ${state.message}',
                  style: TextStyle(color: AppColors.textPrimary),
                ),
              ),
            );
          } else if (state is AudioListLoaded) {
            final List<AudioItem> loadedAudioList = state.audios;

            if (loadedAudioList.isEmpty) {
              return const Scaffold(
                body: Center(
                  child: Text(
                    'No hay audios disponibles.',
                    style: TextStyle(color: AppColors.textPrimary),
                  ),
                ),
              );
            }

            return Player(
              audioplayer: audioplayer!,
              audioList: loadedAudioList,
            );
          }

          return const Scaffold(
            body: Center(
              child: Text(
                'Inicializando...',
                style: TextStyle(color: AppColors.textPrimary),
              ),
            ),
          );
        },
      ),
    );
  }
}
