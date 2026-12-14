CREATE TABLE task (
                      id          BIGSERIAL     PRIMARY KEY,
                      title       VARCHAR(100)  NOT NULL,
                      description VARCHAR(1000),
                      due_date    DATE,
                      priority    SMALLINT      NOT NULL DEFAULT 2 CHECK (priority BETWEEN 1 AND 3),
                      status      VARCHAR(10)   NOT NULL DEFAULT 'TODO' CHECK (status IN ('TODO', 'DONE')),
                      created_at  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
                      updated_at  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
                              id          BIGSERIAL     PRIMARY KEY,
                              task_id     BIGINT        NOT NULL,
                              action      VARCHAR(10)   NOT NULL CHECK (action IN ('CREATE', 'UPDATE', 'TOGGLE', 'DELETE')),
  occurred_at TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
);