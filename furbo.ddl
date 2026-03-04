-- =========================
-- Tablas fuertes
-- =========================

CREATE TABLE CLUB (
  id_club INT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  ano_fundacion INT NOT NULL,
  direccion_calle VARCHAR(100),
  direccion_cp INT,
  ciudad VARCHAR(50),
  nivel INT NOT NULL,
  PRIMARY KEY (id_club),
  CONSTRAINT uq_club_nombre UNIQUE (nombre)
);

CREATE TABLE LIGA (
  id_liga INT NOT NULL AUTO_INCREMENT,
  total_equipos INT NOT NULL,
  partidos_por_jornada INT NOT NULL,
  total_jornada INT NOT NULL,
  num_resultados_ultima_jornada INT NOT NULL,
  num_ganadores_ultima_jornada INT NOT NULL,
  PRIMARY KEY (id_liga)
);

CREATE TABLE ARBITRO (
  id_arbitro INT NOT NULL AUTO_INCREMENT,
  dni VARCHAR(15) NOT NULL,
  numero INT NOT NULL,
  PRIMARY KEY (id_arbitro),
  CONSTRAINT uq_arbitro_dni UNIQUE (dni)
);

CREATE TABLE TORNEO (
  id_torneo INT NOT NULL AUTO_INCREMENT,
  ronda_actual VARCHAR(50) NOT NULL,
  ronda_final VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_torneo)
);

CREATE TABLE PREMIO (
  id_premio INT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  PRIMARY KEY (id_premio)
);

-- =========================
-- Tablas dependientes o relaciones
-- =========================

CREATE TABLE JUGADOR (
  id_jugador INT NOT NULL AUTO_INCREMENT,
  id_club INT NOT NULL,
  dorsal INT NOT NULL,
  nombre VARCHAR(50) NOT NULL,
  fecha_nacimiento DATE NOT NULL,
  valor_mercado DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  valoracion INT NOT NULL,
  PRIMARY KEY (id_jugador),
  CONSTRAINT fk_jugador_club
    FOREIGN KEY (id_club) REFERENCES CLUB(id_club)
    ON UPDATE CASCADE
);

CREATE TABLE CLUB_TELEFONO (
  id_club INT NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  PRIMARY KEY (id_club, telefono),
  CONSTRAINT fk_club_telefono_club
    FOREIGN KEY (id_club) REFERENCES CLUB(id_club)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE DIRECTIVA (
  id_club INT NOT NULL,
  presidente INT NOT NULL,
  vicepresidente INT NOT NULL,
  tesorero INT NOT NULL,
  PRIMARY KEY (id_club),
  CONSTRAINT fk_directiva_club
    FOREIGN KEY (id_club) REFERENCES CLUB(id_club)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE ENTRENADOR (
  id_club INT NOT NULL,
  nombre VARCHAR(50) NOT NULL,
  fecha_nacimiento DATE NOT NULL,
  valoracion INT NOT NULL,
  PRIMARY KEY (id_club),
  CONSTRAINT fk_entrenador_club
    FOREIGN KEY (id_club) REFERENCES CLUB(id_club)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE CLASIFICACION (
  id_liga INT NOT NULL,
  id_club INT NOT NULL,
  pj INT NOT NULL DEFAULT 0,
  pg INT NOT NULL DEFAULT 0,
  pe INT NOT NULL DEFAULT 0,
  pp INT NOT NULL DEFAULT 0,
  gf INT NOT NULL DEFAULT 0,
  gc INT NOT NULL DEFAULT 0,
  PRIMARY KEY (id_liga, id_club),
  CONSTRAINT fk_clasificacion_liga
    FOREIGN KEY (id_liga) REFERENCES LIGA(id_liga)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_clasificacion_club
    FOREIGN KEY (id_club) REFERENCES CLUB(id_club)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE JORNADA (
  id_jornada INT NOT NULL AUTO_INCREMENT,
  id_liga INT NOT NULL,
  numero INT NOT NULL,
  PRIMARY KEY (id_jornada),
  CONSTRAINT fk_jornada_liga
    FOREIGN KEY (id_liga) REFERENCES LIGA(id_liga)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT uq_jornada_liga_numero UNIQUE (id_liga, numero)
);

CREATE TABLE TORNEO_CLUB (
  id_torneo INT NOT NULL,
  id_club INT NOT NULL,
  PRIMARY KEY (id_torneo, id_club),
  CONSTRAINT fk_torneo_club_torneo
    FOREIGN KEY (id_torneo) REFERENCES TORNEO(id_torneo)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_torneo_club_club
    FOREIGN KEY (id_club) REFERENCES CLUB(id_club)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE JUGADOR_PREMIO (
  id_jugador INT NOT NULL,
  id_premio INT NOT NULL,
  PRIMARY KEY (id_jugador, id_premio),
  CONSTRAINT fk_jugador_premio_jugador
    FOREIGN KEY (id_jugador) REFERENCES JUGADOR(id_jugador)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_jugador_premio_premio
    FOREIGN KEY (id_premio) REFERENCES PREMIO(id_premio)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE PARTIDO (
  id_partido INT NOT NULL AUTO_INCREMENT,
  id_jornada INT NOT NULL,
  id_arbitro INT NOT NULL,
  id_club_local INT NOT NULL,
  id_club_visitante INT NOT NULL,
  goles_local INT NOT NULL DEFAULT 0,
  goles_visitante INT NOT NULL DEFAULT 0,
  jugado BOOLEAN NOT NULL DEFAULT 0,
  PRIMARY KEY (id_partido),
  CONSTRAINT fk_partido_jornada
    FOREIGN KEY (id_jornada) REFERENCES JORNADA(id_jornada)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_partido_arbitro
    FOREIGN KEY (id_arbitro) REFERENCES ARBITRO(id_arbitro)
    ON UPDATE CASCADE,
  CONSTRAINT fk_partido_club_local
    FOREIGN KEY (id_club_local) REFERENCES CLUB(id_club)
    ON UPDATE CASCADE,
  CONSTRAINT fk_partido_club_visitante
    FOREIGN KEY (id_club_visitante) REFERENCES CLUB(id_club)
    ON UPDATE CASCADE
);

