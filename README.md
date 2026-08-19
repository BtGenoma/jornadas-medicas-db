# Sistema de Gestión de Jornadas Médicas

Implementación de una base de datos relacional para un Sistema de Gestión de Jornadas Médicas. El proyecto parte del modelo relacional desarrollado previamente y lo implementa utilizando MariaDB dentro de un entorno Docker.

## Objetivo

Implementar y verificar una base de datos capaz de administrar información relacionada con jornadas médicas, pacientes, clínicas, personal de salud, campañas, citas e insumos, manteniendo la integridad y consistencia de las relaciones definidas en el modelo relacional.

## Tecnologías utilizadas

- MariaDB 11
- Docker
- Docker Compose
- phpMyAdmin
- SQL
- Git

## Arquitectura

La base de datos se ejecuta dentro de un contenedor Docker independiente.

```text
Server-Gen
└── Docker
    ├── jornadas-medicas-db
    │   └── MariaDB 11
    │       └── jornadas_medicas
    │
    └── phpMyAdmin
        └── Administración gráfica
