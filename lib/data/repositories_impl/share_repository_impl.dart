import 'package:smart_counter/domain/repositories/share_repository.dart';
import 'package:share_plus/share_plus.dart';

class ShareRepositoryImpl implements ShareRepository {
  @override
  Future<void> shareFile(String filePath) async {
    final List<XFile> files = [XFile(filePath)];
    await SharePlus.instance.share(ShareParams(files: files));
  }
}
