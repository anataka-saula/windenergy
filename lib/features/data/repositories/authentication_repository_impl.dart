<<<<<<< HEAD
import 'package:get_it/get_it.dart';
import 'package:windenergy/features/data/repositories/session.dart';
=======
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
import 'package:windenergy/features/data/services/db_service.dart';
import 'package:windenergy/features/domain/repositories/authentication_repository.dart';
import 'package:windenergy/utils/exceptions.dart';
import 'package:windenergy/utils/result.dart';

class AuthenticationRepositoryImpl extends AuthenticationRepository{
  final DbService dbService;
<<<<<<< HEAD
  Session? session;
  final getIt = GetIt.instance;

  AuthenticationRepositoryImpl({required this.dbService, this.session});
=======

  AuthenticationRepositoryImpl({required this.dbService});
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc

  @override
  FutureResult<dynamic> signIn({String email = "", String password = ""}) async {
    try{
<<<<<<< HEAD
      final ret =  (await dbService.signIn(email: email, password: password)) as Success<String>;
      session = Session(userId: ret.value!);
      if(!getIt.isRegistered<Session>()){
        getIt.registerSingleton<Session>(session!);
      }
      return Success();
=======
      return await dbService.signIn(email: email, password: password);
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    } on ServerException catch(e){
      return Error(reason: e.reason);
    }
  }

  @override
  FutureResult<dynamic> signOut() async {
   try{
<<<<<<< HEAD
     await dbService.signOut();
     session = null;
     if(getIt.isRegistered<Session>()){
       getIt.unregister<Session>();
     }
     return Success();
=======
     return await dbService.signOut();
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
   } on ServerException catch(e){
     return Error(reason: e.reason);
   }
  }

  @override
  FutureResult<dynamic> signUp({String fullName = "", String email = "", String password = ""}) async {
    try{
<<<<<<< HEAD
      final result =  (await dbService.signUp(fullName: fullName, email: email, password: password)) as Success<String>;
      session = Session(userId: result.value!);
      if(!getIt.isRegistered<Session>()){
        getIt.registerSingleton<Session>(session!);
      }
      return Success();
=======
      return await dbService.signUp(fullName: fullName, email: email, password: password);
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
    } on ServerException catch(e){
      return Error(reason: e.reason);
    }
  }
<<<<<<< HEAD

  @override
  FutureResult<bool> isSignedIn() async {
    return Success<bool>(value: session != null);
  }
=======
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
}