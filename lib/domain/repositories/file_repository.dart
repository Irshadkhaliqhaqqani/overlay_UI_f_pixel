import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/figma_image.dart';

abstract class FileRepository {
  Future<Either<Failure, FigmaImage>> pickImage();
  // Add this line:
  Future<Either<Failure, FigmaImage>> fetchImageFromFigma({
    required String fileUrl,
    required String apiToken,
  });
}
