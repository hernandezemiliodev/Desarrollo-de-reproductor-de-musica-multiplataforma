import 'package:new_playoor_database_bloc/blocs/player_event.dart';

class PlayerLoadEvent extends PlayerEvent {
  final int index;
  final Duration position;
  final Duration duration;

  PlayerLoadEvent(this.index, this.position, this.duration);

  @override
  List<Object> get props => [index, position, duration];
}

class PlayEvent extends PlayerEvent{
  final int index;
  final Duration position;
  final Duration duration;

  const PlayEvent(this.index, this.position, this.duration);
  @override
  List<Object> get props => [index, position, duration];
}

class PauseEvent extends PlayerEvent{
  final int index;
  final Duration position;
  final Duration duration;

  const PauseEvent(this.index, this.position, this.duration);
  @override
  List<Object> get props => [index, position, duration];
}

class NextEvent extends PlayerEvent{
  const NextEvent();
  @override
  List<Object> get props => [];
}

class PrevEvent extends PlayerEvent{
  const PrevEvent();
  @override
  List<Object> get props => [];
}

class PlayPauseEvent extends PlayerEvent{
  const PlayPauseEvent();
  @override
  List<Object> get props => [];
}

class seekEvent extends PlayerEvent{
  final Duration position;
  const seekEvent(this.position);

  @override
  List<Object> get props => [position];
}

class UpdatePositionEvent extends PlayerEvent {
  final Duration position;
  const UpdatePositionEvent(this.position);

  @override
  List<Object> get props => [position];
}

class UpdateDurationEvent extends PlayerEvent {
  final Duration duration;
  const UpdateDurationEvent(this.duration);

  @override
  List<Object> get props => [duration];
}

class ChangePitchEvent extends PlayerEvent {
  final double pitch;
  const ChangePitchEvent(this.pitch);

  @override
  List<Object> get props => [pitch];
}

class ChangeVolumeEvent extends PlayerEvent {
  final double volume;
  const ChangeVolumeEvent(this.volume);

  @override
  List<Object> get props => [volume];
}