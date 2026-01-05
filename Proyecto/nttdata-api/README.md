# NttData API Tests

Proyecto de pruebas automatizadas para la API de DemoBlaze usando Karate Framework.

## Requisitos

- Java 11
- Maven 3.6+

## Estructura del Proyecto

```
src/test/java/examples/users/
├── users.feature          # Casos de prueba de usuarios
└── UsersRunner.java       # Runner de JUnit5
```

## Casos de Prueba

- **Crear mascota**: Registro de nueva mascota
- **Busqueda de mascota**: Busca la mascota por id ingresado
- **Actualizar mascota**: Actualiza el nombre y estado de mascota
- **Busqueda de mascota por estado**: Busca la mascota por el estado

## Ejecutar Pruebas

```bash
# Todas las pruebas
mvn test

# Prueba específica
mvn test -Dtest=UsersRunner
```

## API Base

- **URL**: https://petstore.swagger.io/v2

## Reportes

Los reportes se generan en `target/karate-reports/karate-summary.html`