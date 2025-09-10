class ExceptionControlled implements Exception {
  final String message;
  final String code;

  ExceptionControlled({required this.message , this.code = '500'});
}
