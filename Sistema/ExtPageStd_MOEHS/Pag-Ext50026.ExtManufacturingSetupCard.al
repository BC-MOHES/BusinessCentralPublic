/// <summary>
/// PageExtension ExtManufacturingSetupCard (ID 50026) extends Record Manufacturing Setup.
/// DTM - 20220601 - PROD016 - Se añade el grupo de campos para los numeros de serie de los diferentes tipos de ordenes de trabajo o de mantenimiento
/// </summary>
pageextension 50026 "ExtManufacturingSetupCard" extends "Manufacturing Setup"
{
    layout
    {
        addlast(General)
        {
            field("Approving QA Group"; "Approving QA Group")
            {
                ApplicationArea = All;
            }
            field("Approving QC Group"; "Approving QC Group")
            {
                ApplicationArea = All;
            }
            field("Admin Group"; "Admin Group")
            {
                ApplicationArea = All;
            }
            field("Compras Group"; "Compras Group")
            {
                ApplicationArea = All;
            }
            field("IT Group"; "IT Group")
            {
                ApplicationArea = All;
            }
            field("Almacen Group"; "Almacen Group")
            {
                ApplicationArea = All;
            }
            field("Produccion Group"; "Produccion Group")
            {
                ApplicationArea = All;
            }
            field("Sin calidades"; "Sin calidades")
            {
                ApplicationArea = All;
            }
            field("No. serie Tareas IT"; "No. serie Tareas IT")
            {
                ApplicationArea = All;
            }
            field("No. Mod Etiq Particion Pallet"; "No. Mod Etiq Particion Pallet")
            {
                ApplicationArea = All;
            }
            field("No. serie Ficha Stock"; "No. serie Ficha Stock")
            {
                ApplicationArea = All;
            }
            field("No. serie Ficha Horas"; "No. serie Ficha Horas")
            {
                ApplicationArea = All;
            }
            field("No. serie Residuos"; "No. serie Residuos")
            {
                ApplicationArea = All;
            }
        }
        addlast(Content)
        {
            group("Almacenes Fabricación")
            {
                field("Componentes en Almacén"; "Componentes en Almacén")
                {
                    ApplicationArea = All;
                }
                field("Almacén Muestras"; "Almacén Muestras")
                {
                    ApplicationArea = All;
                }
                field("Almacén Rechaces"; "Almacén Rechaces")
                {
                    ApplicationArea = All;
                }
                field("Almacén producción"; "Almacén producción")
                {
                    ApplicationArea = All;
                }
                field("Almacen Devoluciones"; "Almacen Devoluciones")
                {
                    ApplicationArea = All;
                }
                field("Sala materias primas"; "Sala materias primas")
                {
                    ApplicationArea = All;
                }
            }

            // DTM - 20220601 - PROD016 - Se añade el grupo de campos para los numeros de serie de los diferentes tipos de ordenes de trabajo o de mantenimiento

            group("Ordenes de Trabajo / Mantenimiento")
            {
                field("Ord. Mant. Mantenimiento Nos."; "Ord. Mant. Mantenimiento Nos.")
                {
                    ApplicationArea = All;
                }

                field("Ord. Mant. Limpieza Nos."; "Ord. Mant. Limpieza Nos.")
                {
                    ApplicationArea = All;
                }

                field("Ord. Mant. Ajustes Nos."; "Ord. Mant. Ajustes Nos.")
                {
                    ApplicationArea = All;
                }

                field("Ord. Mant. NO en OPs Nos."; "Ord. Mant. NO en OPs Nos.")
                {
                    ApplicationArea = All;
                }

                field("Ord. Mant. Destroy Nos."; "Ord. Mant. Destroy Nos.")
                {
                    ApplicationArea = All;
                }

                field("Ord. Mant. Ecologia Nos."; "Ord. Mant. Ecologia Nos.")
                {
                    ApplicationArea = All;
                }

                field("Libro diario OM"; "Libro diario OM")
                {
                    ApplicationArea = All;
                }

                field("Seccion diario OM"; "Sección diario OM")
                {
                    ApplicationArea = All;
                }
            }

        }
        addlast(Planning)
        {

            field("Libro diario Transferencias"; "Libro diario Transferencias")
            {
                ApplicationArea = All;
            }
            field("Sección diario Transferencias"; "Sección diario Transferencias")
            {
                ApplicationArea = All;
            }

            field("Libro diario Consumos"; "Libro diario Consumos")
            {
                ApplicationArea = All;
            }

            field("Sección diario Consumos"; "Sección diario Consumos")
            {
                ApplicationArea = All;
            }
            field("Libro diario Consumos Cubas"; "Libro diario Consumos Cubas")
            {
                ApplicationArea = All;
            }

            field("Sección diario Consumos Cubas"; "Sección diario Consumos Cubas")
            {
                ApplicationArea = All;
            }
            field("Sección diario Devolución"; "Sección diario Devolución")
            {
                ApplicationArea = All;
            }

            field("Libro diario Capacidad"; "Libro diario Capacidad")
            {
                ApplicationArea = All;
            }
            field("Sección diario Capacidad"; "Sección diario Capacidad")
            {
                ApplicationArea = All;
            }
            field("Libro diario Proyecto"; "Libro diario Proyecto")
            {
                ApplicationArea = All;
            }
            field("Sección diario Proyecto"; "Sección diario Proyecto")
            {
                ApplicationArea = All;
            }



        }
        addlast(Numbering)
        {

            field("Production Structure Nos."; "Production Structure Nos.")
            {
                ApplicationArea = All;
            }
            field("Prod. BOM Vers. Nos."; "Prod. BOM Vers. Nos.")
            {
                ApplicationArea = All;
            }
            field("Routing Vers. Nos."; "Routing Vers. Nos.")
            {
                ApplicationArea = All;
            }
            field("Nros. partidas"; "Nros. partidas")
            {
                ApplicationArea = All;
            }
            field("Nros. incidencias"; "Nros. incidencias")
            {
                ApplicationArea = All;
            }
            field("Bottling Order Nos."; "Bottling Order Nos.")
            {
                ApplicationArea = All;
            }
            field("Re-Bottling Order Nos."; "Re-Bottling Order Nos.")
            {
                ApplicationArea = All;
            }


        }


    }
}