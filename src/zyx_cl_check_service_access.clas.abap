CLASS zyx_cl_check_service_access DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zyx_cl_check_service_access IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.

    out->write( 'Service Accessibility Check' ).
    out->write( '===========================' ).
    out->write( '' ).

    " Try to access service metadata programmatically
    " This simulates what an external caller would do

    DATA: lv_service_path TYPE string,
          lv_status       TYPE string.

    lv_service_path = '/sap/opu/odata4/sap/zui_zyx_prj_int_sales_o4/srvd_a2x/sap/zui_zyx_prj_int_sales_o4/0001/'.

    out->write( |Service Path: { lv_service_path }| ).
    out->write( '' ).

    " In ABAP Cloud, we cannot make HTTP calls from within ABAP
    " to test the service directly

    out->write( 'To test service accessibility:' ).
    out->write( '' ).

    out->write( 'Method 1: POSTMAN (Recommended)' ).
    out->write( '  - Quick and visual' ).
    out->write( '  - Can see exact requests/responses' ).
    out->write( '  - Easy to debug' ).
    out->write( '' ).

    out->write( 'Method 2: curl Command Line' ).
    out->write( '  - Fast for automated testing' ).
    out->write( '  - Can script the tests' ).
    out->write( '' ).

    out->write( 'Method 3: Browser' ).
    out->write( '  - Type URL directly' ).
    out->write( '  - Will prompt for Basic Auth' ).
    out->write( '  - Good for quick checks' ).
    out->write( '' ).

    out->write( '===========================' ).
    out->write( 'Next Steps:' ).
    out->write( '===========================' ).
    out->write( '' ).
    out->write( '1. Test with Postman first' ).
    out->write( '2. If Postman works → Problem is CPI config' ).
    out->write( '3. If Postman fails → Check Communication Log' ).
    out->write( '4. Share Communication Log error for fix' ).

  ENDMETHOD.

ENDCLASS.
