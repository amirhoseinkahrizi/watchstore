class HttpValidatorExeption {
  static bool isvalidateCode({required int statusCode, required String msg}) {
    if (statusCode <= 200 && statusCode < 300) {
      return true;
    } else {
      throw HttpExeption(statusCode, msg);
    }
  }
}

class HttpExeption implements Exception {
  HttpExeption(this.statuscode, this.msg);
  int statuscode;
  String msg;

  @override
  String toString() {
    return "status code id: $statuscode:$msg";
  }
}
