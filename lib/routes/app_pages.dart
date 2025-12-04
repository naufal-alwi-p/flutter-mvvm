import 'package:get/get.dart';
import 'package:flutter_mvvm/routes/app_routes.dart';
import 'package:flutter_mvvm/views/movie_view.dart';
import 'package:flutter_mvvm/views/movie_detail_view.dart';
import 'package:flutter_mvvm/movie_binding.dart';
import 'package:flutter_mvvm/data/repositories/movie_repository.dart';
import 'package:flutter_mvvm/view_models/movie_detail_controller.dart';

class AppPages {
  static final pages = [
    // Halaman Home
    GetPage(
      name: Routes.home,
      page: () => MovieView(),
      binding: MovieBinding(),
    ),
    // Halaman Detail
    GetPage(
      name: Routes.detail,
      page: () => MovieDetailView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MovieDetailController(repository: Get.find<MovieRepository>()));
      }),
    ),
  ];
}
