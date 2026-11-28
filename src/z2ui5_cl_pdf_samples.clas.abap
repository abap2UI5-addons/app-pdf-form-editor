CLASS z2ui5_cl_pdf_samples DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    " The forms the editor starts from: for each the definition of a class -
    " the model somebody would maintain - and the form that prints it. None
    " of the classes exists; a sample is its source, like a class somebody
    " imports.

    CONSTANTS:
      BEGIN OF cs_id,
        delivery        TYPE string VALUE `DELIVERY`,
        delivery_canvas TYPE string VALUE `DELIVERY_CANVAS`,
        invoice         TYPE string VALUE `INVOICE`,
        letter          TYPE string VALUE `LETTER`,
        certificate     TYPE string VALUE `CERTIFICATE`,
      END OF cs_id.

    TYPES:
      BEGIN OF ty_s_sample,
        id    TYPE string,
        title TYPE string,
        info  TYPE string,
      END OF ty_s_sample.
    TYPES ty_t_sample TYPE STANDARD TABLE OF ty_s_sample WITH EMPTY KEY.

    CLASS-METHODS list
      RETURNING
        VALUE(result) TYPE ty_t_sample.

    "! The definition part of the class of a sample
    "! @parameter id | one of cs_id; any other is the first sample
    CLASS-METHODS definition
      IMPORTING
        id            TYPE clike
      RETURNING
        VALUE(result) TYPE string.

    "! The form of a sample
    "! @parameter id | one of cs_id; any other is the first sample
    CLASS-METHODS form
      IMPORTING
        id            TYPE clike
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.

  PROTECTED SECTION.

  PRIVATE SECTION.

    "! A definition: the head every sample has, its declarations, the end
    CLASS-METHODS class_of
      IMPORTING
        name          TYPE string
        declarations  TYPE string
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS form_delivery
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.
    CLASS-METHODS form_delivery_canvas
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.
    CLASS-METHODS form_invoice
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.
    CLASS-METHODS form_letter
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.
    CLASS-METHODS form_certificate
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.

ENDCLASS.


