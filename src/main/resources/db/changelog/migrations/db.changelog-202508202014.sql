--liquibase format sql
--changeset junior: 202508202014
--comments: boards create tables

CREATE TABLE BLOCKS(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
block_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
block_reason VARCHAR(255) NOT NULL,
unblock_at TIMESTAMP NOT NULL,
unblock_reason VARCHAR(255) NOT NULL,
card_id BIGINT NOT NULL,
CONSTRAINT cards__block_fk FOREIGN KEY (cards_id) REFERENCES CARDS(id) ON DELETE CASCADE,
) ENGINE = InnoDB;

--rollback DROP TABLE BLOCKS