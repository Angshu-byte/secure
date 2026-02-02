import 'package:blog_app/features/blog/data/models/blog_model.dart';
import 'package:hive/hive.dart';

abstract interface class BlogLocalDataSource {
  void uploadLocalBlogs({required List<BlogModel> blogs});
  List<BlogModel> loadBlogs();
}

class BlogLocalDataSourceImpl
    implements BlogLocalDataSource {
  final Box box;
  BlogLocalDataSourceImpl(this.box);

  @override
  List<BlogModel> loadBlogs() {
    List<BlogModel> blogs = [];
    blogs = box.values
        .map(
          (json) => BlogModel.fromJson(
            Map<String, dynamic>.from(json),
          ),
        )
        .toList();

    return blogs;
  }

  @override
  void uploadLocalBlogs({
    required List<BlogModel> blogs,
  }) async {
    await box.clear();

    // Store blogs using blog.id as key
    for (final blog in blogs) {
      await box.put(blog.id, blog.toJson());
    }
  }
}