CLASS z2ui5_cl_pdf_samples IMPLEMENTATION.

  METHOD list.

    result = VALUE #(
        ( id = cs_id-delivery        title = `Delivery note`
          info = `Flow: texts and a table follow each other down the page` )
        ( id = cs_id-delivery_canvas title = `Delivery note, drawn`
          info = `Canvas: the same note with every element at its position` )
        ( id = cs_id-invoice         title = `Invoice`
          info = `Canvas: a table of amounts, and totals that follow where it ends` )
        ( id = cs_id-letter          title = `Business letter`
          info = `Flow: an address window and paragraphs, no table` )
        ( id = cs_id-certificate     title = `Certificate`
          info = `Canvas: A4 landscape, a frame, centred texts in several sizes` ) ).

  ENDMETHOD.

  METHOD class_of.

    DATA li_data TYPE REF TO z2ui5_if_pdf_data.

    " the name of the interface from a reference typed with it: in a renamed
    " installation it is the renamed interface
    DATA(lv_interface) = to_lower( z2ui5_cl_pdf_context=>rtti_get_ref_type_name( li_data ) ).
    result = |CLASS { name } DEFINITION\n  PUBLIC\n  FINAL\n  CREATE PUBLIC.\n\n| &&
             |  PUBLIC SECTION.\n\n| &&
             |    INTERFACES { lv_interface }.\n\n| &&
             declarations &&
             |\n  PROTECTED SECTION.\n  PRIVATE SECTION.\nENDCLASS.|.

  ENDMETHOD.

  METHOD definition.

    " the two delivery notes print the same data
    DATA(lv_delivery) =
      |    TYPES:\n| &&
      |      BEGIN OF ty_s_address,\n| &&
      |        street   TYPE string,\n| &&
      |        postcode TYPE string,\n| &&
      |        city     TYPE string,\n| &&
      |      END OF ty_s_address.\n| &&
      |    TYPES:\n| &&
      |      BEGIN OF ty_s_item,\n| &&
      |        posnr TYPE i,\n| &&
      |        matnr TYPE string,\n| &&
      |        arktx TYPE string,\n| &&
      |        lfimg TYPE p LENGTH 8 DECIMALS 2,\n| &&
      |        meins TYPE string,\n| &&
      |      END OF ty_s_item.\n| &&
      |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
      |    " what is PUBLIC is what the form can print\n| &&
      |    DATA vbeln   TYPE string.\n| &&
      |    DATA name    TYPE string.\n| &&
      |    DATA address TYPE ty_s_address.\n| &&
      |    DATA bstnk   TYPE string.\n| &&
      |    DATA bstdk   TYPE string.\n| &&
      |    DATA t_items TYPE ty_t_item.\n|.

    CASE to_upper( id ).

      WHEN cs_id-delivery_canvas.
        result = class_of( name         = `zcl_delivery_note_drawn`
                           declarations = lv_delivery ).

      WHEN cs_id-invoice.
        result = class_of(
            name         = `zcl_invoice`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_customer,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_customer.\n| &&
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        pos      TYPE i,\n| &&
              |        text     TYPE string,\n| &&
              |        quantity TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        price    TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        amount   TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    DATA invoice_no   TYPE string.\n| &&
              |    DATA invoice_date TYPE string.\n| &&
              |    DATA due_date     TYPE string.\n| &&
              |    DATA customer     TYPE ty_s_customer.\n| &&
              |    DATA t_items      TYPE ty_t_item.\n| &&
              |    DATA net          TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA tax          TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA gross        TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA currency     TYPE string.\n| &&
              |    DATA iban         TYPE string.\n| ).

      WHEN cs_id-letter.
        result = class_of(
            name         = `zcl_letter`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_recipient,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_recipient.\n\n| &&
              |    DATA sender_line TYPE string.\n| &&
              |    DATA recipient   TYPE ty_s_recipient.\n| &&
              |    DATA place       TYPE string.\n| &&
              |    DATA letter_date TYPE string.\n| &&
              |    DATA subject     TYPE string.\n| &&
              |    DATA salutation  TYPE string.\n| &&
              |    DATA text        TYPE string.\n| &&
              |    DATA signature   TYPE string.\n| ).

      WHEN cs_id-certificate.
        result = class_of(
            name         = `zcl_certificate`
            declarations =
              |    DATA participant    TYPE string.\n| &&
              |    DATA course         TYPE string.\n| &&
              |    DATA hours          TYPE i.\n| &&
              |    DATA course_date    TYPE string.\n| &&
              |    DATA issuer         TYPE string.\n| &&
              |    DATA certificate_no TYPE string.\n| ).

      WHEN OTHERS.
        result = class_of( name         = `zcl_delivery_note`
                           declarations = lv_delivery ).

    ENDCASE.

  ENDMETHOD.

  METHOD form.

    CASE to_upper( id ).
      WHEN cs_id-delivery_canvas.
        result = form_delivery_canvas( ).
      WHEN cs_id-invoice.
        result = form_invoice( ).
      WHEN cs_id-letter.
        result = form_letter( ).
      WHEN cs_id-certificate.
        result = form_certificate( ).
      WHEN OTHERS.
        result = form_delivery( ).
    ENDCASE.

  ENDMETHOD.

  METHOD form_delivery.

    result = z2ui5_cl_pdf_form=>new_form( ).
    result-title = `Delivery note`.
    result-header = `Delivery note {VBELN}`.
    result-footer = `Page {page} of {pages}`.

    result-t_element = VALUE #(
        ( type = z2ui5_cl_pdf_form=>cs_type-rect name = `Address window` fixed = abap_true
          x = 20 y = 45 w = 85 h = 40 color = `BBBBBB` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Address` fixed = abap_true
          x = 24 y = 50 w = 77 font = `Helvetica` size = 10 align = `L`
          text = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}| )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Sender` fixed = abap_true every_page = abap_true
          x = 120 y = 20 w = 70 font = `Helvetica-Bold` size = 12 align = `R` color = `003366`
          text = `ACME Corporation` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space name = `Below the address` h = 75 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Headline`
          font = `Helvetica-Bold` size = 16 align = `L` text = `Delivery note {VBELN}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space h = 3 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Introduction`
          font = `Helvetica` size = 10 align = `L`
          text = `Dear {NAME}, we deliver the following items of your order {BSTNK} from {BSTDK}.` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space h = 4 )
        ( type = z2ui5_cl_pdf_form=>cs_type-table name = `Items` source = `T_ITEMS`
          font = `Helvetica` size = 9
          t_column = VALUE #( ( name = `POSNR` title = `Item`        width = 15 align = `R` )
                              ( name = `MATNR` title = `Material`    width = 35 align = `L` )
                              ( name = `ARKTX` title = `Description` width = 0  align = `L` )
                              ( name = `LFIMG` title = `Quantity`    width = 25 align = `R` )
                              ( name = `MEINS` title = `Unit`        width = 15 align = `L` ) ) )
        ( type = z2ui5_cl_pdf_form=>cs_type-line )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Closing`
          font = `Helvetica` size = 10 align = `L` text = `Thank you for your order.` ) ).

  ENDMETHOD.

  METHOD form_delivery_canvas.

    result = z2ui5_cl_pdf_form=>new_form( ).
    result-title = `Delivery note`.
    result-footer = `Page {page} of {pages}`.
    result-absolute = abap_true.

    " the rule and the closing line stand below the table: they follow it
    " to wherever its rows end
    result-t_element = VALUE #(
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Sender` every_page = abap_true
          x = 120 y = 12 w = 70 h = 6 font = `Helvetica-Bold` size = 12 align = `R` color = `003366`
          text = `ACME Corporation` )
        ( type = z2ui5_cl_pdf_form=>cs_type-rect name = `Address window`
          x = 20 y = 45 w = 85 h = 40 color = `BBBBBB` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Address`
          x = 24 y = 50 w = 77 h = 16 font = `Helvetica` size = 10 align = `L`
          text = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}| )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Headline`
          x = 20 y = 95 w = 170 h = 8 font = `Helvetica-Bold` size = 16 align = `L`
          text = `Delivery note {VBELN}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Introduction`
          x = 20 y = 106 w = 170 h = 6 font = `Helvetica` size = 10 align = `L`
          text = `Dear {NAME}, we deliver the following items of your order {BSTNK} from {BSTDK}.` )
        ( type = z2ui5_cl_pdf_form=>cs_type-table name = `Items` source = `T_ITEMS`
          x = 20 y = 116 w = 170 h = 30 font = `Helvetica` size = 9
          t_column = VALUE #( ( name = `POSNR` title = `Item`        width = 15 align = `R` )
                              ( name = `MATNR` title = `Material`    width = 35 align = `L` )
                              ( name = `ARKTX` title = `Description` width = 0  align = `L` )
                              ( name = `LFIMG` title = `Quantity`    width = 25 align = `R` )
                              ( name = `MEINS` title = `Unit`        width = 15 align = `L` ) ) )
        ( type = z2ui5_cl_pdf_form=>cs_type-line name = `Rule`
          x = 20 y = 152 w = 170 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Closing`
          x = 20 y = 156 w = 170 h = 6 font = `Helvetica` size = 10 align = `L`
          text = `Thank you for your order.` ) ).

  ENDMETHOD.

  METHOD form_invoice.

    result = z2ui5_cl_pdf_form=>new_form( ).
    result-title = `Invoice`.
    result-footer = `Invoice {INVOICE_NO} - page {page} of {pages}`.
    result-absolute = abap_true.

    " the totals and the payment line stand below the table and follow it
    result-t_element = VALUE #(
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Sender` every_page = abap_true
          x = 120 y = 12 w = 70 h = 6 font = `Helvetica-Bold` size = 12 align = `R` color = `003366`
          text = `ACME Corporation` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Address`
          x = 24 y = 50 w = 77 h = 16 font = `Helvetica` size = 10 align = `L`
          text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}| )
        ( type = z2ui5_cl_pdf_form=>cs_type-rect name = `Dates box`
          x = 125 y = 45 w = 65 h = 22 color = `BBBBBB` fill = `F2F2F2` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Dates`
          x = 128 y = 48 w = 59 h = 16 font = `Helvetica` size = 9 align = `L`
          text = |Invoice no. \{INVOICE_NO\}\nDate \{INVOICE_DATE\}\nDue \{DUE_DATE\}| )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Headline`
          x = 20 y = 95 w = 170 h = 8 font = `Helvetica-Bold` size = 16 align = `L`
          text = `Invoice {INVOICE_NO}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-table name = `Items` source = `T_ITEMS`
          x = 20 y = 108 w = 170 h = 30 font = `Helvetica` size = 9
          t_column = VALUE #( ( name = `POS`      title = `Pos`         width = 12 align = `R` )
                              ( name = `TEXT`     title = `Description` width = 0  align = `L` )
                              ( name = `QUANTITY` title = `Quantity`    width = 24 align = `R` )
                              ( name = `PRICE`    title = `Price`       width = 26 align = `R` )
                              ( name = `AMOUNT`   title = `Amount`      width = 28 align = `R` ) ) )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Net`
          x = 110 y = 142 w = 80 h = 5 font = `Helvetica` size = 10 align = `R`
          text = `Net {NET} {CURRENCY}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Tax`
          x = 110 y = 148 w = 80 h = 5 font = `Helvetica` size = 10 align = `R`
          text = `VAT {TAX} {CURRENCY}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-line name = `Total rule`
          x = 130 y = 154 w = 60 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Total`
          x = 110 y = 156 w = 80 h = 6 font = `Helvetica-Bold` size = 12 align = `R`
          text = `Total {GROSS} {CURRENCY}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Payment`
          x = 20 y = 170 w = 170 h = 10 font = `Helvetica` size = 10 align = `L`
          text = `Please transfer the total by {DUE_DATE} to our account {IBAN}.` ) ).

  ENDMETHOD.

  METHOD form_letter.

    result = z2ui5_cl_pdf_form=>new_form( ).
    result-title = `Letter`.
    result-margin_left = 25.
    result-footer = `Page {page} of {pages}`.

    result-t_element = VALUE #(
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Sender line` fixed = abap_true
          x = 25 y = 45 w = 80 font = `Helvetica` size = 7 align = `L` color = `666666`
          text = `{SENDER_LINE}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Address` fixed = abap_true
          x = 25 y = 50 w = 80 font = `Helvetica` size = 11 align = `L`
          text = |\{RECIPIENT-NAME\}\n\{RECIPIENT-STREET\}\n\{RECIPIENT-POSTCODE\} \{RECIPIENT-CITY\}| )
        ( type = z2ui5_cl_pdf_form=>cs_type-space name = `Below the address` h = 75 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Place and date`
          font = `Helvetica` size = 11 align = `R` text = `{PLACE}, {LETTER_DATE}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space h = 8 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Subject`
          font = `Helvetica-Bold` size = 12 align = `L` text = `{SUBJECT}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space h = 6 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Salutation`
          font = `Helvetica` size = 11 align = `L` text = `{SALUTATION}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space h = 3 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Text`
          font = `Helvetica` size = 11 align = `L` text = `{TEXT}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space h = 8 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Closing`
          font = `Helvetica` size = 11 align = `L` text = `Kind regards` )
        ( type = z2ui5_cl_pdf_form=>cs_type-space h = 14 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Signature`
          font = `Helvetica` size = 11 align = `L` text = `{SIGNATURE}` ) ).

  ENDMETHOD.

  METHOD form_certificate.

    result = z2ui5_cl_pdf_form=>new_form( ).
    result-title = `Certificate`.
    result-orientation = `L`.
    result-margin_left = 15.
    result-margin_top = 15.
    result-margin_right = 15.
    result-margin_bottom = 15.
    result-absolute = abap_true.

    " A4 landscape is 297 x 210 mm
    result-t_element = VALUE #(
        ( type = z2ui5_cl_pdf_form=>cs_type-rect name = `Frame`
          x = 12 y = 12 w = 273 h = 186 color = `003366` size = 2 )
        ( type = z2ui5_cl_pdf_form=>cs_type-rect name = `Inner frame`
          x = 15 y = 15 w = 267 h = 180 color = `003366` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Title`
          x = 20 y = 38 w = 257 h = 14 font = `Helvetica-Bold` size = 32 align = `C` color = `003366`
          text = `CERTIFICATE` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Certifies`
          x = 20 y = 66 w = 257 h = 6 font = `Helvetica` size = 12 align = `C`
          text = `This certifies that` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Participant`
          x = 20 y = 78 w = 257 h = 12 font = `Times-Bold` size = 26 align = `C`
          text = `{PARTICIPANT}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-line name = `Name rule`
          x = 88 y = 94 w = 121 color = `003366` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Completed`
          x = 20 y = 102 w = 257 h = 6 font = `Helvetica` size = 12 align = `C`
          text = `has successfully completed the course` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Course`
          x = 20 y = 113 w = 257 h = 9 font = `Helvetica-Bold` size = 18 align = `C`
          text = `{COURSE}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Hours and date`
          x = 20 y = 128 w = 257 h = 6 font = `Helvetica` size = 11 align = `C`
          text = `{HOURS} hours, {COURSE_DATE}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-line name = `Signature rule`
          x = 40 y = 170 w = 80 )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Issuer`
          x = 40 y = 172 w = 80 h = 5 font = `Helvetica` size = 10 align = `C`
          text = `{ISSUER}` )
        ( type = z2ui5_cl_pdf_form=>cs_type-text name = `Number`
          x = 197 y = 172 w = 60 h = 5 font = `Helvetica` size = 9 align = `R` color = `666666`
          text = `No. {CERTIFICATE_NO}` ) ).

  ENDMETHOD.

ENDCLASS.
