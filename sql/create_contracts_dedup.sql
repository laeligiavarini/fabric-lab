CREATE VIEW dbo.contracts_dedup AS
SELECT *
FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY COALESCE(NULLIF(procurement_id, 'NULL'), reference_number),
                         vendor_name, contract_date
            ORDER BY reference_number DESC
        ) AS posicao
    FROM dbo.contracts_clean
) AS t
WHERE posicao = 1;
