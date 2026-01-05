# Reto Karate - Pruebas de API

Proyecto de pruebas automatizadas de API implementado con Karate Framework para validar funcionalidades de Petstore API.

## 📌 Información General

- **Framework**: Karate Framework
- **Tipo de Prueba**: Pruebas de API REST
- **API Objetivo**: Petstore Swagger API
- **Autor QA**: Byron Idrovo

## 📁 Estructura del Proyecto

```
retoKarate-BID/
├── Archivos/           # Documentación y conclusiones
│   ├── conclusiones.txt
│   └── README.txt
├── Proyecto/           # Código fuente y tests
│   └── nttdata-api/
└── Reportes/           # Reportes generados
    └── karate-reports/
```

## 🎯 Casos de Prueba Implementados

- **Crear mascota**: Registro de nueva mascota en el sistema
- **Búsqueda de mascota**: Consulta por ID específico
- **Actualizar mascota**: Modificación de nombre y estado
- **Búsqueda por estado**: Filtrado de mascotas por estado

## ⚙️ Requisitos

- Java 11 o superior
- Maven 3.6+
- Conexión a internet para acceder a Petstore API

## 🚀 Ejecución

```bash
# Todas las pruebas
mvn test

# Prueba específica
mvn test -Dtest=UsersRunner
```

## 📊 API Base

- **URL**: https://petstore.swagger.io/v2
- **Documentación**: Swagger/OpenAPI

## 📈 Reportes

Los reportes se generan automáticamente en:
`target/karate-reports/karate-summary.html`