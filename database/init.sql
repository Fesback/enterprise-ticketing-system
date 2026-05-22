create database SyntraDB;

-- tipos enums
create type user_role as enum ('ADMIN', 'SUPERVISOR', 'TECNICO', 'USUARIO');
create type user_status as enum ('ACTIVO', 'INACTIVO', 'SUSPENDIDO');
create type asset_status as enum ('OPERATIVO', 'EN_MANTENIMIENTO', 'DEBAJA', 'ALMACENADO');
create type ticket_priority as enum ('BAJA', 'MEDIA', 'ALTA', 'CRITICA');
create type ticket_status as enum ('ABIERTO', 'ASIGNADO', 'EN_PROCESO', 'ESPERANDO_REPUESTO', 'RESUELTO', 'CERRADO', 'SLA_INCUMPLIDO');
create type ticket_category as enum ('HARDWARE', 'SOFTWARE', 'RED', 'INFRAESTRUCTURA', 'CLIMATIZACION', 'OTROS');
create type maintenance_type as enum ('PREVENTIVO', 'CORRECTIVO', 'PREDICTIVO');
create type maintenance_status as enum ('PROGRAMADO', 'EN_EJECUCION', 'COMPLETADO', 'CANCELADO');

-- actualizarr automaticamente
create or replace function update_modified_column()
returns trigger as $$
begin 
	new.update_at = TIMEZONE('utc', NOW());
	return new;
end;
$$ language plpgsql;


-- modulo auth
create table usuarios (
	id UUID primary key default gen_random_uuid(),
	email VARCHAR(255) unique not null ,
	hashed_password VARCHAR(255) not null,
	nombre VARCHAR(100) not null,
	apellido VARCHAR(100) not null,
	rol user_role not null default 'USUARIO',
	estado user_status not null default 'ACTIVO',
	area VARCHAR(20),
	created_at TIMESTAMP with TIME zone default TIMEZONE('utc', now()),
	updated_at TIMESTAMP with TIME zone default TIMEZONE('utc', now())
);

create index idx_usuarios_email on usuarios(email);
create trigger update_usuarios_modtime before update on usuarios for each row execute function update_modified_column();


-- modulo dde gestion de activos
create table activos (
	id UUID primary key default gen_random_uuid(),
	codigo_interno VARCHAR(50) unique not null,
	nombre VARCHAR(150) not null,
	marca VARCHAR(150) not null,
	modelo VARCHAR(100) not null,
	numero_serie VARCHAR(100) unique,
	estado_operativo asset_status not null default 'ALMACENADO',
	ubicacion VARCHAR(150),
	fecha_compra DATE,
	fin_garantia DATE,
	responsable_id UUID references usuarios(id) on delete set null,
	created_at TIMESTAMP with TIME zone default TIMEZONE('utc', now()),
	updated_at TIMESTAMP with TIME zone default TIMEZONE('utc', now())
);

create index idx_activos_codigo on activos(codigo_interno);
create trigger update_activos_modtime before update on activos for each row execute function update_modified_column();



-- modulo tickets e incidentes
create table tickets(
	id UUID primary key default gen_random_uuid(),
	codigo_ticket serial,
	titulo VARCHAR(200) not null,
	descripcion TEXT not null,
	categoria ticket_category not null,
	prioridad ticket_priority not null default 'MEDIA',
	estado ticket_status not null default 'ABIERTO',
	usuario_reportante_id UUID not null references usuarios(id) on delete restrict,
	tecnico_asignado_id UUID references usuarios(id) on delete set null,
	activo_id UUID references activos(id) on delete set null,
	fecha_limite_sla TIMESTAMP with time zone not null,
	fecha_resolucion TIMESTAMP with time zone,
	created_at TIMESTAMP with TIME zone default TIMEZONE('utc', now()),
	updated_at TIMESTAMP with TIME zone default TIMEZONE('utc', now())
);

create index idx_tickets_estado on tickets(estado);
create index idx_tickets_texnico on tickets(tecnico_asignado_id);
create trigger update_tickets_modtime before update on tickets for each row execute function update_modified_column();


-- modulo 6 complementos de tickets
create table ticket_comentarios (
	id UUID primary key default gen_random_uuid(),
	ticket_id UUID not null references tickets(id) on delete cascade,
	usuario_id UUID not null references usuarios(id) on delete restrict,
	comentario TEXT not null,
	create_at TIMESTAMP with time zone default TIMEZONE('utc', NOW())
);

create table ticket_adjuntos (
	id UUID primary key default gen_random_uuid(),
	ticket_id UUID not null references tickets(id) on delete cascade,
	nombre_archivo VARCHAR(255) not null,
	url_archivo TEXT not null,
	tipo_contenido VARCHAR(100),
	created_at TIMESTAMP with time zone default TIMEZONE('utc', NOW())
);


-- modulo 7 mantenimiento preventivo 
create table mantenimientos (
	id UUID primary key default gen_random_uuid(),
	activo_id UUID not null references activos(id) on delete cascade,
	tipo maintenance_type not null default 'PREVENTIVO',
	estado maintenance_status not null default 'PROGRAMADO',
	descripcion TEXT not null,
	costo_estimado numeric(10, 2) default 0.00,
	costo_real numeric(10, 2) default 0.00,
	tecnico_id UUID references usuarios(id) on delete set null,
	ticket_origen_id UUID references tickets(id) on delete set null,
	fecha_programada TIMESTAMP with time zone not null,
	fecha_ejecucion TIMESTAMP with time zone,
	created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

create trigger update_mantenimientos_modtime before update on mantenimientos for each row execute function update_modified_column();


-- modulo 8 historial, trazabilidad y auditoria
create table ticket_historial_estados (
	id UUID primary key default gen_random_uuid(),
	ticket_id UUID not null references tickets(id) on delete cascade,
	usuario_id UUID not null references usuarios(id) on delete restrict,
	estado_anterior ticket_status,
	estado_nuevo ticket_status not null,
	justificacion TEXT,
	created_at TIMESTAMP with time zone default TIMEZONE('utc', NOW())
);

create index idx_audit_ticket_id on ticket_historial_estados(ticket_id);
