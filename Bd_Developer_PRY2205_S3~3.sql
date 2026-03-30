SELECT
    p.id_tipo_propiedad AS "TIPO PROPIEDAD",

    CASE p.id_tipo_propiedad
        WHEN 'A' THEN 'Casa'
        WHEN 'B' THEN 'Departamento'
        WHEN 'C' THEN 'Local'
        WHEN 'D' THEN 'Parcela sin casa'
        WHEN 'E' THEN 'Parcela con casa'
    END AS "DESCRIPCION",

    TO_CHAR(ROUND(AVG(p.valor_gasto_comun)), '$999G999G999')
        AS "PROMEDIO GASTO COMUN",

    COUNT(*) AS "CANTIDAD PROPIEDADES",

    TO_CHAR(ROUND(AVG(p.valor_arriendo)), '$999G999G999')
        AS "PROMEDIO VALOR ARRIENDO"

FROM propiedad p

GROUP BY
    p.id_tipo_propiedad,
    CASE p.id_tipo_propiedad
        WHEN 'A' THEN 'Casa'
        WHEN 'B' THEN 'Departamento'
        WHEN 'C' THEN 'Local'
        WHEN 'D' THEN 'Parcela sin casa'
        WHEN 'E' THEN 'Parcela con casa'
    END

HAVING AVG(p.valor_arriendo) >= &ARRIENDO_MINIMO

ORDER BY
    p.id_tipo_propiedad ASC,
    AVG(p.valor_arriendo) DESC;