import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/combat.dart';

class CombatCubit extends Cubit<List<Combat>> {
  CombatCubit() : super([]);

  void addCombat(Combat combat) {
    emit([...state, combat]);
  }
}
