SELECT 
    p.nro_propiedad                                   AS "PROPIEDAD",
    
    p.direccion_propiedad                             AS "DIRECCION",
    
    TO_CHAR(p.valor_arriendo, '$999G999G999')         AS "ARRIENDO",
    
    TO_CHAR(p.valor_gasto_comun, '$999G999G999')      AS "GGCC_ACTUAL",
    
    TO_CHAR(p.valor_gasto_comun * 1.10, '$999G999G999') 
                                                        AS "GGCC_AJUSTADO",
    
    'Propiedad ubicada en comuna ' || p.id_comuna     AS "UBICACION"

FROM propiedad p

WHERE p.valor_arriendo < &VALOR_MAXIMO
  AND p.nro_dormitorios IS NOT NULL
  AND p.id_comuna IN (82, 84, 87)

ORDER BY 
    p.valor_gasto_comun ASC NULLS LAST,
    p.valor_arriendo DESC;