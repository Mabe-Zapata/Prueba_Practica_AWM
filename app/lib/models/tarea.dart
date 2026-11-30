class Tarea {
  const Tarea({
    required this.id,
    required this.titulo,
    this.descripcion = '',
    this.fechaEntrega,
    this.completada = false,
  });

  final int id;
  final String titulo;
  final String descripcion;
  final DateTime? fechaEntrega;
  final bool completada;

  // TODO 1: construir una Tarea a partir del JSON de la API.
  factory Tarea.fromJson(Map<String, dynamic> json) {
    final fecha = json['fechaEntrega'] as String?;
    return Tarea(
      id: json['id'] as int,
      titulo: json['titulo'] as String,
      descripcion: json['descripcion'] as String? ?? '',
      fechaEntrega: fecha == null ? null : DateTime.parse(fecha),
      completada: json['completada'] as bool,
    );
  }
}

class NuevaTarea {
  const NuevaTarea({
    required this.titulo,
    this.descripcion = '',
    this.fechaEntrega,
  });

  final String titulo;
  final String descripcion;
  final DateTime? fechaEntrega;

  // TODO 2: convertir a JSON para enviarlo a la API.
  Map<String, dynamic> toJson() {
    final fecha = fechaEntrega;
    return {
      'titulo': titulo,
      'descripcion': descripcion,
      'fechaEntrega': fecha == null ? null : _fechaIso(fecha),
    };
  }
}

/// Formato AAAA-MM-DD, el que espera la API para la columna DATE.
String _fechaIso(DateTime fecha) {
  final anio = fecha.year.toString().padLeft(4, '0');
  final mes = fecha.month.toString().padLeft(2, '0');
  final dia = fecha.day.toString().padLeft(2, '0');
  return '$anio-$mes-$dia';
}

class InfoApi {
  const InfoApi({required this.version, required this.replica});

  final String version;
  final String replica;

  factory InfoApi.fromJson(Map<String, dynamic> json) => InfoApi(
        version: json['version'] as String,
        replica: json['replica'] as String,
      );
}
