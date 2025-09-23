import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';

abstract class AuthLocalDataSource {
  Future<String?> saveToken(String? token);
  Future<int?> saveUserID(int? userID);
  Future< String?> saveRole(String?role);
  Future<String?> getToken();
  Future<Unit> deleteToken();
}

class AuthLocalDataSourceUsingSharedPreferences extends AuthLocalDataSource{

  @override
  Future< String?> saveToken(String?token) async{
    final shared = await SharedPreferences.getInstance();
    try{
      await shared.setString('token', token??'');

      return token;
    }catch (e){
      throw LocalStoreException();
    }
  }
  @override
  Future< String?> saveRole(String?role) async{
    final shared = await SharedPreferences.getInstance();
    try{
      await shared.setString('role', role??'');

      return role;
    }catch (e){
      throw LocalStoreException();
    }
  }

  @override
  Future<String?> getToken() async{
    final shared = await SharedPreferences.getInstance();
    try{
      String? response = shared.getString('token');
      return response;
    }catch (e){
      throw LocalStoreException();
    }
  }

  @override
  Future<Unit> deleteToken()async {
    final shared = await SharedPreferences.getInstance();
    try{
      await shared.remove('token');
      return Future.value(unit);
    }catch (e){
      throw LocalStoreException();
    }
  }

  @override
  Future<int?> saveUserID(int? userID) async{
    final shared = await SharedPreferences.getInstance();
    try{
      await shared.setInt('userID', userID??0);

      return userID;
    }catch (e){
      throw LocalStoreException();
    }
  }

}