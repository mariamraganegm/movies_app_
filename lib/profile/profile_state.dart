import '../../models/movies_model.dart';

class ProfileState {
  final String name;
  final String phone;
  final int avatarIndex;
  final int tabIndex;
  final List<Movie> watchList;
  final List<Movie> history;

  const ProfileState({
    this.name = 'John Safwat',
    this.phone = '01200000000',
    this.avatarIndex = 0,
    this.tabIndex = 0,
    this.watchList = const [],
    this.history = const [],
  });
}