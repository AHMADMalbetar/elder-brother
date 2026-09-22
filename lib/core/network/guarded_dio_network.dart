import 'package:common_package/common_package.dart';
import 'package:dio/dio.dart';

import '../security/duplicate_request_guard.dart';

/// The application's Dio facade with logical user-action deduplication.
///
/// GET traffic and infrastructure/streaming/transfer operations are left
/// untouched. Identical mutating calls share one Future, so the server sees a
/// single request without turning a rapid second tap into a visible error.
class GuardedDioNetwork extends DioNetwork {
  GuardedDioNetwork({
    required super.baseUrl,
    super.interceptors,
    super.onRequestFunction,
    super.fcm,
    super.token,
    super.lang,
    DuplicateRequestGuard? requestGuard,
  }) : _requestGuard = requestGuard ?? DuplicateRequestGuard();

  final DuplicateRequestGuard _requestGuard;

  @override
  Future<Response> postData({
    required String endPoint,
    required Map<String, dynamic> data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
  }) {
    return _guarded(
      method: 'POST',
      endPoint: endPoint,
      data: data,
      params: params,
      operation: () => super.postData(
        endPoint: endPoint,
        data: data,
        headers: headers,
        params: params,
      ),
    );
  }

  @override
  Future<Response> putData({
    required String endPoint,
    required Map<String, dynamic> data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
  }) {
    return _guarded(
      method: 'PUT',
      endPoint: endPoint,
      data: data,
      params: params,
      operation: () => super.putData(
        endPoint: endPoint,
        data: data,
        headers: headers,
        params: params,
      ),
    );
  }

  @override
  Future<Response> patchData({
    required String endPoint,
    required Map<String, dynamic> data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
  }) {
    return _guarded(
      method: 'PATCH',
      endPoint: endPoint,
      data: data,
      params: params,
      operation: () => super.patchData(
        endPoint: endPoint,
        data: data,
        headers: headers,
        params: params,
      ),
    );
  }

  @override
  Future<Response> deleteData({
    required String endPoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
  }) {
    return _guarded(
      method: 'DELETE',
      endPoint: endPoint,
      data: data,
      params: params,
      operation: () => super.deleteData(
        endPoint: endPoint,
        data: data,
        headers: headers,
        params: params,
      ),
    );
  }

  Future<Response> _guarded({
    required String method,
    required String endPoint,
    required Object? data,
    required Map<String, dynamic>? params,
    required Future<Response> Function() operation,
  }) {
    if (!DuplicateRequestPolicy.shouldGuard(
      method: method,
      path: endPoint,
      body: data,
    )) {
      return operation();
    }
    return _requestGuard.run(
      requestKey: DuplicateRequestIdentity.build(
        method: method,
        path: endPoint,
        parameters: params,
        body: data,
      ),
      operation: operation,
    );
  }
}
