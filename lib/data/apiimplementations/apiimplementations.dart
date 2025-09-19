



import 'dart:convert';

import 'package:allaboutfirebase/data/apiimplementations/apialltypes.dart';
import 'package:allaboutfirebase/data/appexceptions/exceptionstypes.dart';
import 'package:http/http.dart'as http;

class ApiImplementations implements ApiAllType{
  @override
  Future deletedata(String urls)async{
    dynamic jsnodata;
    try {

      final response = await http.delete(Uri.parse(urls));
      jsnodata = returenresponse(response);

    }catch(e){
      throw NoInternetExceptione("");
    }
    return jsnodata;
  }

  @override
  Future getapidata(String urls)async{
    dynamic jsondata;
    try {
      final response = await http.get(Uri.parse(urls));
      jsondata = returenresponse(response);

    }catch(e){
      throw NoInternetExceptione();
    }
    return jsondata;
  }

  @override
  Future postapidata(String urls, data, headers)async{
    dynamic jsondata;
    try {

      final response = await http.post(Uri.parse(urls),body: data,headers: headers);
      jsondata = returenresponse(response);

    }catch(e){
      throw NoInternetExceptione("");
    }

    return jsondata;
  }


  static returenresponse(http.Response response){
    switch(response.statusCode){
      case 201:
      case 200:
        final data = jsonDecode(response.body);
        return data;
      case 400:
        throw BadRequestEception("");
      case 401:
        throw UnAuthorizedExceptione("");
      case 404:
        throw ObjectNotFoundExceptione("");
      default:
        throw DefaultException("");
    }
  }

}