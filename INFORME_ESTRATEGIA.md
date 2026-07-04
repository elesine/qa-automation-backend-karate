# Informe breve - Estrategia de Automatización

## Objetivo

La estrategia de automatización busca validar las operaciones CRUD de la API de Usuarios de ServeRest mediante pruebas automatizadas con Karate DSL.

La suite verifica que los endpoints permitan listar, registrar, consultar, actualizar y eliminar usuarios correctamente, además de validar escenarios negativos relevantes.

---

## Alcance de pruebas

Se automatizaron los siguientes endpoints:

- `GET /usuarios`
- `POST /usuarios`
- `GET /usuarios/{_id}`
- `PUT /usuarios/{_id}`
- `DELETE /usuarios/{_id}`

También se incluyeron escenarios negativos para validar:

- Registro de usuario con correo duplicado.
- Consulta de un usuario inexistente.

---

## Estrategia utilizada

La estrategia combina validaciones funcionales y validaciones de contrato de la API.

Cada escenario valida:

- Código de estado HTTP esperado.
- Mensajes de respuesta de la API.
- Datos devueltos por los endpoints.
- Estructura de respuestas mediante schemas JSON reutilizables.
- Persistencia de los cambios realizados durante el flujo CRUD.

En el escenario de eliminación se realiza una consulta posterior al `DELETE` para confirmar que el usuario ya no existe.

---

## Manejo de datos de prueba

Para evitar conflictos con registros existentes, los correos electrónicos se generan dinámicamente mediante:

```text
java.util.UUID.randomUUID()
```

Esto permite que cada ejecución cree datos únicos y reduce fallos por duplicidad de correo.

Ejemplo:

```text
gretel.qa.<uuid>@test.com
```

---

## Patrones y buenas prácticas aplicadas

### Feature files por endpoint

Los escenarios fueron separados en archivos `.feature` según el endpoint o funcionalidad evaluada:

- Listado de usuarios.
- Creación de usuarios.
- Consulta por ID.
- Actualización de usuarios.
- Eliminación de usuarios.
- Casos negativos.

Esto mejora la legibilidad, el mantenimiento y la escalabilidad de la suite.

### Reutilización de schemas JSON

Los schemas de respuesta fueron centralizados en:

```text
schemas/user-schema.js
```

Esto evita duplicar validaciones y facilita actualizar la estructura esperada si cambia el contrato de la API.

### Configuración centralizada por ambiente

La URL base se administra en:

```text
karate-config.js
```

Se utiliza `karate.env` para permitir ejecutar la misma suite contra distintos ambientes sin modificar los feature files.

### Uso de tags

Los escenarios incluyen tags para facilitar la ejecución selectiva, por ejemplo:

```text
@users
@createUser
@crud
@negative
```

Esto permite ejecutar grupos específicos de pruebas según la necesidad, como el flujo CRUD o las validaciones negativas.

---

## Organización del proyecto

La estructura se organizó separando configuración, schemas, features y runner:

```text
src/test/java/
├── karate-config.js
└── backend/
    └── users/
        ├── schemas/
        │   └── user-schema.js
        ├── get-users.feature
        ├── post-users.feature
        ├── get-user-by-id.feature
        ├── put-user.feature
        ├── delete-user.feature
        ├── negative-users.feature
        └── UsersTest.java
```

El archivo `UsersTest.java` funciona como runner central y ejecuta todos los feature files de usuarios.

---

## Mejoras futuras

Como mejoras futuras se podrían incluir:

- **Integración con CI/CD:** ejecutar la suite automáticamente en cada cambio de código mediante GitHub Actions o Jenkins, evitando depender de ejecuciones manuales.

- **Mayor cobertura de escenarios negativos:** incluir validaciones de campos obligatorios, formatos de correo inválidos, contraseñas vacías o valores incorrectos en `administrador`.

- **Evidencias automáticas ante fallos:** generar o adjuntar automáticamente el request, response y reporte detallado cuando un escenario falle, facilitando el análisis de incidencias.
---

## Conclusión

La solución implementada permite validar de forma automatizada los principales flujos de gestión de usuarios en ServeRest.

La separación de feature files, el uso de schemas reutilizables, datos dinámicos, configuración por ambientes y tags permite que la suite sea mantenible, escalable y fácil de ejecutar.
