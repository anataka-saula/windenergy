<<<<<<< HEAD
import 'package:get_it/get_it.dart';
=======
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
import 'package:windenergy/features/data/services/db_service.dart';
import 'package:windenergy/features/domain/entities/profile.dart';
import 'package:windenergy/features/domain/repositories/profile_repository.dart';
import 'package:windenergy/utils/exceptions.dart';
import 'package:windenergy/utils/result.dart';
<<<<<<< HEAD
import 'package:windenergy/features/data/repositories/session.dart';
=======
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc

class ProfileRepositoryImpl extends ProfileRepository{
  final DbService dbService;

  ProfileRepositoryImpl({required this.dbService});

  @override
  FutureResult<Profile> readProfile() async {
    try{
<<<<<<< HEAD
      final session = GetIt.instance.get<Session>();
      return await dbService.readProfile(userId: session.userId);
=======
      return await dbService.readProfile();
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    } on ServerException catch(e){
      return Error(reason: e.reason);
    }
  }
}