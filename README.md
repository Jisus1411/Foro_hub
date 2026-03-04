# ForoHub API

Importante recuerda que para revizar en postman o insomnia debes tener en cuenta los datos requeridos en el codigo para los http request

API REST desarrollada con Spring Boot 3, JWT y MySQL.

## Tecnologías
- Java 17
- Spring Boot 3
- Spring Security
- JWT (Auth0)
- MySQL
- Flyway
- Maven

## Configuración

1. Crear base de datos:
```sql
CREATE DATABASE forohub;
```

2. Configurar usuario y contraseña en application.properties.

3. Ejecutar:
```bash
mvn clean install
mvn spring-boot:run
```

## Autenticación

Login:
POST /login

Enviar:
{
  "login": "correo",
  "clave": "password"
}

El token debe enviarse en:
Authorization: Bearer TOKEN

## Endpoints principales

- POST /usuarios
- POST /login
- CRUD /topicos
- CRUD /respuestas

---

Proyecto listo para subir a GitHub 🚀
