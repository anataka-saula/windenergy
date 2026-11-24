
import 'package:windenergy/features/domain/entities/pairing_code.dart';
import 'package:windenergy/features/domain/entities/position.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/features/domain/repositories/turbine_repository.dart';
import 'package:windenergy/utils/result.dart';

class TurbineRepositoryImpl extends TurbineRepository {
  // Stockage temporaire en mémoire
  final List<Turbine> _turbines = [];
  final List<PairingCode> _pairingCodes = [];

  int _nextId = 1;

  @override
  FutureResult<int> createTurbine({
    String serialNumber = "",
    String customName = "",
    Position position = const Position(),
  }) async {
    try {
      if (serialNumber.isEmpty) {
        return Error<int>(
          reason: "Le numéro de série est obligatoire",
        );
      }

      final exists = _turbines.any(
        (turbine) => turbine.serialNumber == serialNumber,
      );

      if (exists) {
        return Error<int>(
          reason: "Cette éolienne existe déjà",
        );
      }

      final turbine = Turbine(
        id: _nextId++,
        serialNumber: serialNumber,
        customName: customName,
        position: position,
        status: TurbineStatus.inactive,
        createdAt: DateTime.now(),
      );

      _turbines.add(turbine);

      return Success<int>(value: turbine.id);
    } catch (e) {
      return Error<int>(reason: e.toString());
    }
  }

  @override
  FutureResult deleteTurbine({int turbineId = 0}) async {
    try {
      final index = _turbines.indexWhere(
        (turbine) => turbine.id == turbineId,
      );

      if (index == -1) {
        return Error(reason: "Éolienne introuvable");
      }

      _turbines.removeAt(index);

      _pairingCodes.removeWhere(
        (code) => code.turbineId == turbineId,
      );

      return Success(value: true);
    } catch (e) {
      return Error(reason: e.toString());
    }
  }

  @override
  FutureResult<int> readCount() async {
    try {
      return Success<int>(value: _turbines.length);
    } catch (e) {
      return Error<int>(reason: e.toString());
    }
  }

  @override
  FutureResult<PairingCode> readPairingCode({
    int turbineId = 0,
  }) async {
    try {
      final index = _pairingCodes.lastIndexWhere(
        (code) => code.turbineId == turbineId,
      );

      if (index == -1) {
        return Error<PairingCode>(
          reason: "Aucun code d'association trouvé",
        );
      }

      return Success<PairingCode>(
        value: _pairingCodes[index],
      );
    } catch (e) {
      return Error<PairingCode>(reason: e.toString());
    }
  }

  @override
  FutureResult<double> readTotalPowerW() async {
    try {
      // Aucune puissance n'est disponible dans l'entité Turbine.
      return Success<double>(value: 0.0);
    } catch (e) {
      return Error<double>(reason: e.toString());
    }
  }

  @override
  FutureResult readTurbineActivation() async {
    try {
      final activeCount = _turbines
          .where((turbine) =>
              turbine.status == TurbineStatus.active)
          .length;

      return Success<int>(value: activeCount);
    } catch (e) {
      return Error(reason: e.toString());
    }
  }

  @override
  FutureResult<List<Turbine>> readTurbines() async {
    try {
      return Success<List<Turbine>>(
        value: List.unmodifiable(_turbines),
      );
    } catch (e) {
      return Error<List<Turbine>>(reason: e.toString());
    }
  }

  @override
  FutureResult updateTurbine({
    int turbineId = 0,
    String customName = "",
    Position position = const Position(),
  }) async {
    try {
      final index = _turbines.indexWhere(
        (turbine) => turbine.id == turbineId,
      );

      if (index == -1) {
        return Error(reason: "Éolienne introuvable");
      }

      final oldTurbine = _turbines[index];

      final updatedTurbine = Turbine(
        id: oldTurbine.id,
        serialNumber: oldTurbine.serialNumber,
        customName: customName,
        position: position,
        status: oldTurbine.status,
        createdAt: oldTurbine.createdAt,
      );

      _turbines[index] = updatedTurbine;

      return Success(value: true);
    } catch (e) {
      return Error(reason: e.toString());
    }
  }
}
