/// 단순 key-value 저장소 스텁
class StorageService {
  StorageService();

  final Map<String, Object?> _memory = <String, Object?>{};

  Future<void> write(String key, Object? value) async {
    _memory[key] = value;
  }

  Future<Object?> read(String key) async => _memory[key];
}
