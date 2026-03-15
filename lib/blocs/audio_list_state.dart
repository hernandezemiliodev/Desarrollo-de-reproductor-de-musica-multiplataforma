import 'package:equatable/equatable.dart';

import '../models/audio_item.dart';

abstract class AudioListState extends Equatable {
  const AudioListState();

  @override
  List<Object> get props => [];
}

class AudioListInitial extends AudioListState {}

class AudioListLoading extends AudioListState {}

class AudioListLoaded extends AudioListState {
  final List<AudioItem> audios;

  const AudioListLoaded(this.audios);

  @override
  List<Object> get props => [audios];
}

class AudioListError extends AudioListState {
  final String message;

  const AudioListError(this.message);

  @override
  List<Object> get props => [message];
}