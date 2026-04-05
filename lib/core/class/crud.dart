import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/function/check_internet.dart';

class Crud {
  Future<Either<StatusRequest, Map>> postData(String linkurl, Map data) async {
    try{

      if (await checkInternet()) {
        var response = await http.post(Uri.parse(linkurl), body: jsonEncode(data), headers: {"Content-Type": "application/json"},);
        print(response.statusCode) ;
        if (response.statusCode == 200 || response.statusCode == 201) {
          Map responsebody = jsonDecode(response.body);
          print(responsebody);
          return Right (responsebody);
        }
        else {
          return const Left(StatusRequest.serverFailure);
        }
      } else {
        return const Left(StatusRequest.offlineFailure);
      }

    }catch (e){
      print("Error in Crud postData: $e");
      return Left(StatusRequest.serverExeption);
    }
  }
}