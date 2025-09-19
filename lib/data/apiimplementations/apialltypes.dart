


abstract class ApiAllType{
  Future<dynamic>getapidata(String urls);
  Future<dynamic>postapidata(String urls,var data,var headers);
  Future<dynamic>deletedata(String urls);
}