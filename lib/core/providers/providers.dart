import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:social_network_app/core/constants/constants.dart';
import 'package:social_network_app/core/network/dio_logger_interceptor.dart';

final dioLoggerInterceptorProvider = Provider.autoDispose((ref) => DioLoggerInterceptor());

final dioProvider = Provider.autoDispose<Dio>((ref) {
  const timeOut = Duration(seconds: 90);
  return Dio(BaseOptions(connectTimeout: timeOut, receiveTimeout: timeOut, sendTimeout: timeOut, baseUrl: AppString.baseUrl))
    ..interceptors.add(ref.watch(dioLoggerInterceptorProvider));
});
