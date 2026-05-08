CREATE DATABASE clinicaVeterinaria;
USE clinicaVeterinaria;
.ADD
CREATE TABLE utente (
    idUtente INT AUTO_INCREMENT,
    idAnimale INT,
    nome VARCHAR(40),
    cognome VARCHAR(40),
    email VARCHAR(40),
    passwordU VARCHAR(40),
    PRIMARY KEY(idUtente),
    FOREIGN KEY(idAnimale) REFERENCES animali(idAnimale)
)

CREATE TABLE animali (
    idAnimale INT AUTO_INCREMENT,
    idStoricoA INT,
    nomeAnimale VARCHAR(40),
    specie VARCHAR(40),
    PRIMARY KEY(idAnimale),
    FOREIGN KEY(idStoricoA) REFERENCES storiaAnimale(idStoricoA)
)

CREATE TABLE storiaAnimale (
    idStoricoA INT AUTO_INCREMENT,
    idFarmaco INT,
    vaccini VARCHAR(40),
    refertiMedici VARCHAR(40),
    PRIMARY KEY(idStoricoA),
    FOREIGN KEY(idFarmaco) REFERENCES farmaciSomministrati(idFarmaco)
)

CREATE TABLE farmaciSomministrati (
    idFarmaco INT AUTO_INCREMENT,
    nomeFarmaco VARCHAR(40),
    dosaggio VARCHAR(40),
    dataInizio VARCHAR(40),
    dataFine VARCHAR(40),
    PRIMARY KEY(idFarmaco),
)