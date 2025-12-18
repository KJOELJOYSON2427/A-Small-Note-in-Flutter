import 'package:cuperico/models.dart';
import 'package:flutter/foundation.dart';

@immutable 
abstract class LoginApiProtocol{
  const LoginApiProtocol();
  
  Future<LoginHandle?> login({
    required String email,
    required String password
});
}


@immutable
class LoginApi implements LoginApiProtocol{
  
  // const LoginApi._sharedInstance();
  //  static const LoginApi _shared =LoginApi._sharedInstance();
  // factory LoginApi.instance()=>_shared;
  
  @override
  Future<LoginHandle?> login({required String email, required String password}) =>
      Future.delayed(const Duration(seconds: 2),
          ()=> email == "foo@bar.com" && password == "foobar")
          .then((isLoggenIn)=>isLoggenIn? const LoginHandle.fooBar() : null);
  
}

