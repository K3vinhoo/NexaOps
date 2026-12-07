CREATE TABLE perfis (
    codigo VARCHAR(32) COLLATE utf8mb4_0900_bin NOT NULL,
    nome VARCHAR(80) NOT NULL,
    CONSTRAINT pk_perfis PRIMARY KEY (codigo)
) ENGINE = InnoDB DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

INSERT INTO perfis (codigo, nome) VALUES
    ('ADMINISTRADOR', 'Administrador'),
    ('TECNICO', 'Técnico'),
    ('SOLICITANTE', 'Solicitante');

CREATE TABLE usuarios (
    id BIGINT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(254) COLLATE utf8mb4_0900_as_ci NOT NULL,
    senha_hash VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    perfil_codigo VARCHAR(32) COLLATE utf8mb4_0900_bin NOT NULL DEFAULT 'SOLICITANTE',
    criado_em TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    atualizado_em TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT pk_usuarios PRIMARY KEY (id),
    CONSTRAINT uq_usuarios_email UNIQUE (email),
    INDEX ix_usuarios_perfil (perfil_codigo),
    CONSTRAINT fk_usuarios_perfil FOREIGN KEY (perfil_codigo)
        REFERENCES perfis (codigo)
        ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;
