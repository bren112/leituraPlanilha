CREATE OR ALTER PROCEDURE LerGravarPlanilhaPessoas
    @CaminhoArquivo NVARCHAR(500)
AS
BEGIN
    DECLARE @SQL NVARCHAR(MAX);

    SET @SQL = '
    INSERT INTO Importacao_Pessoas (Nome, AnoNascimento)
    SELECT
        Nome,
        AnoNascimento
    FROM OPENROWSET(
        ''Microsoft.ACE.OLEDB.12.0'',
        ''Excel 12.0;HDR=YES;Database=' + @CaminhoArquivo + ''',
        ''SELECT Nome, AnoNascimento FROM [Planilha1$]''
    );';

    EXEC sp_executesql @SQL;

    -- Calcula a idade
    UPDATE Importacao_Pessoas
    SET Idade = YEAR(GETDATE()) - AnoNascimento;

    -- Retorna os dados
    SELECT *
    FROM Importacao_Pessoas;
END;
GO