SELECT
    a.nro_propiedad                          AS "Propiedad",
    a.numrut_cli                        AS "Código Arrendatario",

    TO_CHAR(a.fecini_arriendo, 'DD "de" MON YYYY')
                                             AS "Fecha Inicio Arriendo",

    NVL(
        TO_CHAR(a.fecter_arriendo, 'DD "de" MON YYYY'),
        'PROPIEDAD ACTUALMENTE ARRENDADA'
    )                                        AS "Fecha Término Arriendo",

    ROUND(
        NVL(a.fecter_arriendo, SYSDATE) - a.fecini_arriendo
    )                                        AS "Días Arriendo",

    FLOOR(
        (NVL(a.fecter_arriendo, SYSDATE) - a.fecini_arriendo) / 365
    )                                        AS "Años Arriendo",

    CASE
        WHEN FLOOR(
            (NVL(a.fecter_arriendo, SYSDATE) - a.fecini_arriendo) / 365
        ) >= 10 THEN 'COMPROMISO DE VENTA'

        WHEN FLOOR(
            (NVL(a.fecter_arriendo, SYSDATE) - a.fecini_arriendo) / 365
        ) BETWEEN 5 AND 9 THEN 'CLIENTE ANTIGUO'

        ELSE 'CLIENTE NUEVO'
    END                                      AS "Clasificación Estado"

FROM arriendo_propiedad a

WHERE
    (NVL(a.fecter_arriendo, SYSDATE) - a.fecini_arriendo)
        >= &DIAS_MINIMOS

ORDER BY
    "Días Arriendo" DESC;