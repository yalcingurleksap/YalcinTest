CLASS zcx_rap_salesorder DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    " ── Message text IDs ──────────────────────────────────────────────────────
    " Each constant maps to a text in the message class ZCX_RAP_SALESORDER.
    " In ADT, maintain the message texts under:
    "   Properties → Texts (or the linked T100 message class).
    "
    " Pattern used in validateMandatoryFields:
    "   %msg = NEW zcx_rap_salesorder(
    "            textid   = zcx_rap_salesorder=>customer_id_required
    "            severity = if_abap_behv_message=>severity-error )
    "   %element-CustomerID = if_abap_behv=>mk-on   " ← type:Navigation

    CONSTANTS:
      " Mandatory field messages
      BEGIN OF customer_id_required,
        msgid TYPE symsgid VALUE 'ZCX_RAP_SALESORDER',
        msgno TYPE symsgno VALUE '001',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF customer_id_required,

      BEGIN OF company_code_required,
        msgid TYPE symsgid VALUE 'ZCX_RAP_SALESORDER',
        msgno TYPE symsgno VALUE '002',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF company_code_required,

      BEGIN OF sales_org_required,
        msgid TYPE symsgid VALUE 'ZCX_RAP_SALESORDER',
        msgno TYPE symsgno VALUE '003',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF sales_org_required,

      BEGIN OF order_date_required,
        msgid TYPE symsgid VALUE 'ZCX_RAP_SALESORDER',
        msgno TYPE symsgno VALUE '004',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF order_date_required,

      BEGIN OF delivery_date_required,
        msgid TYPE symsgid VALUE 'ZCX_RAP_SALESORDER',
        msgno TYPE symsgno VALUE '005',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF delivery_date_required,

      " Business-logic messages
      BEGIN OF delivery_before_order,
        msgid TYPE symsgid VALUE 'ZCX_RAP_SALESORDER',
        msgno TYPE symsgno VALUE '010',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF delivery_before_order.

    " The field name inserted into message text at runtime (e.g., 'Customer ID')
    DATA mv_field TYPE string READ-ONLY.

    " RAP requires message objects to implement if_abap_behv_message.
    " Severity is passed from the validation method.
    INTERFACES if_abap_behv_message.

    METHODS constructor
      IMPORTING
        textid   LIKE if_t100_message=>t100key OPTIONAL
        previous LIKE previous                 OPTIONAL
        severity TYPE if_abap_behv_message=>t_severity
                      DEFAULT if_abap_behv_message=>severity-error
        mv_field TYPE string OPTIONAL.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS zcx_rap_salesorder IMPLEMENTATION.

  METHOD constructor.
    CALL METHOD super->constructor
      EXPORTING
        previous = previous.

    me->severity         = severity.
    me->if_abap_behv_message~m_severity = severity.
    me->mv_field         = mv_field.

    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
