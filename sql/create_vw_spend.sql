CREATE VIEW dbo.vw_spend AS
SELECT
    LEFT(owner_org_title, CHARINDEX(' | ', owner_org_title + ' | ') - 1) AS ministry,
    vendor_name,
    TRY_CAST(contract_date AS DATE) AS contract_date,
    YEAR(TRY_CAST(contract_date AS DATE)) AS contract_year,
    TRY_CAST(contract_value AS DECIMAL(18,2)) AS contract_value,
    description_en
FROM dbo.contracts_dedup;
