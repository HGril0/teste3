-- Aluno: [Hugo Grilo]
-- Numero: [a22501165]
-- Turma: [noite]
-- Horário: [28/11 10:00]
-- Caso de estudo: [Alunos em Estágio]

-- aluno: nome, Numero, ID
--estagio: empresa, localização, ID

--1. cria o modelo com as Tabelas indicadas num novo schema com o teu numero de aluno

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'a22501165')
    EXEC sp_executesql N'CREATE SCHEMA a22501165';
GO

IF OBJECT_ID('a22501165.aluno', 'U')    IS NOT NULL DROP TABLE a22501165.aluno;
IF OBJECT_ID('a22501165.estagio', 'U') IS NOT NULL DROP TABLE a22501165.estagio;
IF OBJECT_ID('a22501165.participacoes', 'U')    IS NOT NULL DROP TABLE a22501165.Participacoes;
GO

CREATE TABLE a22501165.aluno (
    AlunoID INT IDENTITY(1,1) PRIMARY KEY,
    Nome         VARCHAR(100) NOT NULL,
    NumALuno         VARCHAR(30)  NOT NULL
);

CREATE TABLE a22501165.estagio (
    estagioID    INT IDENTITY(1,1) PRIMARY KEY,
    Nome         VARCHAR(100) NOT NULL,
    empresa      VARCHAR(100) NOT NULL
); 

CREATE TABLE a22501165.participacoes (
    inscricaoID    INT IDENTITY(1,1) PRIMARY KEY,
    AlunoID INT NOT NULL REFERENCES a22501165.aluno(AlunoID),
    estagioID    INT NOT NULL REFERENCES a22501165.estagio(estagioID),
    DataInicio   DATE NOT NULL,
    DataFim     DATE NOT NULL,
    CONSTRAINT UQ_Reserva UNIQUE (AlunoID, estagioID, DataInicio, DataFim)
);
GO

-- demonstra que as entidades foram criadas
SELECT * FROM sys.tables WHERE schema_id = SCHEMA_ID('a22501165');
GO

--2. insere pelo menos 2 registos em cada tabela, 
--mas garante que existe um aluno com apenas 1 estágio, 
--outro com 2 e 1 aluno que não realizou qualquer estágio

INSERT INTO a22501165.aluno (Nome, NumAluno) VALUES
 ('Luis', 001),
 ('Pedro', 002),
 ('Carla', 003); -- não vai realizar estagio

 INSERT INTO a22501165.estagio (Nome, empresa) VALUES
 ('Java dev', 'Bloq'),
 ('SQL', 'Ines'),
 ('Kotlin QA', 'AMD');

INSERT INTO a22501165.participacoes (estagioID, AlunoID, DataInicio, DataFim) VALUES
 (1, 1, '2026-06-10', '2026-07-11'),   
 (2, 2, '2026-07-01', '2026-08-12'),   
 (2, 2, '2026-08-15', '2026-10-18');  
GO

--2.  lista todos os dados inseridos

SELECT * FROM a22501165.aluno;
SELECT * FROM a22501165.estagio;
SELECT * FROM a22501165.participacoes;
GO


-- 5. Apaga um estágio realizado por um aluno

DECLARE @EstagioApagar INT = 2; 

BEGIN TRY
    IF NOT EXISTS (SELECT 1 FROM a22501165.participacoes WHERE AlunoID = @EstagioApagar)
    BEGIN
        PRINT 'Erro: esse aluno não existe.';
    END
    ELSE
    BEGIN
        DELETE FROM a22501165.aluno WHERE AlunoID = @EstagioApagar
        PRINT 'Hóspede removido com sucesso.';
    END
END TRY
BEGIN CATCH
    PRINT 'Erro: não foi possível remover o aluno (tem estagios associadas).';
END CATCH
GO

-- 6. Insere um novo estágio, com pelo menos 2 alunos, utilizando apenas uma instrução

BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO a22501165.estagio (Nome, empresa)
    VALUES ('V&V', 'NVIDIA');

    DECLARE @NovoEstagioID INT = SCOPE_IDENTITY();

    INSERT INTO a22501165.participacoes (estagioID, AlunoID, DataInicio, DataFim)
    VALUES
      (@NovoEstagioID, 1, '2026-09-01', '2026-11-20'),
      (@NovoEstagioID, 2, '2026-09-20', '2026-12-03');

    COMMIT TRANSACTION;
    PRINT 'Estagio e inscrições inseridos com sucesso.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT 'Erro: não foi possível inserir o estágio e as inscrições. ' + ERROR_MESSAGE();
END CATCH
GO



-- 7. apaga todos os dados

BEGIN TRY
    DELETE FROM a22501165.aluno;
    DELETE FROM a22501165.estagio;
    DELETE FROM a22501165.participacoes;
    PRINT 'Todos os dados apagados.';
END TRY
BEGIN CATCH
    PRINT 'Erro ao apagar dados: ' + ERROR_MESSAGE();
END CATCH
GO

--7. demonstra que as tabelas estão vazias
SELECT COUNT(*) AS Alunos    FROM a22501165.aluno;
SELECT COUNT(*) AS Estagios FROM a22501165.estagio;
SELECT COUNT(*) AS Participacoes    FROM a22501165.participacoes;
GO


-- 8. apaga as tabelas e o schema


BEGIN TRY
    DROP TABLE a22501165.aluno;
    DROP TABLE a22501165.estagio;
    DROP TABLE a22501165.participacoes;
    DROP SCHEMA a22501165;
    PRINT 'Schema e tabelas eliminados.';
END TRY
BEGIN CATCH
    PRINT 'Erro ao eliminar schema/tabelas: ' + ERROR_MESSAGE();
END CATCH
GO








Responde às seguintes questões
(2.0) cria o modelo com as Tabelas indicadas num novo schema com o teu numero de aluno

[ ] (1.0) demonstra que as entidades foram criadas
(2.0) insere pelo menos 2 registos em cada tabela, mas garante que existe um aluno com apenas 1 estágio, outro com 2 e 1 aluno que não realizou qualquer estágio

[ ] (0.5) lista todos os dados inseridos
[ ] (0.5) lista todos os estágios, indicando o seu nome da empresa, função e nomes dos alunos, mas sem mostrar identificadores
[ ] (1.0) inclui na lista anterior os alunos que não realizaram qualquer estágio
(2.0) Após as inserções, altera a tabela adequada para incluir a data de fim do estágio, garantindo que cada estágio tem a duração mínima de um mês. Altera pelo menos um estágio para para registar a sua conclusão

[ ] (0.5) lista todos os dados da(s) tabela(s) alterada(s)
[ ] (0.5) lista estágios terminados
(2.0) Aluno errado! muda o código de um aluno com estágios associados

[ ] (0.5) lista o conteúdo integral desse aluno após alteração do código
(1.0) Apaga um estágio realizado por um aluno
Utiliza controlo de erros para apresentar mensagens amigáveis caso o estágio não exista ou a remoção falhe (mensagem diferentes para cada situação)

[ ] (0.5) lista o registo integral desse aluno após remoção do estágio
(2.0) Insere um novo estágio, com pelo menos 2 alunos, utilizando apenas uma instrução
A inserções devem ocorrer de forma solidária, ou seja, todas são bem sucedidas ou nenhuma devem ser aplicadas.
Utiliza controlo de erros para apresentar mensagens amigáveis em caso de falhas

[ ] (1.0) lista o conteúdo integral do novo estágio após a sua inserção e respectivos alunos
(1.0) Apaga todos os dados
Bónus (1.0) para eliminação de todos os dados utilizando apenas uma instrução SQL com controlo de erros.

[ ] (1.0) lista todas as tabelas para demonstrar que estão vazias
(1.0) Apaga as tabelas e o schema
Bónus (1.0) para eliminação do schema utilizando apenas uma instrução SQL com controlo de erros.