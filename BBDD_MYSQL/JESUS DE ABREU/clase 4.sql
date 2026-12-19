USE `bd_sab_jesus_tienda`;

SET NAMES utf8mb4;
SET time_zone = '+00:00';

START TRANSACTION;

-- 1. Roles (tabla padre)
INSERT INTO `roles` (`id`, `nombre`) VALUES
(1, 'Administrador'),
(2, 'Vendedor'),
(3, 'Cliente');

-- 2. Escala / valores de calificación (tabla padre)
INSERT INTO `valor_calificaciones` (`id`, `descripcion`) VALUES
(1, '1 estrella - Muy malo'),
(2, '2 estrellas - Malo'),
(3, '3 estrellas - Regular'),
(4, '4 estrellas - Bueno'),
(5, '5 estrellas - Excelente');

-- 3. Categorías de productos (tabla padre)
INSERT INTO `categorias` (`id`, `nombre`) VALUES
(1, 'Electrónica y Accesorios'),
(2, 'Hogar y Cocina'),
(3, 'Oficina y Papelería'),
(4, 'Deportes y Aire Libre');

-- 4. Usuarios (depende de roles; respeta UNIQUE en cedula y email, max 10 chars en cedula)
-- Nota: en producción conviene generar hashes con PASSWORD_HASH(..., PASSWORD_DEFAULT) o SHA2 con salt.
INSERT INTO `usuarios` (`id`, `cedula`, `email`, `nombre`, `apellido`, `telefono`, `clave`, `rol_id`) VALUES
(1, 'V12345678', 'admin@tienda.local', 'Carlos', 'Mendoza', '+58-412-5550101', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1),
(2, 'V23456789', 'ventas1@tienda.local', 'Elena', 'Rojas', '+58-414-5550102', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 2),
(3, 'V34567890', 'cliente1@correo.local', 'Andrés', 'Silva', '+58-424-5550103', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 3),
(4, 'V45678901', 'cliente2@correo.local', 'Sofía', 'Herrera', '+58-416-5550104', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 3),
(5, 'V56789012', 'cliente3@correo.local', 'Miguel', 'Castillo', '+58-426-5550105', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 3);

-- 5. Productos (depende de categorias)
INSERT INTO `productos` (`id`, `categoria_id`, `nombre`, `descripcion`, `cantidad`, `precio`) VALUES
(1, 1, 'Audífonos Inalámbricos Over-Ear', 'Audífonos Bluetooth con cancelación pasiva de ruido, autonomía de 25 horas y carga USB-C.', 18, 45.00),
(2, 1, 'Mouse Ergonómico Inalámbrico', 'Mouse óptico de 1600 DPI con receptor USB y modo silencioso para oficina o estudio.', 35, 14.50),
(3, 2, 'Cafetera Eléctrica de Goteo 12 Tazas', 'Jarra de vidrio resistente al calor con placa calefactora antiadherente y filtro reutilizable.', 12, 38.90),
(4, 3, 'Agenda Ejecutiva Anual A5', 'Agenda de tapa dura con papel de 80 g/m², separadores mensuales y elástico de cierre.', 50, 9.75),
(5, 4, 'Botella Térmica Acero Inoxidable 750ml', 'Doble pared al vacío que mantiene bebidas frías hasta 24 horas o calientes hasta 12 horas.', 24, 19.25);

-- 6. Etiquetas (depende de productos)
INSERT INTO `etiquetas` (`id`, `producto_id`, `descripcion`) VALUES
(1, 1, 'bluetooth'),
(2, 1, 'audio'),
(3, 1, 'usb-c'),
(4, 2, 'ergonomico'),
(5, 2, 'inalambrico'),
(6, 3, 'cocina'),
(7, 3, 'cafe'),
(8, 4, 'oficina'),
(9, 4, 'papeleria'),
(10, 5, 'hidratacion'),
(11, 5, 'acero-inoxidable');

-- 7. Imágenes (depende de productos)
INSERT INTO `imagenes` (`id`, `producto_id`, `archivo`) VALUES
(1, 1, 'uploads/productos/audifonos_over_ear_01.jpg'),
(2, 1, 'uploads/productos/audifonos_over_ear_02.jpg'),
(3, 2, 'uploads/productos/mouse_ergonomico_01.jpg'),
(4, 3, 'uploads/productos/cafetera_12tazas_01.jpg'),
(5, 4, 'uploads/productos/agenda_a5_01.jpg'),
(6, 5, 'uploads/productos/botella_termica_750_01.jpg');

-- 8. Calificaciones (depende de productos, usuarios y valor_calificaciones)
INSERT INTO `calificaciones` (`id`, `producto_id`, `usuariio_id`, `calificacion_id`, `fecha_hora`) VALUES
(1, 1, 3, 5, '2026-12-10 14:20:00'),
(2, 1, 4, 4, '2026-12-12 09:15:00'),
(3, 2, 3, 4, '2026-12-14 18:45:00'),
(4, 3, 5, 5, '2026-12-15 11:05:00'),
(5, 4, 4, 3, '2026-12-16 16:30:00'),
(6, 5, 5, 5, '2026-12-18 10:00:00');

-- Sincronizar contadores AUTO_INCREMENT
ALTER TABLE `roles` AUTO_INCREMENT = 4;
ALTER TABLE `valor_calificaciones` AUTO_INCREMENT = 6;
ALTER TABLE `categorias` AUTO_INCREMENT = 5;
ALTER TABLE `usuarios` AUTO_INCREMENT = 6;
ALTER TABLE `productos` AUTO_INCREMENT = 6;
ALTER TABLE `etiquetas` AUTO_INCREMENT = 12;
ALTER TABLE `imagenes` AUTO_INCREMENT = 7;
ALTER TABLE `calificaciones` AUTO_INCREMENT = 7;

COMMIT;

```
