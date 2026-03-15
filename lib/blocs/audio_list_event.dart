
import 'package:equatable/equatable.dart';

abstract class AudioListEvent extends Equatable {
  const AudioListEvent();

  @override
  List<Object> get props => [];
}

class LoadAudioList extends AudioListEvent {}