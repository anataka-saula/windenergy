<<<<<<< HEAD
import 'package:get_it/get_it.dart';
import 'package:windenergy/features/data/repositories/session.dart';
import 'package:windenergy/features/data/services/db_service.dart';
=======

>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
import 'package:windenergy/features/domain/entities/pairing_code.dart';
import 'package:windenergy/features/domain/entities/position.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/features/domain/repositories/turbine_repository.dart';
<<<<<<< HEAD
import 'package:windenergy/utils/exceptions.dart';
import 'package:windenergy/utils/result.dart';

class TurbineRepositoryImpl extends TurbineRepository{
  final DbService dbService;

  TurbineRepositoryImpl({required this.dbService});
  @override
  FutureResult<int> createTurbine({String serialNumber = "", String customName ="",Position position = const Position()}) async {
    try{
      final session = GetIt.instance.get<Session>();
      return await dbService.createTurbine(userId:session.userId,serialNumber: serialNumber, customName: customName, position: position);
    } on ServerException catch(e){
      return Error(reason: e.reason);
=======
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
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    }
  }

  @override
<<<<<<< HEAD
  FutureResult<dynamic> deleteTurbine({int turbineId = 0}) async {
   try{
     return await dbService.deleteTurbine(turbineId: turbineId);
   } on ServerException catch(e){
     return Error(reason: e.reason);
   }
=======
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
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
  }

  @override
  FutureResult<int> readCount() async {
<<<<<<< HEAD
    try{
      final session = GetIt.instance.get<Session>();
      return await dbService.readCount(userId: session.userId);
    } on ServerException catch(e){
      return Error(reason: e.reason);
=======
    try {
      return Success<int>(value: _turbines.length);
    } catch (e) {
      return Error<int>(reason: e.toString());
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    }
  }

  @override
<<<<<<< HEAD
  FutureResult<PairingCode> readPairingCode({int turbineId = 0}) async {
    try{
      return await dbService.readPairingCode(turbineId: turbineId);
    } on ServerException catch(e){
      return Error(reason: e.reason);
=======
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
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    }
  }

  @override
  FutureResult<double> readTotalPowerW() async {
<<<<<<< HEAD
    try{
      final session = GetIt.instance.get<Session>();
      return await dbService.readTotalPowerW(userId: session.userId);
    } on ServerException catch(e){
      return Error(reason: e.reason);
=======
    try {
      // Aucune puissance n'est disponible dans l'entité Turbine.
      return Success<double>(value: 0.0);
    } catch (e) {
      return Error<double>(reason: e.toString());
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    }
  }

  @override
<<<<<<< HEAD
  FutureResult<dynamic> readTurbineActivation() async {
    try{
      return await dbService.readTurbineActivation();
    } on ServerException catch(e){
      return Error(reason: e.reason);
=======
  FutureResult readTurbineActivation() async {
    try {
      final activeCount = _turbines
          .where((turbine) =>
              turbine.status == TurbineStatus.active)
          .length;

      return Success<int>(value: activeCount);
    } catch (e) {
      return Error(reason: e.toString());
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    }
  }

  @override
  FutureResult<List<Turbine>> readTurbines() async {
<<<<<<< HEAD
    try{
      final session = GetIt.instance.get<Session>();
      return await dbService.readTurbines(userId: session.userId);
    } on ServerException catch(e){
      return Error(reason:e.reason);
=======
    try {
      return Success<List<Turbine>>(
        value: List.unmodifiable(_turbines),
      );
    } catch (e) {
      return Error<List<Turbine>>(reason: e.toString());
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    }
  }

  @override
<<<<<<< HEAD
  FutureResult<dynamic> updateTurbine({int turbineId = 0, String customName = "", Position position = const Position()}) async {
    try{
      return await dbService.updateTurbine(turbineId: turbineId, customName: customName, position: position);
    } on ServerException catch(e){
      return Error(reason: e.reason);
    }
  }
}
=======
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
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
