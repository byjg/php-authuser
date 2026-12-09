-- byjg/authuser 7.0 - default schema for MySQL / MariaDB
--
-- Creates the tables used by the default UserModel (`users`) and UserPropertiesModel (`users_property`).
-- It is the same MySQL schema shown in docs/database-storage.md, which also has the
-- SQLite, PostgreSQL and SQL Server versions.
--
-- No user is created here. Add users with UsersService::addUser(), which hashes the password
-- with the mapper configured on the password field (bcrypt by default).

CREATE TABLE users
(
    userid INTEGER AUTO_INCREMENT NOT NULL,
    name VARCHAR(50),
    email VARCHAR(120),
    username VARCHAR(15) NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT (now()),
    updated_at DATETIME ON UPDATE CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    role VARCHAR(20),

    CONSTRAINT pk_users PRIMARY KEY (userid),
    CONSTRAINT ix_username UNIQUE (username),
    CONSTRAINT ix_users_2 UNIQUE (email),
    INDEX ix_users_email (email ASC, password ASC),
    INDEX ix_users_username (username ASC, password ASC)
) ENGINE=InnoDB;

CREATE TABLE users_property
(
    id INTEGER AUTO_INCREMENT NOT NULL,
    name VARCHAR(20),
    value VARCHAR(100),
    userid INTEGER NOT NULL,

    CONSTRAINT pk_custom PRIMARY KEY (id),
    CONSTRAINT fk_custom_user FOREIGN KEY (userid) REFERENCES users (userid)
) ENGINE=InnoDB;
