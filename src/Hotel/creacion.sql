-- Hotel1 (Almería)
CREATE TABLE Hotel1 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel1_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel1_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel1_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel1_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel1_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel1 NOT NULL,
  CONSTRAINT pk_hotel1 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel1_provincia CHECK (provincia = 'Almería'),
  CONSTRAINT ck_hotel1_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel1_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel1_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director1 UNIQUE (id_director)
);

-- Hotel2 (Cádiz)
CREATE TABLE Hotel2 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel2_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel2_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel2_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel2_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel2_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel2 NOT NULL,
  CONSTRAINT pk_hotel2 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel2_provincia CHECK (provincia = 'Cádiz'),
  CONSTRAINT ck_hotel2_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel2_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel2_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director2 UNIQUE (id_director)
);

-- Hotel3 (Córdoba)
CREATE TABLE Hotel3 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel3_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel3_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel3_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel3_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel3_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel3 NOT NULL,
  CONSTRAINT pk_hotel3 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel3_provincia CHECK (provincia = 'Córdoba'),
  CONSTRAINT ck_hotel3_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel3_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel3_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director3 UNIQUE (id_director)
);

-- Hotel4 (Huelva)
CREATE TABLE Hotel4 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel4_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel4_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel4_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel4_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel4_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel4 NOT NULL,
  CONSTRAINT pk_hotel4 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel4_provincia CHECK (provincia = 'Huelva'),
  CONSTRAINT ck_hotel4_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel4_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel4_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director4 UNIQUE (id_director)
);

-- Hotel5 (Jaén)
CREATE TABLE Hotel5 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel5_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel5_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel5_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel5_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel5_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel5 NOT NULL,
  CONSTRAINT pk_hotel5 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel5_provincia CHECK (provincia = 'Jaén'),
  CONSTRAINT ck_hotel5_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel5_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel5_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director5 UNIQUE (id_director)
);

-- Hotel6 (Sevilla)
CREATE TABLE Hotel6 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel6_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel6_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel6_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel6_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel6_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel6 NOT NULL,
  CONSTRAINT pk_hotel6 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel6_provincia CHECK (provincia = 'Sevilla'),
  CONSTRAINT ck_hotel6_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel6_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel6_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director6 UNIQUE (id_director)
);

-- Hotel7 (Málaga)
CREATE TABLE Hotel7 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel7_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel7_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel7_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel7_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel7_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel7 NOT NULL,
  CONSTRAINT pk_hotel7 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel7_provincia CHECK (provincia = 'Málaga'),
  CONSTRAINT ck_hotel7_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel7_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel7_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director7 UNIQUE (id_director)
);

-- Hotel8 (Granada)
CREATE TABLE Hotel8 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel8_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel8_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel8_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel8_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel8_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel8 NOT NULL,
  CONSTRAINT pk_hotel8 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel8_provincia CHECK (provincia = 'Granada'),
  CONSTRAINT ck_hotel8_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel8_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel8_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director8 UNIQUE (id_director)
);