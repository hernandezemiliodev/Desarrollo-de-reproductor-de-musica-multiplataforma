import 'package:bloc/bloc.dart';
import '../database/database_helper.dart';
import '../models/audio_item.dart';
import 'audio_list_event.dart';
import 'audio_list_state.dart';

class AudioListBloc extends Bloc<AudioListEvent, AudioListState> {
  final DatabaseHelper databaseHelper;

  AudioListBloc({required this.databaseHelper}) : super(AudioListInitial()) {
    on<LoadAudioList>(_onLoadAudioList);
  }

  Future<void> _onLoadAudioList(LoadAudioList event, Emitter<AudioListState> emit) async {
    emit(AudioListLoading());
    try {
      await databaseHelper.insertInitialAudioItems();
      final List<AudioItem> songs = await databaseHelper.getAllAudioItems();
      emit(AudioListLoaded(songs));
    } catch (e) {
      emit(AudioListError('Error al cargar la lista de audios: ${e.toString()}'));
    }
  }
}
