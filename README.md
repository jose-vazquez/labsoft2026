# Gestor de Intervenciones OT Multi-ETAP

Proyecto desarrollado para la asignatura **Laboratorio de Ingeniería del Software (UPCT)** para la gestión del mantenimiento en redes OT de la Mancomunidad de Los Canales del Taibilla.

## Descripción

Gestor de Intervenciones OT Multi-ETAP es una aplicación web cliente-servidor orientada al control de actuaciones de empresas de mantenimiento sobre redes y sistemas OT en las distintas ETAP's de la MCT.

La aplicación permitirá registrar y consultar:

- empresa que realiza la actuación
- planta donde se interviene
- fecha y hora de la intervención
- descripción del trabajo a realizar
- persona que autoriza
- tipo de acceso
- estado de la intervención
- observaciones

## Tecnologías

Frontend
- AngularJS

Backend
- NodeJS
- Express

Base de datos
- SQLite (PostGreSQL)

Control de versiones
- Git + GitHub

Metodología
- Scrum

## Estructura del proyecto

frontend/ → cliente AngularJS  
backend/ → API REST NodeJS  
database/ → esquema de base de datos  
docs/ → backlog y planificación Scrum

## Modelo de datos

El sistema gestiona cuatro entidades principales:

Empresas  
Empresas de mantenimiento autorizadas para intervenir en las plantas.

Técnicos  
Personal técnico perteneciente a cada empresa mantenedora.

ETAP  
Plantas donde se realizan las intervenciones.

Intervenciones  
Actuaciones de mantenimiento registradas con técnico, planta, fecha, hora y autorización.