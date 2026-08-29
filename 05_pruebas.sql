-- 1. Prueba unitaria de Funciones
SELECT
    FN_CALCULAR_TOTAL_VENTA(3, 1200.00) AS TOTAL_PRUEBA,
    FN_CALCULAR_IVA(3600.00) AS IVA_PRUEBA
FROM DUAL;

-- 2. Prueba unitaria del Stored Procedure (Registra 2 ventas)
DECLARE
    V_NUEVO_ID_VENTA NUMBER;
BEGIN
    -- Cliente 1 compra 2 Laptops
    SP_REGISTRAR_VENTA(P_ID_CLIENTE => 1, P_ID_PRODUCTO => 1, P_CANTIDAD => 2, P_ID_VENTA => V_NUEVO_ID_VENTA);
    DBMS_OUTPUT.PUT_LINE('Venta 1 registrada con ID: ' || V_NUEVO_ID_VENTA);

    -- Cliente 2 compra 1 Monitor
    SP_REGISTRAR_VENTA(P_ID_CLIENTE => 2, P_ID_PRODUCTO => 2, P_CANTIDAD => 1, P_ID_VENTA => V_NUEVO_ID_VENTA);
    DBMS_OUTPUT.PUT_LINE('Venta 2 registrada con ID: ' || V_NUEVO_ID_VENTA);
END;
/

-- 3. Consultas a Vistas (Para evidencia visual)
SELECT * FROM VW_PRODUCTOS_CATEGORIA;
SELECT * FROM VW_VENTAS_DETALLE;

-- 4. Verificación del Stock actualizado tras la venta
SELECT ID_PRODUCTO, NOMBRE, STOCK FROM PRODUCTO;




