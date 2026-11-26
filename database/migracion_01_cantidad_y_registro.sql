
-- 1. Cantidad de unidades por compra (monto = precio de lista x cantidad)
ALTER TABLE compra ADD COLUMN cantidad INTEGER NOT NULL DEFAULT 1;
ALTER TABLE compra ADD CONSTRAINT ck_compra_cantidad CHECK (cantidad >= 1);

-- 2. Capitalización cuatrimestral
ALTER TABLE cliente DROP CONSTRAINT ck_cliente_capitalizacion;
ALTER TABLE cliente ADD CONSTRAINT ck_cliente_capitalizacion CHECK (capitalizacion IS NULL OR capitalizacion IN
    ('Diaria', 'Mensual', 'Bimestral', 'Trimestral', 'Cuatrimestral', 'Semestral', 'Anual'));

-- 3. Autorregistro de clientes pendiente de aprobación de la tienda
ALTER TABLE cliente ADD COLUMN pendiente_aprobacion BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE cliente ALTER COLUMN tipo_tasa DROP NOT NULL;
ALTER TABLE cliente ALTER COLUMN tasa_interes DROP NOT NULL;
ALTER TABLE cliente ALTER COLUMN limite_max_credito DROP NOT NULL;
ALTER TABLE cliente ALTER COLUMN max_meses_credito DROP NOT NULL;
ALTER TABLE cliente ALTER COLUMN fecha_corte DROP NOT NULL;
ALTER TABLE cliente ALTER COLUMN fecha_pago DROP NOT NULL;
ALTER TABLE cliente ADD CONSTRAINT ck_cliente_condiciones CHECK (pendiente_aprobacion OR (tipo_tasa IS NOT NULL
    AND tasa_interes IS NOT NULL AND limite_max_credito IS NOT NULL AND max_meses_credito IS NOT NULL
    AND fecha_corte IS NOT NULL AND fecha_pago IS NOT NULL));
