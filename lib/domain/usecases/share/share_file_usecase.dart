import 'package:smart_counter/domain/repositories/share_repository.dart';

class ShareFileUsecase {
  final ShareRepository _repository;

  ShareFileUsecase({required ShareRepository repository})
    : _repository = repository;

  Future<void> call(String filePath) async {
    await _repository.shareFile(filePath);
  }
}
