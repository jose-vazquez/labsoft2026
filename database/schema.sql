-- Esquema inicial de bbdd.

CREATE TABLE empresas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    cif TEXT,
    contacto TEXT,
    telefono TEXT,
    email TEXT
);

CREATE TABLE tecnicos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    empresa_id INTEGER NOT NULL,
    nombre TEXT NOT NULL,
    apellidos TEXT NOT NULL,
    telefono TEXT,
    email TEXT,
    FOREIGN KEY (empresa_id) REFERENCES empresas(id)
);

CREATE TABLE etapas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    ubicacion TEXT
);

CREATE TABLE intervenciones (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tecnico_id INTEGER NOT NULL,
    etapa_id INTEGER NOT NULL,
    fecha TEXT NOT NULL,
    hora_inicio TEXT NOT NULL,
    hora_fin TEXT,
    descripcion_trabajo TEXT NOT NULL,
    tipo_acceso TEXT,
    autorizado_por TEXT,
    estado TEXT NOT NULL DEFAULT 'pendiente',
    observaciones TEXT,
    FOREIGN KEY (tecnico_id) REFERENCES tecnicos(id),
    FOREIGN KEY (etapa_id) REFERENCES etapas(id)
);