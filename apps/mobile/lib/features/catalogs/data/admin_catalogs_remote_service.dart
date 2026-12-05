import 'package:dio/dio.dart';

class RemoteRejectedException implements Exception {
  const RemoteRejectedException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AdminCatalogsRemoteService {
  AdminCatalogsRemoteService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 2),
                receiveTimeout: const Duration(seconds: 4),
              ),
            );

  final Dio _dio;

  Options _authOptions(String token) => Options(
        headers: {'Authorization': 'Bearer $token'},
      );

  Future<Map<String, dynamic>?> createUser({
    required String apiBaseUrl,
    required String token,
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String rol,
  }) async {
    return _post(
      url: '$apiBaseUrl/api/users',
      token: token,
      data: {
        'nombre': nombre,
        'apellido': apellido,
        'correo': correo,
        'password': password,
        'rol': rol,
        'requiereCambioPassword': false,
      },
    );
  }

  Future<Map<String, dynamic>?> updateUserStatus({
    required String apiBaseUrl,
    required String token,
    required String userId,
    required String estado,
  }) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '$apiBaseUrl/api/users/$userId/status',
        data: {'estado': estado},
        options: _authOptions(token),
      );
      return response.data;
    } on DioException catch (e) {
      _rethrowIfServerRejected(e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> createVessel({
    required String apiBaseUrl,
    required String token,
    required String codigoRecipiente,
    required String tipo,
    required String materialRoble,
    required int cantidadUnidades,
    required double capacidadLitros,
  }) async {
    return _post(
      url: '$apiBaseUrl/api/catalogs/vessels',
      token: token,
      data: {
        'codigoRecipiente': codigoRecipiente,
        'tipo': tipo,
        'materialRoble': materialRoble,
        'cantidadUnidades': cantidadUnidades,
        'capacidadLitros': capacidadLitros,
      },
    );
  }

  Future<Map<String, dynamic>?> createFermentationProfile({
    required String apiBaseUrl,
    required String token,
    required String nombrePerfil,
    required String estiloVino,
    required double tempMinC,
    required double tempMaxC,
    required double deltaDensidadMinDiaria,
    required int frecuenciaMedicionHoras,
  }) async {
    return _post(
      url: '$apiBaseUrl/api/catalogs/fermentation-profiles',
      token: token,
      data: {
        'nombrePerfil': nombrePerfil,
        'estiloVino': estiloVino,
        'tempMinC': tempMinC,
        'tempMaxC': tempMaxC,
        'deltaDensidadMinDiaria': deltaDensidadMinDiaria,
        'frecuenciaMedicionHoras': frecuenciaMedicionHoras,
      },
    );
  }

  Future<Map<String, dynamic>?> createParcela({
    required String apiBaseUrl,
    required String token,
    required String nombreProveedor,
    required String codigoParcela,
    required String ubicacionVinedo,
    required String variedadPrincipal,
  }) async {
    return _post(
      url: '$apiBaseUrl/api/harvest/parcelas',
      token: token,
      data: {
        'nombreProveedor': nombreProveedor,
        'codigoParcela': codigoParcela,
        'ubicacionVinedo': ubicacionVinedo,
        'variedadPrincipal': variedadPrincipal,
      },
    );
  }

  Future<Map<String, dynamic>?> _post({
    required String url,
    required String token,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        url,
        data: data,
        options: _authOptions(token),
      );
      return response.data;
    } on DioException catch (e) {
      _rethrowIfServerRejected(e);
      return null;
    }
  }

  void _rethrowIfServerRejected(DioException e) {
    final status = e.response?.statusCode;
    if (status != null && status >= 400 && status < 500) {
      final data = e.response?.data;
      String msg = 'Error HTTP $status al procesar la solicitud.';
      if (data is Map) {
        final detail = data['detail']?.toString();
        final title = data['title']?.toString();
        if (detail != null && detail.isNotEmpty) {
          msg = detail;
        } else if (title != null && title.isNotEmpty) {
          msg = title;
        }
      }
      throw RemoteRejectedException(msg);
    }
  }
}
