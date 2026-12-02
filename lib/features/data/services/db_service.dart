import 'package:windenergy/features/domain/entities/pairing_code.dart';
<<<<<<< HEAD
import 'package:windenergy/features/domain/entities/position.dart';
=======
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/utils/result.dart';
import 'package:windenergy/features/domain/entities/profile.dart';

abstract class DbService {
<<<<<<< HEAD
  FutureResult<String> signIn({String email, String password});
  FutureResult<String> signUp({String fullName, String email, String password});
  FutureResult signOut();
  FutureResult<Profile> readProfile({String userId});
  FutureResult<int> readCount({String userId});
  FutureResult<double> readTotalPowerW({String userId});
  FutureResult<List<Turbine>> readTurbines({String userId});
  FutureResult<int> createTurbine({String userId, String serialNumber, String customName, Position position});
  FutureResult<PairingCode> readPairingCode({int turbineId});
  FutureResult readTurbineActivation();
  FutureResult updateTurbine({int turbineId, String customName, Position position});
=======
  FutureResult signIn({String email, String password});
  FutureResult signUp({String fullName, String email, String password});
  FutureResult signOut();
  FutureResult<Profile> readProfile();
  FutureResult<int> readCount();
  FutureResult<double> readTotalPowerW();
  FutureResult<List<Turbine>> readTurbines();
  FutureResult<int> createTurbine({String serialNumber, String customName, double latitude, double longitude});
  FutureResult<PairingCode> readPairingCode({int turbineId});
  FutureResult readTurbineActivation();
  FutureResult updateTurbine({int turbineId, String customName, double latitude, double longitude});
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
  FutureResult deleteTurbine({int turbineId});
}