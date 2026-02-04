# AG Software App - Sistema de Gestión de Planilla

Este proyecto es una aplicación móvil desarrollada con **Flutter** para la gestión de empleados y departamentos. Sigue los principios de **Clean Architecture** para garantizar un código mantenible, escalable y testeable.

## 🚀 Arquitectura del Proyecto

La aplicación está estructurada siguiendo el patrón de **Clean Architecture**, dividiendo la lógica en capas bien definidas:

### 1. Capa de Dominio (Domain)
Es el corazón de la aplicación y es totalmente independiente de cualquier framework externo.
- **Entities:** Objetos de negocio básicos (ej. `Employee`, `Department`).
- **Repositories (Abstracción):** Define los contratos de lo que los datos deben hacer, sin preocuparse de *cómo* se obtienen.
- **Use Cases:** Contiene la lógica de negocio específica de la aplicación (ej. `GetEmployeesUseCase`, `LoginUseCase`).

### 2. Capa de Datos (Data)
Se encarga de la implementación del acceso a los datos.
- **Models:** Extensiones de las entidades con métodos de serialización (JSON).
- **Repositories (Implementación):** Implementa los contratos definidos en el dominio.
- **Data Sources:** Realiza las llamadas directas a la API (Remote) o a la base de datos local.

### 3. Capa de Presentación (Presentation)
Es la interfaz de usuario y la lógica de estado.
- **Bloc:** Gestión de estado utilizando el patrón BLoC (Business Logic Component). Separa los eventos de la UI de la lógica de negocio.
- **Pages:** Pantallas completas de la aplicación.
- **Widgets:** Componentes visuales reutilizables.
- **Diseño Responsivo:** La aplicación detecta automáticamente el tamaño de la pantalla:
    - **Móvil:** Utiliza una vista de lista (`ListView`) optimizada para gestos táctiles.
    - **Web/Desktop:** Cambia a una vista de tabla (`DataTable`) para aprovechar el ancho de pantalla.

---

## 📂 Estructura de Carpetas

### `lib/core`
Contiene utilidades compartidas por toda la aplicación:
- **network:** Configuración de `DioClient` con interceptores para manejar tokens JWT.
- **utils:** Manejo de almacenamiento local (`TokenStorage`) y constantes.
- **errors:** Definición de fallas y excepciones.
- **theme:** Definición de estilos globales y colores.

### `lib/features`
Cada funcionalidad principal está encapsulada en su propia carpeta:
- **auth:** Manejo de registro, inicio de sesión y persistencia de sesión.
- **employees:** Gestión completa de empleados (Listado, Creación, Actualización, Eliminación).
- **departments:** Gestión de departamentos.
- **home:** Pantalla principal y navegación.

---

## 🛠️ Detalle de Archivos Clave

- **`main.dart`:** Punto de entrada. Inicializa la inyección de dependencias y configura el `MultiBlocProvider` global.
- **`injection_container.dart`:** Configuración de `GetIt` para la inyección de dependencias. Aquí se registran todos los Blocs, UseCases y Repositorios.
- **`dio_client.dart`:** Cliente HTTP que inyecta automáticamente el token de autorización en cada petición.

---

## 🧠 Lógica de Negocio y Flujo de Datos

### 1. Autenticación (`features/auth`)
**Archivos clave:**
- `auth_remote_data_source.dart`: Contiene métodos como `login()`, `register()` y `getCurrentUser()`. Realizan peticiones POST/GET al backend.
- `auth_repository_impl.dart`: Coordina la obtención del token y su guardado en el almacenamiento local.
- `auth_bloc.dart`: 
    - `AuthCheckStatus`: Verifica si hay un token guardado al abrir la app.
    - `AuthLoggedOut`: Limpia el token y redirige al login.

### 2. Empleados (`features/employees`)
**Archivos clave:**
- `employee_repository.dart`: Define la interfaz para el CRUD.
    - `getEmployees()`: Recupera la lista completa.
    - `createEmployee()`: Envía datos (nombre, correo, salario, departamento).
    - `updateEmployee()`: Actualiza datos existentes.
    - `deleteEmployee()`: Elimina por ID.
- `employee_bloc.dart`: Maneja los estados `EmployeeLoading`, `EmployeeLoaded` y `EmployeeError`. Cada vez que se crea o elimina un empleado, dispara un nuevo `GetEmployees` para mantener la UI sincronizada.

### 3. Departamentos (`features/departments`)
**Archivos clave:**
- `department_bloc.dart`: Carga la lista de departamentos disponibles. Esta información es vital para el formulario de creación de empleados, permitiendo seleccionar a qué área pertenecen.

---

## 🛠️ Detalle de Métodos en Core

### Network (`DioClient`)
- **Interceptor `onRequest`**: Lee el token de `TokenStorage`. Si existe, añade `headers['Authorization'] = 'Bearer $token'`.
- **Interceptor `onError`**: Captura errores de red y los formatea para ser mostrados en la UI como mensajes legibles.

### Storage (`TokenStorage`)
- `saveToken(String token)`: Persistencia segura del JWT.
- `getToken()`: Recuperación del token para peticiones.
- `clearToken()`: Borrado al cerrar sesión.

---

## 🛠️ Tecnologías Utilizadas

- **Flutter & Dart**
- **Bloc (flutter_bloc):** Gestión de estado.
- **Dio:** Cliente HTTP.
- **GetIt:** Localizador de servicios (DI).
- **Shared Preferences:** Almacenamiento local persistente.
- **Equatable:** Comparación de objetos eficiente.

---

## 📝 Instalación y Uso

1. Clonar el repositorio.
2. Ejecutar `flutter pub get`.
3. Configurar la URL base en `lib/core/network/api_constants.dart`.
4. Ejecutar con `flutter run`.
