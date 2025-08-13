USE [NXPERT_ICONE_YOKOWO]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_GetNearIdenticalStockcodes2]
    @MaxDifference INT = 2,
    @StockCode NVARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        RTRIM(A.Rst_Stockcode) AS Code1, 
        RTRIM(B.Rst_Stockcode) AS Code2,
        DiffCalc.DifferenceCount
    FROM 
        T_RawMaterialsAndSupplies A
    JOIN 
        T_RawMaterialsAndSupplies B 
        ON RTRIM(A.Rst_Stockcode) < RTRIM(B.Rst_Stockcode)
       AND A.Rst_Status = 'A'
       AND B.Rst_Status = 'A'
       AND LEN(RTRIM(A.Rst_Stockcode)) = LEN(RTRIM(B.Rst_Stockcode))
    CROSS APPLY (
        SELECT 
            (
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 1, 1) = SUBSTRING(B.Rst_Stockcode, 1, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 2, 1) = SUBSTRING(B.Rst_Stockcode, 2, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 3, 1) = SUBSTRING(B.Rst_Stockcode, 3, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 4, 1) = SUBSTRING(B.Rst_Stockcode, 4, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 5, 1) = SUBSTRING(B.Rst_Stockcode, 5, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 6, 1) = SUBSTRING(B.Rst_Stockcode, 6, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 7, 1) = SUBSTRING(B.Rst_Stockcode, 7, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 8, 1) = SUBSTRING(B.Rst_Stockcode, 8, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 9, 1) = SUBSTRING(B.Rst_Stockcode, 9, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 10, 1) = SUBSTRING(B.Rst_Stockcode, 10, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 11, 1) = SUBSTRING(B.Rst_Stockcode, 11, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 12, 1) = SUBSTRING(B.Rst_Stockcode, 12, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 13, 1) = SUBSTRING(B.Rst_Stockcode, 13, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 14, 1) = SUBSTRING(B.Rst_Stockcode, 14, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 15, 1) = SUBSTRING(B.Rst_Stockcode, 15, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 16, 1) = SUBSTRING(B.Rst_Stockcode, 16, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 17, 1) = SUBSTRING(B.Rst_Stockcode, 17, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 18, 1) = SUBSTRING(B.Rst_Stockcode, 18, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 19, 1) = SUBSTRING(B.Rst_Stockcode, 19, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 20, 1) = SUBSTRING(B.Rst_Stockcode, 20, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 21, 1) = SUBSTRING(B.Rst_Stockcode, 21, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 22, 1) = SUBSTRING(B.Rst_Stockcode, 22, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 23, 1) = SUBSTRING(B.Rst_Stockcode, 23, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 24, 1) = SUBSTRING(B.Rst_Stockcode, 24, 1) THEN 0 ELSE 1 END +
                CASE WHEN SUBSTRING(A.Rst_Stockcode, 25, 1) = SUBSTRING(B.Rst_Stockcode, 25, 1) THEN 0 ELSE 1 END
            ) AS DifferenceCount
    ) AS DiffCalc
    WHERE DiffCalc.DifferenceCount <= @MaxDifference
      AND (
            @StockCode IS NULL
            OR RTRIM(A.Rst_Stockcode) = RTRIM(@StockCode)
            OR RTRIM(B.Rst_Stockcode) = RTRIM(@StockCode)
          )
    ORDER BY Code1, Code2;
END
GO
