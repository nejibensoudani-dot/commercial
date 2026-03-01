USE commercial;

SELECT
    PRODUCT_REF as numero_de_produit,
    PRODUCT_NAME as nom_de_produit,
    SUPPLIER_NUMBER as numero_de_fournisseur,
    UNITS_ON_ORDER as unites_commandees,
    UNIT_PRICE as prix_unitaire
FROM PRODUCTS
WHERE
    QUANTITY LIKE '%bottle%'
    AND (SUBSTRING(PRODUCT_NAME, 3, 1) = 't' 
         OR SUBSTRING(PRODUCT_NAME, 3, 1) = 'T')
    AND SUPPLIER_NUMBER IN (1, 2, 3)
    AND UNIT_PRICE BETWEEN 70 AND 200
    AND UNITS_ON_ORDER IS NOT NULL
    AND UNITS_ON_ORDER > 0;