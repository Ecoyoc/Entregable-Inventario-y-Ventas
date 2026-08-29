-- vista 1: productos con su categoría correspondiente
create or replace view vw_productos_categoria as
select
    p.id_producto,
    p.nombre as producto,
    p.precio,
    p.stock,
    p.estatus,
    c.id_categoria,
    c.nombre as categoria,
    c.descripcion as descripcion_categoria
from producto p
inner join categoria c on p.id_categoria = c.id_categoria;

-- vista 2: ventas con detalle de cliente y producto
create or replace view vw_ventas_detalle as
select
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre || ' ' || c.apellidos as nombre_cliente,
    c.correo,
    p.id_producto,
    p.nombre as nombre_producto,
    p.precio as precio_unitario,
    v.cantidad,
    (v.cantidad * p.precio) as total_venta,
    ((v.cantidad * p.precio) * 0.16) as iva_venta,
    v.usuario_registro
from venta v
inner join cliente c on v.id_cliente = c.id_cliente
inner join producto p on v.id_producto = p.id_producto;


