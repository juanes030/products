# 📱 products_app

Aplicación móvil desarrollada en **Flutter** que permite gestionar un listado de productos (cafés), consultados desde un **API REST en Java**, con funcionalidades de favoritos, ofertas mediante feature flags, persistencia local y un módulo nativo para obtener el nivel de batería en Android e iOS.

---

## 🚀 Características principales

- **API REST en Java (Spring Boot)** con CRUD de productos y persistencia en base de datos MySQL.
- **Listado de productos** con información de nombre, descripción, precio, stock y estado de oferta.
- **Marcar productos como favoritos** con persistencia local usando `SharedPreferences`.
- **Feature Flags** para habilitar o deshabilitar la sección de *Ofertas*.
- **Manejo de estado** con `Bloc` + `flutter_bloc`.
- **Módulo nativo en Swift y Java** para consultar el nivel de batería del dispositivo.
- **Pruebas unitarias y de widget** con cobertura >70%.
- **Formato de moneda local (es_CO)** para los precios.
- Navegación con `go_router`.

---

## 🛠️ Tecnologías utilizadas

### Frontend (Flutter)
- Flutter 3.x
- Dart
- flutter_bloc
- go_router
- shared_preferences
- intl (para formato de moneda)

### Backend (Java)
- Spring Boot
- MySQL
- JPA/Hibernate
- Maven

---

## 📂 Estructura del proyecto

## 🎯 Manejador de estado

Para este proyecto se eligió **Bloc** (`flutter_bloc`) como manejador de estado.  
La elección se justifica por las siguientes razones:

1. **Escalabilidad:** Bloc permite estructurar la lógica de negocio separada de la interfaz de usuario, lo cual facilita el crecimiento del proyecto sin perder mantenibilidad.
2. **Patrón claro de eventos y estados:** La interacción entre la UI y la lógica se maneja de manera declarativa mediante *eventos* que producen *estados*.
3. **Pruebas unitarias más sencillas:** Al centralizar la lógica de negocio en los blocs, es más fácil crear pruebas unitarias y de integración, requisito clave de este proyecto (cobertura >70%).
4. **Compatibilidad con `go_router` y `shared_preferences`:** Bloc se integra de forma fluida con otras librerías usadas en este proyecto.

En conclusión, Bloc fue la mejor elección ya que el proyecto requiere:
- Claridad en el manejo de estados (carga de productos, favoritos, ofertas, error, etc.).
- Facilidad para escribir pruebas unitarias y de widgets.
- Separación de responsabilidades entre la UI y la lógica.


## 🗄️ Base de Datos

En este proyecto se utilizó **MySQL** como base de datos remota para gestionar la información de los productos.

### Justificación
1. **Robustez y madurez:** MySQL es una de las bases de datos relacionales más utilizadas en el mundo, con un amplio soporte de la comunidad y gran estabilidad.
2. **Estructura relacional:** La información de los productos (nombre, descripción, precio, stock, etc.) encaja perfectamente en un modelo tabular relacional. Esto permite manejar datos consistentes y relaciones en caso de ampliaciones (ejemplo: categorías, usuarios, pedidos).
3. **Escalabilidad:** Al ser un motor SQL, MySQL permite escalar a medida que la aplicación crece, garantizando integridad en las transacciones.
4. **Flexibilidad:** Permite consultar, filtrar y ordenar productos fácilmente desde la API sin sobrecargar al cliente.

En conclusión, MySQL fue elegido por su solidez, facilidad de integración y porque se ajusta a la necesidad de manejar datos estructurados de manera eficiente y escalable.

