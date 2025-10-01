import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/api_service.dart';
import '../data/photo_model.dart';
import 'photo_state.dart';

class PhotoCubit extends Cubit<PhotoState> {
  final ApiService apiService;

  PhotoCubit(this.apiService) : super(PhotoLoading());

  void loadPhotos() async {
    emit(PhotoLoading());
    try {
      final photos = await apiService.fetchPhotos();
for (var p in photos.take(5)) {
  print('>>> Photo URL: ${p.imgSrc}');
}
      emit(PhotoLoaded(photos));
    } catch (e) {
      emit(PhotoError('Ошибка загрузки данных: ${e.toString()}'));
    }
  }
}
