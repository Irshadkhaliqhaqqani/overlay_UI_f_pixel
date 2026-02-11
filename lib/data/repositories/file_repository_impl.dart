import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart'; // Verified import
import '../../core/errors/failures.dart';
import '../../domain/entities/figma_image.dart';
import '../../domain/repositories/file_repository.dart';
import '../models/figma_image_model.dart';

class FileRepositoryImpl implements FileRepository {
  @override
  Future<Either<Failure, FigmaImage>> fetchImageFromFigma({
    required String fileUrl,
    required String apiToken,
  }) async {
    try {
      // 1. Extract File Key and Node ID from URL
      final fileKey =
          RegExp(r"file\/([a-zA-Z0-9]+)").firstMatch(fileUrl)?.group(1);
      final nodeId = RegExp(r"node-id=([a-zA-Z0-9\-]+)")
          .firstMatch(fileUrl)
          ?.group(1)
          ?.replaceAll('-', ':');

      if (fileKey == null || nodeId == null) {
        return const Left(
            FilePickerFailure('Invalid Figma URL or no Frame selected'));
      }

      // 2. Call Figma API
      final response = await http.get(
        Uri.parse(
            "https://api.figma.com/v1/images/$fileKey?ids=$nodeId&format=png"),
        headers: {'X-FIGMA-TOKEN': apiToken},
      );

      if (response.statusCode == 200) {
        final imageUrl = jsonDecode(response.body)['images'][nodeId];

        return Right(FigmaImage(
          path: imageUrl, // For network images, path stores the URL
          fileName: 'Figma Frame ($nodeId)',
          loadedAt: DateTime.now(),
        ));
      } else {
        return Left(
            FilePickerFailure('Figma API Error: ${response.statusCode}'));
      }
    } catch (e) {
      return Left(FilePickerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FigmaImage>> pickImage() async {
    try {
      // Cleaned up the gap here to prevent "Expected an identifier" errors
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );

      if (result == null || result.files.single.path == null) {
        return const Left(FilePickerFailure('No file selected'));
      }

      final filePath = result.files.single.path!;
      final imageModel = FigmaImageModel.fromFilePath(filePath);

      return Right(imageModel.toEntity());
    } catch (e) {
      return Left(FilePickerFailure('Failed to pick image: ${e.toString()}'));
    }
  }
}
