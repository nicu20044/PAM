import 'package:flutter_bloc/flutter_bloc.dart';

/// Starea este multimea de id-uri ale produselor favorite.
class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit() : super(<String>{});

  final _seeded = <String>{};

  /// Aplica o singura data valoarea "isFavorite" venita de la API pentru un produs,
  /// ca sa nu suprascrie alegerea utilizatorului la o a doua deschidere.
  void seedOnce(String id, bool isFav) {
    if (!_seeded.add(id)) return;
    if (isFav && !state.contains(id)) emit({...state, id});
  }

  void toggle(String id) {
    final s = {...state};
    if (!s.remove(id)) s.add(id);
    emit(s);
  }

  bool isFavorite(String id) => state.contains(id);
}