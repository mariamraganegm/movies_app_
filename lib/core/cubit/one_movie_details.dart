import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieDetailsState {
  final bool isLoading;
  final Map<String, dynamic>? movie;
  final String? error;

  const MovieDetailsState({
    this.isLoading = false,
    this.movie,
    this.error,
  });

  MovieDetailsState copyWith({
    bool? isLoading,
    Map<String, dynamic>? movie,
    String? error,
  }) {
    return MovieDetailsState(
      isLoading: isLoading ?? this.isLoading,
      movie: movie ?? this.movie,
      error: error,
    );
  }
}

class OneMovieDetails extends Cubit<MovieDetailsState> {
  OneMovieDetails() : super(const MovieDetailsState());

  final Dio _dio = Dio();

  Future<void> getDetails(int movieId) async {
    if (isClosed) return;
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final res = await _dio.get(
        'https://movies-api.accel.li/api/v2/movie_details.json',
        queryParameters: {
          'movie_id': movieId,
          'with_images': true,
          'with_cast': true,
        },
      );

      if (isClosed) return;
      emit(
        state.copyWith(
          isLoading: false,
          movie: res.data?['data']?['movie'] as Map<String, dynamic>?,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Fail to load movie details',
        ),
      );
    }
  }
}