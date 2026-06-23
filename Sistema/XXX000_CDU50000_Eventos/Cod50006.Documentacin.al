codeunit 50006 "Documentación"
{
    //Codeunit documentación de cambios

    //INCIDENCIAS
    //INC0000016: Mostrar siempre dirección de envío en informe 50036 pedido venta.
    //INC0000095: Utilizar RFID para el registro de cualquier movimiento
    //INC0000095: RFID en unificar cubas
    //INC0000133: Pantalla cantidad pendiente en componentes
    //INC0000143: Añadir comprobación de stock en report de retest date caducada
    //INC0000148: 3 decimales para el campo cantidad del report de pedido de compra
    //INC0000153: Añadir campos visión general inventario
    //INC0000159: Módulo aprobación preparación de partidas
    //INC0000160: Reimpresión etiquetas registros pesadas
    //INC0000162: Campos etiquetas QR
    //INC0000167: Etiquetas por envase en módulo recepción
    //INC0000168: Etiquetas ADR_FRASES
    //INC0000121: modificar el fitxer per incloure un camp "concepte" on s'informi del número de factura proveïdor que paguem
    //IMPRESSIÓ REPORT BAN: report fast versión, poder aplicar filtro documento.
    //INC0000170: Report Producto/Fabricante
    //INC0000155: corrección calculo consumos con ubicación.
    //INC0000180: corrección en informe Rep50058. gestión de bolsas sin lote.
    //INC0000177:  ubicación en consumo de cubas.
    //INC0000181: Botón registro movimientos calidad desde visión general inventario.
    //INC0000182: Extension de tabla y page Accounting Period para añadir el campo % Incremento AF.
    //INC0000183: Botón completar línea en preparación partidas
    //INC0000190: Tipo producto en re-envasado
    //INC0000202: Actualizar campos en ofertas y pedidos de venta
    //INC0000212: Mensaje oartida preparada desde diario de consumos
    //INC0000217: Botón copiar periodos contables entre empresas
    //INC0000228: Botón copiar códigos arancelarios entre empresas


    //INTERNAS
    //INTERNA001: Añadir Factbox Document Capture en plan de cuentas. General Ledger Entries (20, List).
    //INTERNA002: Añadir control consumo estado disponible
    //INTERNA003: Añadir motivo cambio en "Registro Movimiento Calidad" cuando se cambia el estado mediante el report de proceso de "Cambio Interface LIMS"
    //INTERNA004: Control estado disponible de los lotes en preparación de partidas
    //INTERNA005: Estructura de producción "External Work" que permita variante
    //INTERNA006: Generación etiquetas ADR_FRASES
    //INTERNA007: Comprobación RFID en Estructuras de producción
    //INTERNA008: Campos "Manufacturer Code" y "Manufacturer Name" de la tabla línea compra archivada
    //INTERNA009: Generar etiquetas Rechaces cuando se libere lote padre
    //INTERNA010: Añadir a la página de ficha de cliente el campo LogMark
    //INTERNA011: Picking con componentes en el almacén WRT
    //INTERNA012: Condicionar pposibles errores de gets en info lote de productos que no tengan lote.
    //INTERNA013: No poder eliminar Orden Mantenimiento si tiene movimientos asociados
    //INTERNA014: Añadir dos aprobadores de reimpresión de etiquetas más por usuario
    //INTERNA015: Dejar consumir siguiente producto si se ha devuelto producto anterior y son diferentes lotes --> SOLUCIÓN: filtrar por posición únicamente.
}
