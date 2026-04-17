CREATE DATABASE talento;
CREATE DATABASE empleos;

USE talento;
CREATE TABLE candidate (
    idcandidate INT PRIMARY KEY,
    name VARCHAR(100),
    status VARCHAR(20)
);

CREATE TABLE skill (
    idskill INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE candidateskill (
    idcandidate INT,
    idskill INT,
    level INT,
    PRIMARY KEY (idcandidate, idskill),
    FOREIGN KEY (idcandidate) REFERENCES candidate(idcandidate),
    FOREIGN KEY (idskill) REFERENCES skill(idskill)
);
SHOW TABLES;

USE empleos;
CREATE TABLE job (
    idjob INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE jobskill (
    idjob INT,
    idskill INT,
    minlevel INT,
    PRIMARY KEY (idjob, idskill),
    FOREIGN KEY (idjob) REFERENCES job(idjob)
);

CREATE TABLE application (
    idapplication INT PRIMARY KEY,
    idcandidate INT,
    idjob INT,
    status VARCHAR(50),
    UNIQUE (idcandidate, idjob),
    FOREIGN KEY (idjob) REFERENCES job(idjob)
);
SHOW TABLES;

USE talento;

INSERT INTO candidate VALUES (1, 'daniela', 'activo');
INSERT INTO skill VALUES (1, 'java'), (2, 'sql');
INSERT INTO candidateskill VALUES (1, 1, 4), (1, 2, 5);

USE empleos;

INSERT INTO job VALUES (1, 'backend');
INSERT INTO jobskill VALUES (1, 2, 4);


SELECT * 
FROM talento.candidate
WHERE idcandidate = 1 AND status = 'activo';

SELECT *
FROM talento.candidateskill cs
JOIN empleos.jobskill js 
ON cs.idskill = js.idskill
WHERE cs.idcandidate = 1
AND js.idjob = 1
AND cs.level >= js.minlevel;


INSERT INTO empleos.application 
VALUES (1, 1, 1, 'en proceso');

SELECT status
FROM empleos.application
WHERE idcandidate = 1 AND idjob = 1;

