CLASS zyx_cl_created_comm_arrange DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
   INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zyx_cl_created_comm_arrange IMPLEMENTATION.


 METHOD if_oo_adt_classrun~main.

    out->write( 'ABAP Cloud Trial - Service Configuration Check' ).
    out->write( '=============================================' ).
    out->write( '' ).

    " For ABAP Cloud Trial:
    " We cannot query service bindings via CDS views
    " They may not be exposed in all trial systems

    out->write( 'Service Configuration for OAuth Access:' ).
    out->write( '' ).

    " What you need to ensure manually:
    out->write( '1. Service Binding Configuration:' ).
    out->write( '   Name: ZWEBAPI_ZYX_PRJ_INT_SALES_04' ).
    out->write( '        or ZUI_SALES_API_O4' ).
    out->write( '   Type: OData V4 - Web API' ).
    out->write( '   Status: Published' ).
    out->write( '' ).

    out->write( '2. How to verify in ADT:' ).
    out->write( '   - Open Service Binding in ADT' ).
    out->write( '   - Check Properties panel' ).
    out->write( '   - Binding Type should contain "WEB_API"' ).
    out->write( '   - Status should show "Published"' ).
    out->write( '' ).

    out->write( '3. Service Key from BTP:' ).
    out->write( '   - Created from SAME ABAP instance' ).
    out->write( '   - Contains OAuth credentials' ).
    out->write( '   - clientid starts with "sb-"' ).
    out->write( '   - clientsecret ends with "="' ).
    out->write( '' ).

    out->write( '4. Communication Arrangement:' ).
    out->write( '   For ABAP Cloud Trial:' ).
    out->write( '   → AUTO-CREATED when using service key' ).
    out->write( '   → No manual creation needed!' ).
    out->write( '' ).

    out->write( '=============================================' ).
    out->write( 'TESTING CHECKLIST:' ).
    out->write( '=============================================' ).
    out->write( '' ).

    out->write( '□ Service Binding exists in ADT' ).
    out->write( '□ Type is "Web API" (not "UI")' ).
    out->write( '□ Service Binding is activated' ).
    out->write( '□ Service Binding is published' ).
    out->write( '□ Service URL copied from Service Binding' ).
    out->write( '□ Service key created in BTP' ).
    out->write( '□ OAuth credentials extracted' ).
    out->write( '' ).

    out->write( 'TEST WITH POSTMAN:' ).
    out->write( '=================' ).
    out->write( '' ).
    out->write( 'Step 1: Get OAuth Token' ).
    out->write( '  POST https://[subdomain].authentication.' ).
    out->write( '       us10.hana.ondemand.com/oauth/token' ).
    out->write( '  Body: grant_type=client_credentials' ).
    out->write( '        client_id=[from service key]' ).
    out->write( '        client_secret=[from service key]' ).
    out->write( '' ).
    out->write( 'Step 2: Call OData Service' ).
    out->write( '  GET https://[ID].abap.us10.hana.ondemand.com' ).
    out->write( '      /sap/opu/odata4/sap/[service]/$metadata' ).
    out->write( '  Header: Authorization: Bearer [token]' ).
    out->write( '' ).

    out->write( 'Expected Results:' ).
    out->write( '  Step 1: 200 OK → Token obtained ✓' ).
    out->write( '  Step 2: 200 OK → Service accessible ✓' ).
    out->write( '  Step 2: 401 → Check Communication Log' ).
    out->write( '' ).

    out->write( '=============================================' ).
    out->write( 'If you get 401 on Step 2:' ).
    out->write( '=============================================' ).
    out->write( '' ).
    out->write( '1. Open ADT: Window → Show View → Communication Log' ).
    out->write( '2. Filter by today''s date' ).
    out->write( '3. Look for 401 error entries' ).
    out->write( '4. Read exact error message' ).
    out->write( '5. Share error message for specific fix' ).
    out->write( '' ).

    out->write( 'Common 401 Reasons:' ).
    out->write( '- Token issuer mismatch' ).
    out->write( '- Token audience wrong' ).
    out->write( '- Service Binding not Web API type' ).
    out->write( '- Service key from wrong ABAP instance' ).
    out->write( '- Service URL incorrect' ).

  ENDMETHOD.

ENDCLASS.
