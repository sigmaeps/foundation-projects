CREATE TABLE subjects (
    id      INTEGER PRIMARY KEY,
    name    TEXT NOT NULL UNIQUE  -- 'statistics', 'machine_learning', 'OR', 'game_theory', 'RL'
);

CREATE TABLE datasets (
    id       INTEGER PRIMARY KEY,
    name     TEXT NOT NULL,
    source   TEXT,                -- 'kaggle', 'sklearn', 'synthetic', 'gym'
    url      TEXT
);

CREATE TABLE projects (
    id          INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    subject_id  INTEGER REFERENCES subjects(id),
    description TEXT,
    dataset_id  INTEGER REFERENCES datasets(id),
    est_min     INTEGER           -- estimated minutes
);
