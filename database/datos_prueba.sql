BEGIN;
TRUNCATE operacion, cuota, compra, producto_servicio, cliente, tienda RESTART IDENTITY CASCADE;

INSERT INTO tienda (id_tienda, nombre_tienda, direccion, telefono, usuario_admin, password_admin, estado) OVERRIDING SYSTEM VALUE VALUES (1, 'Divinas Salón & Spa', 'Av. Surco 1167, Santiago de Surco', '912555666', 'divinas_admin', '$2a$10$/DN0EAe9cnlbyKCBf9Uv9eF94Z4p7Xi9si8pDFs8f7dUaRxzKDHFe', true);
INSERT INTO tienda (id_tienda, nombre_tienda, direccion, telefono, usuario_admin, password_admin, estado) OVERRIDING SYSTEM VALUE VALUES (2, 'Estética Bella Lima', 'Av. Arequipa 2450, Lince', '987123456', 'bella_admin', '$2a$10$P7ixA/5xE7LEDfWmPfjPRueJJqRqvt1CjktbJi6W.2jKFMx9t3EsK', true);

INSERT INTO cliente (id_cliente, id_tienda, nombre_cliente, tipo_tasa, tasa_interes, capitalizacion, moneda, limite_max_credito, max_meses_credito, fecha_corte, fecha_pago, usuario_cliente, password_cliente, estado, pendiente_aprobacion) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'Carla Sisoy Vargas', 'Efectiva', 30, NULL, 'Soles', 3000, 7, 20, 26, 'carla@mail.com', '$2a$10$owtfa6rz2rFD6wDyIMqLquGhjnBgx2d6KqOC6u0gbVq4Oj6tn512S', true, false);
INSERT INTO cliente (id_cliente, id_tienda, nombre_cliente, tipo_tasa, tasa_interes, capitalizacion, moneda, limite_max_credito, max_meses_credito, fecha_corte, fecha_pago, usuario_cliente, password_cliente, estado, pendiente_aprobacion) OVERRIDING SYSTEM VALUE VALUES (2, 1, 'Sofía Paredes León', 'Nominal', 24, 'Mensual', 'Soles', 2000, 6, 10, 15, 'sofia@mail.com', '$2a$10$kLmWuSMLMxLkaQ226/Er5OPEoy9qbywm/nkQici9R4q4zUtn8nSge', true, false);
INSERT INTO cliente (id_cliente, id_tienda, nombre_cliente, tipo_tasa, tasa_interes, capitalizacion, moneda, limite_max_credito, max_meses_credito, fecha_corte, fecha_pago, usuario_cliente, password_cliente, estado, pendiente_aprobacion) OVERRIDING SYSTEM VALUE VALUES (3, 1, 'Andrea Chávez Núñez', 'Efectiva', 32, NULL, 'Soles', 1500, 4, 25, 5, 'andrea@mail.com', '$2a$10$F2F5SOkjBE6.enGiVUqyV.ydtqhYBv/E/id/iL6bsq2w5aJXe5rGe', true, false);
INSERT INTO cliente (id_cliente, id_tienda, nombre_cliente, tipo_tasa, tasa_interes, capitalizacion, moneda, limite_max_credito, max_meses_credito, fecha_corte, fecha_pago, usuario_cliente, password_cliente, estado, pendiente_aprobacion) OVERRIDING SYSTEM VALUE VALUES (4, 1, 'Valeria Ortiz Campos', NULL, NULL, NULL, 'Soles', NULL, null, null, null, 'valeria@mail.com', '$2a$10$wuueHKI/dtMMc1ZUc9guHObHPrtqrl./9tOEusfQOMZAICX9O0GnC', false, true);
INSERT INTO cliente (id_cliente, id_tienda, nombre_cliente, tipo_tasa, tasa_interes, capitalizacion, moneda, limite_max_credito, max_meses_credito, fecha_corte, fecha_pago, usuario_cliente, password_cliente, estado, pendiente_aprobacion) OVERRIDING SYSTEM VALUE VALUES (5, 1, 'Lucía Ramos Díaz', 'Efectiva', 30, NULL, 'Soles', 800, 3, 20, 26, 'lucia@mail.com', '$2a$10$wSNTRPskE0vY4ugwB4eg4eyaqUKQ.h2l8OrHkrf.r0OF5aF0t3zo6', false, false);
INSERT INTO cliente (id_cliente, id_tienda, nombre_cliente, tipo_tasa, tasa_interes, capitalizacion, moneda, limite_max_credito, max_meses_credito, fecha_corte, fecha_pago, usuario_cliente, password_cliente, estado, pendiente_aprobacion) OVERRIDING SYSTEM VALUE VALUES (6, 2, 'Rosa Quispe Huamán', 'Efectiva', 25, NULL, 'Soles', 1000, 3, 15, 20, 'rosa@mail.com', '$2a$10$sCBsA6drg.etq8/1LI2HxuxB0qjx/iGDwdqrenc09jffUC2agVLhW', true, false);

INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (1, 1, NULL, NULL, 'Keratin Pro', 'Laceado orgánico', 'Servicio', 900.00, 1000.00, 'En meses', true);
INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (2, 1, NULL, 'Belleza Total SAC', 'L''Oréal', 'Tinte y matizado', 'Servicio', 450.00, 500.00, 'En meses', true);
INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (3, 1, NULL, NULL, NULL, 'Manicure y pedicure spa', 'Sesión', 80.00, 90.00, 'Al contado', true);
INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (4, 1, NULL, NULL, NULL, 'Paquete novia (peinado y maquillaje)', 'Servicio', 1300.00, 1450.00, 'En meses', true);
INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (5, 1, NULL, 'Belleza Total SAC', 'L''Oréal', 'Shampoo reparador 400 ml', 'Unidad', 45.00, 50.00, 'Al contado', true);
INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (6, 1, NULL, NULL, NULL, 'Botox capilar', 'Servicio', 250.00, 280.00, 'En meses', false);
INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (7, 2, NULL, NULL, NULL, 'Keratina express', 'Servicio', 300.00, 350.00, 'En meses', true);
INSERT INTO producto_servicio (id_producto_servicio, id_tienda, imagen, proveedor, marca, descripcion, unidad_medida, precio_contado, precio_credito, forma_venta, estado) OVERRIDING SYSTEM VALUE VALUES (8, 2, NULL, NULL, NULL, 'Corte y peinado', 'Servicio', 60.00, 70.00, 'Al contado', true);

INSERT INTO compra (id_compra, id_cliente, id_producto_servicio, fecha_compra, monto, forma_pago, num_meses, cantidad) OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, '2026-09-15', 1000.00, 'En meses', 3, 1);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (1, 1, '2026-10-26', 350.98, 'Pagado', '2026-10-26');
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (1, 2, '2026-11-26', 350.98, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (1, 3, '2026-12-26', 350.98, 'Pendiente', NULL);
INSERT INTO compra (id_compra, id_cliente, id_producto_servicio, fecha_compra, monto, forma_pago, num_meses, cantidad) OVERRIDING SYSTEM VALUE VALUES (2, 1, 2, '2026-10-05', 500.00, 'En meses', 2, 1);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (2, 1, '2026-11-26', 262.30, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (2, 2, '2026-12-26', 262.30, 'Pendiente', NULL);
INSERT INTO compra (id_compra, id_cliente, id_producto_servicio, fecha_compra, monto, forma_pago, num_meses, cantidad) OVERRIDING SYSTEM VALUE VALUES (3, 1, 3, '2026-11-10', 90.00, 'Unico pago', 1, 1);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (3, 1, '2026-11-26', 91.06, 'Pendiente', NULL);
INSERT INTO compra (id_compra, id_cliente, id_producto_servicio, fecha_compra, monto, forma_pago, num_meses, cantidad) OVERRIDING SYSTEM VALUE VALUES (4, 2, 4, '2026-10-02', 1450.00, 'En meses', 6, 1);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (4, 1, '2026-11-15', 261.09, 'Pagado', '2026-11-14');
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (4, 2, '2026-12-15', 261.09, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (4, 3, '2027-01-15', 261.09, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (4, 4, '2027-02-15', 261.09, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (4, 5, '2027-03-15', 261.09, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (4, 6, '2027-04-15', 261.11, 'Pendiente', NULL);
INSERT INTO compra (id_compra, id_cliente, id_producto_servicio, fecha_compra, monto, forma_pago, num_meses, cantidad) OVERRIDING SYSTEM VALUE VALUES (5, 3, 2, '2026-10-28', 500.00, 'En meses', 4, 1);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (5, 1, '2027-01-05', 136.34, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (5, 2, '2027-02-05', 136.34, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (5, 3, '2027-03-05', 136.34, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (5, 4, '2027-04-05', 136.32, 'Pendiente', NULL);
INSERT INTO compra (id_compra, id_cliente, id_producto_servicio, fecha_compra, monto, forma_pago, num_meses, cantidad) OVERRIDING SYSTEM VALUE VALUES (6, 3, 5, '2026-11-24', 100.00, 'Unico pago', 1, 2);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (6, 1, '2026-12-05', 100.85, 'Pendiente', NULL);
INSERT INTO compra (id_compra, id_cliente, id_producto_servicio, fecha_compra, monto, forma_pago, num_meses, cantidad) OVERRIDING SYSTEM VALUE VALUES (7, 6, 7, '2026-11-01', 350.00, 'En meses', 3, 1);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (7, 1, '2026-12-20', 122.51, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (7, 2, '2027-01-20', 122.51, 'Pendiente', NULL);
INSERT INTO cuota (id_compra, numero_cuota, fecha_vencimiento, monto_cuota, estado, fecha_pago_real) VALUES (7, 3, '2027-02-20', 122.51, 'Pendiente', NULL);


SELECT setval(pg_get_serial_sequence('tienda', 'id_tienda'), (SELECT MAX(id_tienda) FROM tienda));
SELECT setval(pg_get_serial_sequence('cliente', 'id_cliente'), (SELECT MAX(id_cliente) FROM cliente));
SELECT setval(pg_get_serial_sequence('producto_servicio', 'id_producto_servicio'), (SELECT MAX(id_producto_servicio) FROM producto_servicio));
SELECT setval(pg_get_serial_sequence('compra', 'id_compra'), (SELECT MAX(id_compra) FROM compra));
SELECT setval(pg_get_serial_sequence('cuota', 'id_cuota'), (SELECT MAX(id_cuota) FROM cuota));
COMMIT;
