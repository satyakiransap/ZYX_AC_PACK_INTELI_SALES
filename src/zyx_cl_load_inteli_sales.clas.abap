CLASS zyx_cl_load_inteli_sales DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zyx_cl_load_inteli_sales IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA lt_sales TYPE TABLE OF ZYX_DB_INT_SALES.

  " Sample data that mimics an AI extraction
  lt_sales = value #(
  ( uuid = cl_system_uuid=>create_uuid_x16_static( )
    customer_id = '0000001004' amount = '1250.50' currency = 'USD' document_date = '20260324060000' )

  ( uuid = cl_system_uuid=>create_uuid_x16_static( )
    customer_id = '0000001005' amount = '450.00'  currency = 'EUR' document_date = '20260325070000' )

  ( uuid = cl_system_uuid=>create_uuid_x16_static( )
    customer_id = '0000001006' amount = '750.00'  currency = 'AUD' document_date = '20260326080000' )

   ).

    DELETE FROM ZYX_DB_INT_SALES. " Clear old data
    INSERT ZYX_DB_INT_SALES FROM TABLE @lt_sales.

    out->write( 'Data loaded successfully into ZYX_DB_INT_SALES!' ).

  ENDMETHOD.


ENDCLASS.
