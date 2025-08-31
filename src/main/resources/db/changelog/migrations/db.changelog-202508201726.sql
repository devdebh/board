--liquibase format sql
--changeset junior: 202508201726
--comments: boards create tables

CREATE TABLE BOARDS(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(255) NOT NULL
) ENGINE=InnoDB

--rollback DROP TABLE BOARDS