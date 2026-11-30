// URL base de la API, sin "/v1" al final.
//
// TODO 5 (Integración): la URL no debe quedar escrita en el código.
const String apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://10.0.2.2:8081',
);
