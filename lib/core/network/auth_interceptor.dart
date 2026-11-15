import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/repo/auth_repository.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required TokenStorage tokenStorage,
    required Dio apiDio,
    required AuthRepository authRepository,
  }) : _tokenStorage = tokenStorage,
       _apiDio = apiDio,
       _authRepository = authRepository;

  final TokenStorage _tokenStorage;
  final Dio _apiDio;
  final AuthRepository _authRepository;

  static const authorizationHeader = 'Authorization';

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final accessToken = await _tokenStorage.readAccessToken();// try to read access token
      if (accessToken != null && accessToken.isNotEmpty) {
        options.headers[authorizationHeader] = 'Bearer $accessToken';// add the token to each request


      }
      handler.next(options);// still let handler continue the request, if or if not have the token
    } catch (error) {
      handler.reject(DioException(requestOptions: options, error: error));
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if(err.response?.statusCode != 401){
      handler.next(err);// if the response status is not 401 unauthorize, let it error move to others
      return;
    }
    // Prevent refreshing the same request more than once.
    if (err.requestOptions.extra['retried'] == true) {
      handler.next(err);
      return;
    }


    try{
      final refreshToken = await _tokenStorage.readRefreshToken();

      if(refreshToken==null || refreshToken.isEmpty){
        handler.next(err);// if there no refresh token, let handler move on
        return;
      }
      final response = await _authRepository.refreshAndSaveToken();
      if(!response.success){
        await _tokenStorage.clearTokens();
        handler.next(err);
        return ;
      }

      // Mark the original request as already retried.
      final requestOptions = err.requestOptions;
      requestOptions.extra['retried'] = true;

      // Retry using the new access token.
      final retryResponse = await _apiDio.fetch(requestOptions);
      handler.resolve(retryResponse);
      return;

    }
    catch(error){
      handler.next(err);//just move on if thing break
    }
  }
}
