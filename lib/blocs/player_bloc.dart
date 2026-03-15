import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:new_playoor_database_bloc/blocs/player_state.dart';
import 'package:new_playoor_database_bloc/blocs/player_add_states.dart';
import 'package:new_playoor_database_bloc/blocs/player_event.dart';
import 'package:new_playoor_database_bloc/blocs/player_load_events.dart';
import '../models/audio_item.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayState> {
  final AudioPlayer audioPlayer;
  final List<AudioItem> canciones;
  StreamSubscription? position, duracion, estado;
  bool _userHasInteracted = false;

  PlayerBloc({required this.audioPlayer, required this.canciones})
      : super(InitlState()) {
    on<PlayerLoadEvent>(cargando);
    on<PlayEvent>(reproduciendo);
    on<PauseEvent>(pausando);
    on<PlayPauseEvent>(playpausando);
    on<NextEvent>(siguiente);
    on<PrevEvent>(anterior);
    on<seekEvent>(buscando);
    on<UpdatePositionEvent>(_updatePosition);
    on<UpdateDurationEvent>(_updateDuration);
    on<ChangePitchEvent>(_cambiarPitch);
    on<ChangeVolumeEvent>(_cambiarVolume);

    audioPlayer.onDurationChanged.listen((d) {
      add(UpdateDurationEvent(d));
    });

    audioPlayer.onPositionChanged.listen((p) {
      add(UpdatePositionEvent(p));
    });

    audioPlayer.onPlayerStateChanged.listen((s) {
      if (s == PlayerState.completed) {
        add(const NextEvent());
      }
    });

    audioPlayer.onPlayerStateChanged.listen((event) {
      if (event == PlayerState.playing && state is PlayingState) {
        final estadoactual = state as PlayingState;
        if (!estadoactual.playing) {
          add(const PlayPauseEvent());
        }
      }

      if (event == PlayerState.paused && state is PlayingState) {
        final estadoactual = state as PlayingState;
        if (estadoactual.playing) {
          add(const PlayPauseEvent());
        }
      }
    });
  }

  Future<void> cargando(PlayerLoadEvent event, Emitter<PlayState> emit) async {
    emit(LoadingState(event.index));
    try {
      final assetPath = canciones[event.index].assetPath;
      await audioPlayer.setSourceAsset(assetPath);
      emit(PlayingState(
        currentIndex: event.index,
        duration: event.duration,
        position: Duration.zero,
        playing: true,
        pitch: 1.0,
        volume: 1.0,
      ));
      await audioPlayer.resume();
    } catch (e) {
      emit(ErrorState("Error al cargar el audio: $e"));
      debugPrint("Error en cargando(): $e");
    }
  }

  Future<void> reproduciendo(PlayEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      await audioPlayer.resume();
      emit(estadoActual.copyWith(playing: true));
    }
  }

  Future<void> pausando(PauseEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      await audioPlayer.pause();
      emit(estadoActual.copyWith(playing: false));
    }
  }

  Future<void> playpausando(PlayPauseEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      if (estadoActual.playing) {
        await audioPlayer.pause();
        emit(estadoActual.copyWith(playing: false));
      } else {
        await audioPlayer.resume();
        emit(estadoActual.copyWith(playing: true));
      }
    }
  }

  Future<void> siguiente(NextEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      final nuevoIndex = (estadoActual.currentIndex + 1) % canciones.length;
      add(PlayerLoadEvent(nuevoIndex, Duration.zero, Duration.zero));
    }
  }

  Future<void> anterior(PrevEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      final nuevoIndex = (estadoActual.currentIndex - 1 + canciones.length) % canciones.length;
      add(PlayerLoadEvent(nuevoIndex, Duration.zero, Duration.zero));
    }
  }

  Future<void> buscando(seekEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      try {
        await audioPlayer.seek(event.position);
        emit(estadoActual.copyWith(position: event.position));
      } catch (e) {
        emit(ErrorState("Error al buscar posición: $e"));
        debugPrint("Error en buscando(): $e");
      }
    }
  }

  void _updatePosition(UpdatePositionEvent event, Emitter<PlayState> emit) {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      emit(estadoActual.copyWith(position: event.position));
    }
  }

  void _updateDuration(UpdateDurationEvent event, Emitter<PlayState> emit) {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      emit(estadoActual.copyWith(duration: event.duration));
    }
  }

  Future<void> _cambiarPitch(ChangePitchEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      try {
        await audioPlayer.setPlaybackRate(event.pitch);
        emit(estadoActual.copyWith(pitch: event.pitch));
      } catch (e) {
        emit(ErrorState("Error al cambiar el pitch: $e"));
      }
    }
  }

  Future<void> _cambiarVolume(ChangeVolumeEvent event, Emitter<PlayState> emit) async {
    if (state is PlayingState) {
      final estadoActual = state as PlayingState;
      try {
        await audioPlayer.setVolume(event.volume);
        emit(estadoActual.copyWith(volume: event.volume));
      } catch (e) {
        emit(ErrorState("Error al cambiar el volumen: $e"));
      }
    }
  }

  @override
  Future<void> close() async {
    try {
      await audioPlayer.dispose();
      await position?.cancel();
      await duracion?.cancel();
      await estado?.cancel();
    } catch (e) {
      debugPrint("Error al cerrar el reproductor: $e");
    }
    return super.close();
  }
}
