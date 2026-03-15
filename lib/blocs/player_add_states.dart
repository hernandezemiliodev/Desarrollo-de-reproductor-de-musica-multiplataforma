import 'package:new_playoor_database_bloc/blocs/player_state.dart';

class InitlState extends PlayState {}


class LoadingState extends PlayState {
  final int index;

  const LoadingState(this.index);

  @override
  List<Object?> get props => [index];
}


class PlayingState extends PlayState {

  final int currentIndex;
  final Duration duration;
  final Duration position;
  final bool playing;
  final double pitch;
  final double  volume;
  PlayingState({
    required this.currentIndex,
    required this.duration,
    required this.position,
    required this.playing,
    required this.pitch,
    required this.volume
  });

  @override
  List<Object?> get props => [currentIndex, duration, position, playing,pitch,volume];

  PlayingState copyWith({
    int? currentIndex,
    Duration? duration,
    Duration? position,
    bool? playing,
    double? pitch,
    double? volume
  }) {
    return PlayingState(
        currentIndex: currentIndex ?? this.currentIndex,
        duration: duration ?? this.duration,
        position: position ?? this.position,
        playing: playing ?? this.playing,
        pitch: pitch ?? this.pitch,
        volume: volume ?? this.volume
    );
  }
}




class ErrorState extends PlayState{
  final String msg;
  const ErrorState(this.msg);

  @override
  List<Object?> get props => [this.msg];

}


class PlayerPauseState extends PlayState{
  final Duration position;

  PlayerPauseState({required this.position});
  @override
  List<Object> get props => [position];




}

