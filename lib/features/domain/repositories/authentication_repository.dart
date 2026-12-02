import 'package:windenergy/utils/result.dart';

abstract class AuthenticationRepository {
  FutureResult signIn({String email, String password});
  FutureResult signUp({String fullName, String email, String password});
  FutureResult signOut();
<<<<<<< HEAD
  FutureResult<bool> isSignedIn();
=======
>>>>>>> 853fe491cd8d03f7d6aba735c657c08175f0e4fc
}