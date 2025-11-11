/// API 호출을 담당하는 최소 클라이언트 스텁
class ApiClient {
  const ApiClient({required this.baseUrl});

  final String baseUrl;

  Future<Map<String, dynamic>> get(String path) async {
    // TODO: 실제 HTTP 클라이언트 연동
    return <String, dynamic>{'endpoint': '$baseUrl$path'};
  }
}
