# QA Automation Backend - ServeRest Users API

Suite de pruebas automatizadas para la API de Usuarios de [ServeRest](https://serverest.dev/), desarrollada con **Karate DSL**, **Java**, **JUnit 5** y **Maven**.

El proyecto cubre operaciones CRUD, validaciones positivas y negativas, esquemas JSON, datos dinámicos y ejecución por tags.

---

## Objetivo

Automatizar la validación de los endpoints de usuarios de ServeRest:

- `GET /usuarios`
- `POST /usuarios`
- `GET /usuarios/{_id}`
- `PUT /usuarios/{_id}`
- `DELETE /usuarios/{_id}`

---

## Tecnologías utilizadas

- Java 12
- Maven
- Karate DSL 1.4.1
- JUnit 5
- ServeRest API

---

## Estructura del proyecto

```text
src/test/java/
├── karate-config.js
└── backend/
    └── users/
        ├── schemas/
        │   └── user-schema.js
        ├── delete-user.feature
        ├── get-user-by-id.feature
        ├── get-users.feature
        ├── negative-users.feature
        ├── post-users.feature
        ├── put-user.feature
        └── UsersTest.java
```

---

## Cobertura de pruebas

La suite contiene los siguientes escenarios:

| Tipo | Escenario |
|---|---|
| Positivo | Listar usuarios registrados |
| Positivo | Crear un usuario con datos válidos |
| Positivo | Consultar un usuario existente por ID |
| Positivo | Actualizar un usuario existente |
| Positivo | Eliminar un usuario existente |
| Negativo | Intentar crear un usuario con correo duplicado |
| Negativo | Consultar un usuario inexistente |

Los datos de prueba utilizan `UUID` para generar correos únicos en cada ejecución y evitar conflictos con registros existentes.

---

## Requisitos previos

Antes de ejecutar el proyecto, asegúrate de tener instalado:

- Java 12 o una versión compatible configurada en el proyecto
- Maven
- Git

Verifica las instalaciones con:

```bash
java -version
mvn -version
git --version
```

---

## Configuración

### 1. Clonar el repositorio

```bash
git clone https://github.com/elesine/qa-automation-backend-karate.git
```

### 2. Ingresar al directorio del proyecto

```bash
cd qa-automation-backend-karate
```

### 3. Descargar dependencias y ejecutar la suite

```bash
mvn test
```

---

## Ejecución por ambiente

La URL base se centraliza en `karate-config.js`.

Por defecto, las pruebas se ejecutan contra el ambiente `qa`:

```bash
mvn test
```

También es posible indicar un ambiente mediante la propiedad `karate.env`:

```bash
mvn test -Dkarate.env=dev
mvn test -Dkarate.env=qa
mvn test -Dkarate.env=prod
```

> Actualmente, el ambiente `qa` apunta a `https://serverest.dev/`.  
> Las URLs de `dev` y `prod` deben configurarse con endpoints reales antes de usarlas.

---

## Ejecución por tags

Ejecutar solo escenarios negativos:

```bash
mvn test -Dkarate.options="--tags @negative"
```

Ejecutar únicamente el flujo CRUD:

```bash
mvn test -Dkarate.options="--tags @crud"
```

> Ajusta el nombre del tag si en tus archivos `.feature` utilizaste otra etiqueta, por ejemplo `@negativo`.

---

## Reportes

Al finalizar la ejecución, Karate genera un reporte HTML automático.

Ubicación del reporte:

```text
target/karate-reports/karate-summary.html
```

Puedes abrirlo en el navegador para revisar:

- Escenarios ejecutados
- Estado de las pruebas
- Request y response de cada servicio
- Duración de ejecución
- Detalle de fallos, en caso existan

---

## Estrategia de automatización

La automatización sigue estos criterios:

- Feature files separados por endpoint para facilitar mantenimiento.
- Schemas JSON reutilizables centralizados en `schemas/user-schema.js`.
- Datos dinámicos mediante UUID para evitar duplicidad de correos.
- Escenarios positivos y negativos.
- Validación de códigos de estado, mensajes, estructura y contenido de respuestas.
- Tags para seleccionar subconjuntos de pruebas.
- Validación posterior al `DELETE` para confirmar que el usuario fue eliminado.

---

## Resultado esperado

Al ejecutar:

```bash
mvn test
```

La consola debe mostrar un resultado similar a:

```text
Tests run: 7, Failures: 0, Errors: 0, Skipped: 0
BUILD SUCCESS
```
Para conocer la estrategia, patrones y mejoras futuras, revisa INFORME_ESTRATEGIA.md.