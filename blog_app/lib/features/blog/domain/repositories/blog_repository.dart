import 'dart:io';
import 'dart:typed_data';

import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/features/blog/domain/entities/blog.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class BlogRepository {
  //Using this function we will call data sources two methods to upload the blog...we do individual methods for specific thing lthat is raw and return to repository to use ,,so that repository can bundle those methods in one function
  Future<Either<Failures, Blog>> uploadBlog({
    required Uint8List image,
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
  });

  Future<Either<Failures, List<Blog>>> getAllBlogs();
}
