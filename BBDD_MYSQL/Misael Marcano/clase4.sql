USE `bd_sab_misael_tienda`;

SET NAMES utf8mb4;
SET time_zone = '+00:00';

START TRANSACTION;

-- 1. Roles
INSERT INTO `roles` (`id`, `nombre`) VALUES
  (1, 'Administrador'),
  (2, 'Vendedor'),
  (3, 'Cliente'),
  (4, 'Soporte');

-- 2. Catálogo de valores de calificación
INSERT INTO `valor_calificaciones` (`id`, `descripcion`) VALUES
  (1, '1 - Muy malo'),
  (2, '2 - Malo'),
  (3, '3 - Regular'),
  (4, '4 - Bueno'),
  (5, '5 - Excelente');

-- 3. Categorías de productos
INSERT INTO `categoria` (`id`, `nombre`) VALUES
  (1, 'Electrónica y Gadgets'),
  (2, 'Hogar y Cocina'),
  (3, 'Ropa y Calzado'),
  (4, 'Deportes y Aire Libre'),
  (5, 'Librería y Oficina');

-- 4. Usuarios (cédulas y correos únicos; claves con hash SHA-256 de ejemplo)
INSERT INTO `usuario` (`id`, `cedula`, `email`, `nombre`, `apellido`, `telefono`, `clave`, `rol_id`) VALUES
  (1, 'V12345678', 'admin@tienda.local', 'Carlos', 'Mendoza', '+58-412-5550101', SHA2('Admin#2026!', 256), 1),
  (2, 'V18452910', 'ventas1@tienda.local', 'Andrea', 'Rojas', '+58-414-5550102', SHA2('Ventas#2026!', 256), 2),
  (3, 'V20981234', 'maria.perez@correo.com', 'María', 'Pérez', '+58-424-5550103', SHA2('Cliente#01', 256), 3),
  (4, 'V24112233', 'luis.gomez@correo.com', 'Luis', 'Gómez', '+58-416-5550104', SHA2('Cliente#02', 256), 3),
  (5, 'V26778899', 'sofia.castro@correo.com', 'Sofía', 'Castro', '+58-412-5550105', SHA2('Cliente#03', 256), 3),
  (6, 'V15667788', 'soporte@tienda.local', 'Daniel', 'Herrera', '+58-426-5550106', SHA2('Soporte#26', 256), 4);

-- 5. Productos
INSERT INTO `productos` (`id`, `categoria_id`, `nombre`, `descripcion`, `cantidad`, `precio`) VALUES
  (1, 1, 'Audífonos Inalámbricos ANC', 'Audífonos over-ear con cancelación activa de ruido y 30h de batería.', 25, 89.99),
  (2, 1, 'Teclado Mecánico 75%', 'Switches táctiles hot-swap, retroiluminación RGB y conexión USB-C.', 18, 64.50),
  (3, 2, 'Freidora de Aire 5.5L', 'Canasta antiadherente, panel digital y 8 programas automáticos.', 12, 115.00),
  (4, 2, 'Cafetera de Goteo Programable', 'Jarra de vidrio de 1.5L con filtro permanente y apagado automático.', 30, 42.75),
  (5, 3, 'Franela Algodón Orgánico', 'Corte unisex, gramaje 220gsm, disponible en tonos neutros.', 60, 18.00),
  (6, 4, 'Termo Acero Inoxidable 1L', 'Doble pared al vacío, mantiene frío 24h y calor 12h.', 40, 24.90),
  (7, 5, 'Agenda Ejecutiva 2027', 'Tapa dura, papel 90gsm, vista semanal y marcador de cinta.', 50, 15.50);

-- 6. Etiquetas por producto
INSERT INTO `etiquetas` (`id`, `producto_id`, `descripcion`) VALUES
  (1, 1, 'bluetooth,anc,audio,inalambrico'),
  (2, 2, 'teclado,mecanico,gaming,oficina'),
  (3, 3, 'cocina,saludable,freidora,hogar'),
  (4, 4, 'cafe,hogar,desayuno'),
  (5, 5, 'ropa,algodon,basicos'),
  (6, 6, 'deporte,hidratacion,termos'),
  (7, 7, 'papeleria,oficina,planificacion');

-- 7. Imágenes por producto
INSERT INTO `imagenes` (`id`, `producto_id`, `archivo`) VALUES
  (1, 1, '/uploads/productos/audifonos-anc-principal.webp'),
  (2, 1, '/uploads/productos/audifonos-anc-estuche.webp'),
  (3, 2, '/uploads/productos/teclado-75-rgb.webp'),
  (4, 3, '/uploads/productos/freidora-55l.webp'),
  (5, 4, '/uploads/productos/cafetera-15l.webp'),
  (6, 5, '/uploads/productos/franela-organica.webp'),
  (7, 6, '/uploads/productos/termo-1l.webp'),
  (8, 7, '/uploads/productos/agenda-2027.webp');

-- 8. Calificaciones
INSERT INTO `calificaciones` (`id`, `producto_id`, `usuario_id`, `calificacion_id`, `fecha_hora`) VALUES
  (1, 1, 3, 5, '2026-11-10 14:20:00'),
  (2, 1, 4, 4, '2026-11-15 18:05:00'),
  (3, 2, 5, 5, '2026-11-20 09:45:00'),
  (4, 3, 3, 4, '2026-12-01 12:30:00'),
  (5, 4, 4, 3, '2026-12-05 16:10:00'),
  (6, 5, 5, 5, '2026-12-10 11:00:00'),
  (7, 6, 3, 5, '2026-12-14 19:25:00');

-- Sincronizar contadores AUTO_INCREMENT
ALTER TABLE `roles` AUTO_INCREMENT = 5;
ALTER TABLE `valor_calificaciones` AUTO_INCREMENT = 6;
ALTER TABLE `categoria` AUTO_INCREMENT = 6;
ALTER TABLE `usuario` AUTO_INCREMENT = 7;
ALTER TABLE `productos` AUTO_INCREMENT = 8;
ALTER TABLE `etiquetas` AUTO_INCREMENT = 8;
ALTER TABLE `imagenes` AUTO_INCREMENT = 9;
ALTER TABLE `calificaciones` AUTO_INCREMENT = 8;

COMMIT;