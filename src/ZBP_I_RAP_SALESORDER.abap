CLASS zbp_i_rap_salesorder DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF zi_rap_salesorder.
ENDCLASS.

CLASS zbp_i_rap_salesorder IMPLEMENTATION.
ENDCLASS.

"=============================================================================
" Local class: Behavior Handler
"=============================================================================
CLASS lhc_salesorder DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS:
      " Mandatory field validation — the key focus of this example.
      " For every failing field, %element-<FieldName> = mk-on is set in
      " reported. This causes Fiori Elements to render the corresponding
      " message in the Message View with item property type:Navigation,
      " so the user can click the message and jump to the offending field.
      validateMandatoryFields FOR VALIDATE ON SAVE
        IMPORTING keys FOR SalesOrder~validateMandatoryFields,

      " Date-logic validation (delivery must be after order date)
      validateDates FOR VALIDATE ON SAVE
        IMPORTING keys FOR SalesOrder~validateDates,

      " Set OverallStatus = 'NEW' on create
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR SalesOrder~setInitialStatus.

ENDCLASS.

CLASS lhc_salesorder IMPLEMENTATION.

  " ---------------------------------------------------------------------------
  " METHOD validateMandatoryFields
  "
  " Checks that every field declared as mandatory in the business rule is
  " filled before the document is saved.
  "
  " Key pattern for Message View type:Navigation
  " ─────────────────────────────────────────────
  " APPEND VALUE #(
  "   %tky              = <entity>-%tky          " identifies the record
  "   %state_area       = 'VALIDATE_MANDATORY'   " groups messages by area
  "   %msg              = NEW zcx_rap_salesorder( " message object
  "                         textid   = zcx_rap_salesorder=>field_required
  "                         mv_field = 'CustomerID' )
  "   %element-CustomerID = if_abap_behv=>mk-on  " ← NAVIGATION TARGET
  " ) TO reported-SalesOrder.
  "
  " Setting %element-<FieldName> = if_abap_behv=>mk-on tells the OData
  " layer to emit a SAP__Message annotation with target pointing to that
  " property. Fiori Elements picks this up and renders the message item
  " with type:Navigation in the MessageView, allowing direct field focus.
  " ---------------------------------------------------------------------------
  METHOD validateMandatoryFields.

    " Read only the fields we need to validate
    READ ENTITIES OF zi_rap_salesorder IN LOCAL MODE
      ENTITY SalesOrder
        FIELDS ( CustomerID
                 CompanyCode
                 SalesOrg
                 OrderDate
                 DeliveryDate )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_salesorder)
      FAILED DATA(lt_failed).

    " Clear previous messages for this state area before re-validating
    LOOP AT lt_salesorder INTO DATA(ls_salesorder).

      DATA(lv_any_error) = abap_false.

      " ── 1. CustomerID is mandatory ─────────────────────────────────────────
      IF ls_salesorder-CustomerID IS INITIAL.
        lv_any_error = abap_true.

        APPEND VALUE #(
          %tky              = ls_salesorder-%tky
          %state_area       = 'VALIDATE_MANDATORY'
          %msg              = NEW zcx_rap_salesorder(
                                textid   = zcx_rap_salesorder=>customer_id_required
                                severity = if_abap_behv_message=>severity-error )
          " Setting mk-on makes the OData response include a message target
          " pointing to CustomerID → Fiori Elements shows type:Navigation
          %element-CustomerID = if_abap_behv=>mk-on
        ) TO reported-SalesOrder.

      ENDIF.

      " ── 2. CompanyCode is mandatory ────────────────────────────────────────
      IF ls_salesorder-CompanyCode IS INITIAL.
        lv_any_error = abap_true.

        APPEND VALUE #(
          %tky              = ls_salesorder-%tky
          %state_area       = 'VALIDATE_MANDATORY'
          %msg              = NEW zcx_rap_salesorder(
                                textid   = zcx_rap_salesorder=>company_code_required
                                severity = if_abap_behv_message=>severity-error )
          %element-CompanyCode = if_abap_behv=>mk-on
        ) TO reported-SalesOrder.

      ENDIF.

      " ── 3. SalesOrg is mandatory ───────────────────────────────────────────
      IF ls_salesorder-SalesOrg IS INITIAL.
        lv_any_error = abap_true.

        APPEND VALUE #(
          %tky              = ls_salesorder-%tky
          %state_area       = 'VALIDATE_MANDATORY'
          %msg              = NEW zcx_rap_salesorder(
                                textid   = zcx_rap_salesorder=>sales_org_required
                                severity = if_abap_behv_message=>severity-error )
          %element-SalesOrg = if_abap_behv=>mk-on
        ) TO reported-SalesOrder.

      ENDIF.

      " ── 4. OrderDate is mandatory ──────────────────────────────────────────
      IF ls_salesorder-OrderDate IS INITIAL.
        lv_any_error = abap_true.

        APPEND VALUE #(
          %tky              = ls_salesorder-%tky
          %state_area       = 'VALIDATE_MANDATORY'
          %msg              = NEW zcx_rap_salesorder(
                                textid   = zcx_rap_salesorder=>order_date_required
                                severity = if_abap_behv_message=>severity-error )
          %element-OrderDate = if_abap_behv=>mk-on
        ) TO reported-SalesOrder.

      ENDIF.

      " ── 5. DeliveryDate is mandatory ───────────────────────────────────────
      IF ls_salesorder-DeliveryDate IS INITIAL.
        lv_any_error = abap_true.

        APPEND VALUE #(
          %tky              = ls_salesorder-%tky
          %state_area       = 'VALIDATE_MANDATORY'
          %msg              = NEW zcx_rap_salesorder(
                                textid   = zcx_rap_salesorder=>delivery_date_required
                                severity = if_abap_behv_message=>severity-error )
          %element-DeliveryDate = if_abap_behv=>mk-on
        ) TO reported-SalesOrder.

      ENDIF.

      " If any mandatory field was missing, mark the record as failed
      IF lv_any_error = abap_true.
        APPEND VALUE #( %tky = ls_salesorder-%tky ) TO failed-SalesOrder.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  " ---------------------------------------------------------------------------
  " METHOD validateDates
  "
  " Business rule: DeliveryDate must be greater than or equal to OrderDate.
  " Again uses %element to produce type:Navigation messages for both
  " date fields so the user can navigate from the message to the field.
  " ---------------------------------------------------------------------------
  METHOD validateDates.

    READ ENTITIES OF zi_rap_salesorder IN LOCAL MODE
      ENTITY SalesOrder
        FIELDS ( OrderDate DeliveryDate )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_salesorder)
      FAILED DATA(lt_failed).

    LOOP AT lt_salesorder INTO DATA(ls_salesorder).

      " Skip records where dates are missing (already caught by validateMandatoryFields)
      CHECK ls_salesorder-OrderDate    IS NOT INITIAL
        AND ls_salesorder-DeliveryDate IS NOT INITIAL.

      IF ls_salesorder-DeliveryDate < ls_salesorder-OrderDate.

        APPEND VALUE #( %tky = ls_salesorder-%tky ) TO failed-SalesOrder.

        " Message targets BOTH fields so the user can navigate to either
        APPEND VALUE #(
          %tky                  = ls_salesorder-%tky
          %state_area           = 'VALIDATE_DATES'
          %msg                  = NEW zcx_rap_salesorder(
                                    textid   = zcx_rap_salesorder=>delivery_before_order
                                    severity = if_abap_behv_message=>severity-error )
          %element-OrderDate    = if_abap_behv=>mk-on
          %element-DeliveryDate = if_abap_behv=>mk-on
        ) TO reported-SalesOrder.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  " ---------------------------------------------------------------------------
  " METHOD setInitialStatus
  " ---------------------------------------------------------------------------
  METHOD setInitialStatus.

    READ ENTITIES OF zi_rap_salesorder IN LOCAL MODE
      ENTITY SalesOrder
        FIELDS ( OverallStatus )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_salesorder)
      FAILED DATA(lt_failed).

    " Only set the status for newly created records (status still initial)
    DATA(lt_update) = VALUE zi_rap_salesorder=>tt_salesorder(
      FOR ls IN lt_salesorder
        WHERE ( OverallStatus IS INITIAL )
        ( %tky         = ls-%tky
          OverallStatus = 'NEW' ) ).

    CHECK lt_update IS NOT INITIAL.

    MODIFY ENTITIES OF zi_rap_salesorder IN LOCAL MODE
      ENTITY SalesOrder
        UPDATE FIELDS ( OverallStatus )
        WITH lt_update
      REPORTED DATA(lt_rep)
      FAILED   DATA(lt_fail)
      MAPPED   DATA(lt_map).

  ENDMETHOD.

ENDCLASS.
