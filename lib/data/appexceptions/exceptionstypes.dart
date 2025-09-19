


import 'package:allaboutfirebase/data/appexceptions/appeceptions.dart';

class RequestTimeOutExceptione extends AppExceptions{
  RequestTimeOutExceptione([String?message]):super(message,"Request timeout exceptions");
}


class NoInternetExceptione extends AppExceptions{
  NoInternetExceptione([String?message]):super(message,"No Internet error");
}

class BadRequestEception extends AppExceptions{
  BadRequestEception([String?message]):super(message,"Bad request exceptions occures");
}

class UnAuthorizedExceptione extends AppExceptions{
  UnAuthorizedExceptione([String?message]):super(message,"UnAuthorized Exceptions");
}
class ObjectNotFoundExceptione extends AppExceptions{
  ObjectNotFoundExceptione([String?message]):super(message,"User Not Found");
}

class DefaultException extends AppExceptions{
  DefaultException([String?message]):super(message,"Default exceptione occures");
}