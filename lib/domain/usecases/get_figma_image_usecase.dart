import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/figma_image.dart';
import '../repositories/file_repository.dart';

class GetFigmaImageParams {
  final String fileUrl;
  final String apiToken;

  GetFigmaImageParams({required this.fileUrl, required this.apiToken});
}

class GetFigmaImageUseCase {
  final FileRepository repository;

  GetFigmaImageUseCase(this.repository);

  Future<Either<Failure, FigmaImage>> call(GetFigmaImageParams params) async {
    return await repository.fetchImageFromFigma(
      fileUrl: params.fileUrl,
      apiToken: params.apiToken,
    );
  }
}
