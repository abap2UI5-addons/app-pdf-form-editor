CLASS /z2ui5/cl_pdf_samples DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    " The forms the editor starts from: for each the definition of a class -
    " the model somebody would maintain - and the form that prints it. None
    " of the classes exists; a sample is its source, like a class somebody
    " imports.
    "
    " The documents of the processes a form is printed in - sales (SD): a
    " delivery note, a quotation, an order confirmation, an invoice;
    " finance (FI): a dunning letter, a statement of account, a payment
    " advice; the warehouse: a pick list, a goods receipt, the label of a
    " pallet and that of a storage bin, a parcel, a packing list; and three
    " of an office. With barcodes to scan (Code 128, GS1-128 for the SSCC,
    " EAN-13, QR, Data Matrix) and the logo of abap2UI5, which the form
    " carries as bytes - and what a form can do besides: sums and subtotals
    " of a table, header and footer areas, a block per row, conditions,
    " formats, markup, a background page, a turned watermark. The names of the fields are those of
    " SAP where a reader knows them: VBELN, KUNNR, BELNR, NETWR.

    CONSTANTS:
      BEGIN OF cs_id,
        delivery        TYPE string VALUE `DELIVERY`,
        delivery_canvas TYPE string VALUE `DELIVERY_CANVAS`,
        invoice         TYPE string VALUE `INVOICE`,
        letter          TYPE string VALUE `LETTER`,
        certificate     TYPE string VALUE `CERTIFICATE`,
        quotation       TYPE string VALUE `QUOTATION`,
        order_confirm   TYPE string VALUE `ORDER_CONFIRMATION`,
        dunning         TYPE string VALUE `DUNNING`,
        statement       TYPE string VALUE `STATEMENT`,
        payment_advice  TYPE string VALUE `PAYMENT_ADVICE`,
        pick_list       TYPE string VALUE `PICK_LIST`,
        goods_receipt   TYPE string VALUE `GOODS_RECEIPT`,
        pallet_label    TYPE string VALUE `PALLET_LABEL`,
        bin_label       TYPE string VALUE `BIN_LABEL`,
        invoice_totals  TYPE string VALUE `INVOICE_TOTALS`,
        shipping_label  TYPE string VALUE `SHIPPING_LABEL`,
        packing_list    TYPE string VALUE `PACKING_LIST`,
        letterhead      TYPE string VALUE `LETTERHEAD`,
      END OF cs_id.

    CONSTANTS:
      BEGIN OF cs_group,
        sales     TYPE string VALUE `Sales`,
        finance   TYPE string VALUE `Finance`,
        logistics TYPE string VALUE `Logistics`,
        office    TYPE string VALUE `Office`,
      END OF cs_group.

    TYPES:
      BEGIN OF ty_s_sample,
        id    TYPE string,
        title TYPE string,
        info  TYPE string,
        "! one of cs_group
        group TYPE string,
      END OF ty_s_sample.
    TYPES ty_t_sample TYPE STANDARD TABLE OF ty_s_sample WITH DEFAULT KEY.

    CLASS-METHODS list
      RETURNING
        VALUE(result) TYPE ty_t_sample.

    "! The logo of abap2UI5 as a PNG, what the samples print in their corner
    CLASS-METHODS logo
      RETURNING
        VALUE(result) TYPE xstring.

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
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.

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
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_delivery_canvas
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_invoice
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_letter
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_certificate
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_quotation
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_order_confirmation
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_dunning
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_statement
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_payment_advice
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_pick_list
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_goods_receipt
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_pallet_label
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_bin_label
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_invoice_totals
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_shipping_label
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_packing_list
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    CLASS-METHODS form_letterhead
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    "! The paper a letter is printed on: a PDF of one page, made here
    CLASS-METHODS letterhead_paper
      RETURNING
        VALUE(result) TYPE xstring.

ENDCLASS.


CLASS /z2ui5/cl_pdf_samples IMPLEMENTATION.

  METHOD list.

    result = VALUE #(
        ( id = cs_id-delivery
          title = `Delivery note`
          group = cs_group-sales
          info = `Flow: texts and a table follow each other down the page` )
        ( id = cs_id-delivery_canvas
          title = `Delivery note, drawn`
          group = cs_group-sales
          info = `Canvas: the same note with every element at its position` )
        ( id = cs_id-quotation
          title = `Quotation`
          group = cs_group-sales
          info = `Flow: prices and values of the items, the total, validity and terms` )
        ( id = cs_id-order_confirm
          title = `Order confirmation`
          group = cs_group-sales
          info = `Canvas: sold-to and ship-to, the dates of delivery, totals below the table` )
        ( id = cs_id-invoice
          title = `Invoice`
          group = cs_group-sales
          info = `Canvas: a logo, a table of amounts, and totals that follow where it ends` )
        ( id = cs_id-invoice_totals
          title = `Invoice with totals`
          group = cs_group-sales
          info = `Flow: subtotals per order, a total, header and footer areas, formats - e-invoice ready` )
        ( id = cs_id-dunning
          title = `Dunning letter`
          group = cs_group-finance
          info = `Flow: the overdue items with their days in arrears, fees and the amount due` )
        ( id = cs_id-statement
          title = `Statement of account`
          group = cs_group-finance
          info = `Canvas: the postings of a period between the opening and the closing balance` )
        ( id = cs_id-payment_advice
          title = `Payment advice`
          group = cs_group-finance
          info = `Flow: the invoices a payment settles, cash discount, the barcode of the payment` )
        ( id = cs_id-pick_list
          title = `Pick list`
          group = cs_group-logistics
          info = `Canvas: bins in the order of the way, barcodes of the list and the delivery` )
        ( id = cs_id-goods_receipt
          title = `Goods receipt and put-away`
          group = cs_group-logistics
          info = `Flow: a barcode in the flow, handling units and their destination bins` )
        ( id = cs_id-pallet_label
          title = `Pallet label (SSCC)`
          group = cs_group-logistics
          info = `Canvas: A5, sender and ship-to, GS1-128 barcodes of the SSCC and the content` )
        ( id = cs_id-bin_label
          title = `Storage bin label`
          group = cs_group-logistics
          info = `Canvas: A5 landscape, the bin large and as a barcode to scan` )
        ( id = cs_id-shipping_label
          title = `Parcel label`
          group = cs_group-logistics
          info = `Canvas: QR code to track, Data Matrix to route, EAN-13, FRAGILE only when it is` )
        ( id = cs_id-packing_list
          title = `Packing list`
          group = cs_group-logistics
          info = `Flow: a block per package with its barcode, then all packages with the total weight` )
        ( id = cs_id-letter
          title = `Business letter`
          group = cs_group-office
          info = `Flow: an address window and paragraphs, no table` )
        ( id = cs_id-certificate
          title = `Certificate`
          group = cs_group-office
          info = `Canvas: A4 landscape, a frame, centred texts in several sizes` )
        ( id = cs_id-letterhead
          title = `Letter on letterhead`
          group = cs_group-office
          info = `Flow: a PDF as the paper, bold and italic words, justified paragraphs, a COPY stamp` ) ).

  ENDMETHOD.

  METHOD class_of.

    DATA li_data TYPE REF TO zabaputil_if_util_pdf_data.

    " the name of the interface from a reference typed with it: in a renamed
    " installation it is the renamed interface
    DATA lv_interface TYPE string.
    lv_interface = to_lower( zabaputil_cl_util_pdf_context=>rtti_get_ref_type_name( li_data ) ).
    result = |CLASS { name } DEFINITION\n  PUBLIC\n  FINAL\n  CREATE PUBLIC.\n\n| &&
             |  PUBLIC SECTION.\n\n| &&
             |    INTERFACES { lv_interface }.\n\n| &&
             declarations &&
             |\n  PROTECTED SECTION.\n  PRIVATE SECTION.\nENDCLASS.|.

  ENDMETHOD.

  METHOD definition.

    " the two delivery notes print the same data
    DATA lv_delivery TYPE string.
    lv_delivery =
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

      WHEN cs_id-quotation.
        result = class_of(
            name         = `zcl_quotation`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_partner,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_partner.\n| &&
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        posnr  TYPE i,\n| &&
              |        matnr  TYPE string,\n| &&
              |        arktx  TYPE string,\n| &&
              |        kwmeng TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        vrkme  TYPE string,\n| &&
              |        netpr  TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        netwr  TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    " the quotation, valid from ANGDT to BNDDT\n| &&
              |    DATA vbeln    TYPE string.\n| &&
              |    DATA angdt    TYPE d.\n| &&
              |    DATA bnddt    TYPE d.\n| &&
              |    DATA kunnr    TYPE string.\n| &&
              |    DATA customer TYPE ty_s_partner.\n| &&
              |    DATA contact  TYPE string.\n| &&
              |    DATA t_items  TYPE ty_t_item.\n| &&
              |    DATA netwr    TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA waerk    TYPE string.\n| &&
              |    DATA terms    TYPE string.\n| &&
              |    DATA incoterm TYPE string.\n| ).

      WHEN cs_id-order_confirm.
        result = class_of(
            name         = `zcl_order_confirmation`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_partner,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_partner.\n| &&
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        posnr  TYPE i,\n| &&
              |        matnr  TYPE string,\n| &&
              |        arktx  TYPE string,\n| &&
              |        kwmeng TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        vrkme  TYPE string,\n| &&
              |        edatu  TYPE d,\n| &&
              |        netwr  TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    " the sales order, and the order of the customer it confirms\n| &&
              |    DATA vbeln   TYPE string.\n| &&
              |    DATA audat   TYPE d.\n| &&
              |    DATA bstnk   TYPE string.\n| &&
              |    DATA bstdk   TYPE d.\n| &&
              |    DATA kunnr   TYPE string.\n| &&
              |    DATA sold_to TYPE ty_s_partner.\n| &&
              |    DATA ship_to TYPE ty_s_partner.\n| &&
              |    DATA t_items TYPE ty_t_item.\n| &&
              |    DATA netwr   TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA mwsbp   TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA total   TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA waerk   TYPE string.\n| ).

      WHEN cs_id-dunning.
        result = class_of(
            name         = `zcl_dunning_letter`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_partner,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_partner.\n| &&
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        belnr TYPE string,\n| &&
              |        bldat TYPE d,\n| &&
              |        faedt TYPE d,\n| &&
              |        verzn TYPE i,\n| &&
              |        wrbtr TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    " the open items of a customer, dunned on LAUFD at level MAHNS\n| &&
              |    DATA kunnr     TYPE string.\n| &&
              |    DATA customer  TYPE ty_s_partner.\n| &&
              |    DATA laufd     TYPE d.\n| &&
              |    DATA mahns     TYPE i.\n| &&
              |    DATA t_items   TYPE ty_t_item.\n| &&
              |    DATA open      TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA fees      TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA total_due TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA waers     TYPE string.\n| &&
              |    DATA pay_until TYPE d.\n| &&
              |    DATA iban      TYPE string.\n| ).

      WHEN cs_id-statement.
        result = class_of(
            name         = `zcl_account_statement`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_partner,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_partner.\n| &&
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        budat  TYPE d,\n| &&
              |        belnr  TYPE string,\n| &&
              |        sgtxt  TYPE string,\n| &&
              |        debit  TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        credit TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    " the postings of the account KUNNR from DATE_FROM to DATE_TO\n| &&
              |    DATA kunnr     TYPE string.\n| &&
              |    DATA customer  TYPE ty_s_partner.\n| &&
              |    DATA date_from TYPE d.\n| &&
              |    DATA date_to   TYPE d.\n| &&
              |    DATA opening   TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA closing   TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA waers     TYPE string.\n| &&
              |    DATA t_items   TYPE ty_t_item.\n| ).

      WHEN cs_id-payment_advice.
        result = class_of(
            name         = `zcl_payment_advice`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_partner,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_partner.\n| &&
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        xblnr TYPE string,\n| &&
              |        bldat TYPE d,\n| &&
              |        wrbtr TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        wskto TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        net   TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    " the payment VBLNR of the payment run of LAUFD, to a vendor\n| &&
              |    DATA vblnr   TYPE string.\n| &&
              |    DATA laufd   TYPE d.\n| &&
              |    DATA lifnr   TYPE string.\n| &&
              |    DATA vendor  TYPE ty_s_partner.\n| &&
              |    DATA iban    TYPE string.\n| &&
              |    DATA bic     TYPE string.\n| &&
              |    DATA t_items TYPE ty_t_item.\n| &&
              |    DATA total   TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA waers   TYPE string.\n| ).

      WHEN cs_id-pick_list.
        result = class_of(
            name         = `zcl_pick_list`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        pos      TYPE i,\n| &&
              |        bin      TYPE string,\n| &&
              |        matnr    TYPE string,\n| &&
              |        maktx    TYPE string,\n| &&
              |        batch    TYPE string,\n| &&
              |        quantity TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        unit     TYPE string,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    " the rows in the order of the way through the warehouse\n| &&
              |    DATA pick_list TYPE string.\n| &&
              |    DATA warehouse TYPE string.\n| &&
              |    DATA delivery  TYPE string.\n| &&
              |    DATA ship_to   TYPE string.\n| &&
              |    DATA route     TYPE string.\n| &&
              |    DATA gate      TYPE string.\n| &&
              |    DATA pick_date TYPE d.\n| &&
              |    DATA t_items   TYPE ty_t_item.\n| ).

      WHEN cs_id-goods_receipt.
        result = class_of(
            name         = `zcl_goods_receipt`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        pos      TYPE i,\n| &&
              |        matnr    TYPE string,\n| &&
              |        maktx    TYPE string,\n| &&
              |        quantity TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        unit     TYPE string,\n| &&
              |        batch    TYPE string,\n| &&
              |        hu       TYPE string,\n| &&
              |        to_bin   TYPE string,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    DATA receipt         TYPE string.\n| &&
              |    DATA purchase_order  TYPE string.\n| &&
              |    DATA vendor          TYPE string.\n| &&
              |    DATA vendor_delivery TYPE string.\n| &&
              |    DATA received_on     TYPE d.\n| &&
              |    DATA plant           TYPE string.\n| &&
              |    DATA t_items         TYPE ty_t_item.\n| ).

      WHEN cs_id-pallet_label.
        result = class_of(
            name         = `zcl_pallet_label`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_party,\n| &&
              |        name   TYPE string,\n| &&
              |        street TYPE string,\n| &&
              |        city   TYPE string,\n| &&
              |      END OF ty_s_party.\n\n| &&
              |    " the serial shipping container code: 18 digits of GS1\n| &&
              |    DATA sscc           TYPE n LENGTH 18.\n| &&
              |    DATA gtin           TYPE n LENGTH 14.\n| &&
              |    DATA count          TYPE i.\n| &&
              |    DATA batch          TYPE string.\n| &&
              |    " YYMMDD, as GS1 writes a date\n| &&
              |    DATA best_before    TYPE n LENGTH 6.\n| &&
              |    DATA content        TYPE string.\n| &&
              |    DATA gross_weight   TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA delivery       TYPE string.\n| &&
              |    DATA purchase_order TYPE string.\n| &&
              |    DATA sender         TYPE ty_s_party.\n| &&
              |    DATA ship_to        TYPE ty_s_party.\n| ).

      WHEN cs_id-bin_label.
        result = class_of(
            name         = `zcl_bin_label`
            declarations =
              |    DATA warehouse    TYPE string.\n| &&
              |    DATA storage_type TYPE string.\n| &&
              |    DATA bin          TYPE string.\n| &&
              |    DATA aisle        TYPE string.\n| &&
              |    DATA level        TYPE string.\n| &&
              |    DATA section      TYPE string.\n| &&
              |    DATA bin_type     TYPE string.\n| &&
              |    DATA max_weight   TYPE i.\n| ).

      WHEN cs_id-invoice_totals.
        result = class_of(
            name         = `zcl_invoice_totals`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_partner,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_partner.\n| &&
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_item,\n| &&
              |        aubel TYPE string,\n| &&
              |        posnr TYPE i,\n| &&
              |        arktx TYPE string,\n| &&
              |        fkimg TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        vrkme TYPE string,\n| &&
              |        netwr TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |      END OF ty_s_item.\n| &&
              |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH DEFAULT KEY.\n\n| &&
              |    " billing document VBELN of FKDAT; the items grouped by order\n| &&
              |    DATA vbeln    TYPE string.\n| &&
              |    DATA fkdat    TYPE d.\n| &&
              |    DATA zfbdt    TYPE d.\n| &&
              |    DATA kunrg    TYPE string.\n| &&
              |    DATA payer    TYPE ty_s_partner.\n| &&
              |    DATA t_items  TYPE ty_t_item.\n| &&
              |    DATA netwr    TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA mwsbk    TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA gross    TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA waerk    TYPE string.\n| &&
              |    " printed only when the customer has a discount\n| &&
              |    DATA discount TYPE string.\n| ).

      WHEN cs_id-shipping_label.
        result = class_of(
            name         = `zcl_parcel_label`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_party,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |        country  TYPE string,\n| &&
              |      END OF ty_s_party.\n\n| &&
              |    DATA tracking_no  TYPE string.\n| &&
              |    DATA tracking_url TYPE string.\n| &&
              |    " the sort code of the parcel centre, as its Data Matrix\n| &&
              |    DATA routing      TYPE string.\n| &&
              |    DATA sender       TYPE ty_s_party.\n| &&
              |    DATA ship_to      TYPE ty_s_party.\n| &&
              |    DATA weight       TYPE p LENGTH 8 DECIMALS 2.\n| &&
              |    DATA parcel_no    TYPE i.\n| &&
              |    DATA parcels      TYPE i.\n| &&
              |    DATA delivery     TYPE string.\n| &&
              |    " the EAN of the article, without its check digit\n| &&
              |    DATA ean          TYPE n LENGTH 12.\n| &&
              |    " filled when the content breaks\n| &&
              |    DATA fragile      TYPE string.\n| ).

      WHEN cs_id-packing_list.
        result = class_of(
            name         = `zcl_packing_list`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_package,\n| &&
              |        exidv   TYPE string,\n| &&
              |        vhilm   TYPE string,\n| &&
              |        content TYPE string,\n| &&
              |        brgew   TYPE p LENGTH 8 DECIMALS 2,\n| &&
              |        dimensions TYPE string,\n| &&
              |      END OF ty_s_package.\n| &&
              |    TYPES ty_t_package TYPE STANDARD TABLE OF ty_s_package WITH DEFAULT KEY.\n\n| &&
              |    " the packages of delivery VBELN, each a handling unit EXIDV\n| &&
              |    DATA vbeln      TYPE string.\n| &&
              |    DATA lfdat      TYPE d.\n| &&
              |    DATA ship_to    TYPE string.\n| &&
              |    DATA t_packages TYPE ty_t_package.\n| ).

      WHEN cs_id-letterhead.
        result = class_of(
            name         = `zcl_letter_on_paper`
            declarations =
              |    TYPES:\n| &&
              |      BEGIN OF ty_s_recipient,\n| &&
              |        name     TYPE string,\n| &&
              |        street   TYPE string,\n| &&
              |        postcode TYPE string,\n| &&
              |        city     TYPE string,\n| &&
              |      END OF ty_s_recipient.\n\n| &&
              |    DATA recipient   TYPE ty_s_recipient.\n| &&
              |    DATA letter_date TYPE d.\n| &&
              |    DATA subject     TYPE string.\n| &&
              |    DATA salutation  TYPE string.\n| &&
              |    DATA contract    TYPE string.\n| &&
              |    DATA signature   TYPE string.\n| &&
              |    " filled for the copy that stays in the file\n| &&
              |    DATA copy        TYPE string.\n| ).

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
      WHEN cs_id-quotation.
        result = form_quotation( ).
      WHEN cs_id-order_confirm.
        result = form_order_confirmation( ).
      WHEN cs_id-dunning.
        result = form_dunning( ).
      WHEN cs_id-statement.
        result = form_statement( ).
      WHEN cs_id-payment_advice.
        result = form_payment_advice( ).
      WHEN cs_id-pick_list.
        result = form_pick_list( ).
      WHEN cs_id-goods_receipt.
        result = form_goods_receipt( ).
      WHEN cs_id-pallet_label.
        result = form_pallet_label( ).
      WHEN cs_id-bin_label.
        result = form_bin_label( ).
      WHEN cs_id-invoice_totals.
        result = form_invoice_totals( ).
      WHEN cs_id-shipping_label.
        result = form_shipping_label( ).
      WHEN cs_id-packing_list.
        result = form_packing_list( ).
      WHEN cs_id-letterhead.
        result = form_letterhead( ).
      WHEN OTHERS.
        result = form_delivery( ).
    ENDCASE.

  ENDMETHOD.

  METHOD form_delivery.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.
    result-title = `Delivery note`.
    result-header = `Delivery note {VBELN}`.
    result-footer = `Page {page} of {pages}`.

    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Address window`
          fixed = abap_true
          x = 20
          y = 45
          w = 85
          h = 40
          color = `BBBBBB` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          fixed = abap_true
          x = 24
          y = 50
          w = 77
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender`
          fixed = abap_true
          every_page = abap_true
          x = 120
          y = 20
          w = 70
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          color = `003366`
          text = `ACME Corporation` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer
          name = `Below the address`
          h = 63 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Delivery note {VBELN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 3 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Introduction`
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Dear {NAME}, we deliver the following items of your order {BSTNK} from {BSTDK}.` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `POSNR` title = `Item` width = 15 align = `R` )
                         ( name = `MATNR` title = `Material` width = 35 align = `L` )
                         ( name = `ARKTX` title = `Description` width = 0 align = `L` )
                         ( name = `LFIMG` title = `Quantity` width = 25 align = `R` )
                         ( name = `MEINS` title = `Unit` width = 15 align = `L` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Closing`
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Thank you for your order.` ) ).

  ENDMETHOD.

  METHOD form_delivery_canvas.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Delivery note`.
    result-footer = `Page {page} of {pages}`.
    result-absolute = abap_true.

    " the rule and the closing line stand below the table: they follow it
    " to wherever its rows end
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender`
          every_page = abap_true
          x = 120
          y = 12
          w = 70
          h = 6
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          color = `003366`
          text = `ACME Corporation` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Address window`
          x = 20
          y = 45
          w = 85
          h = 40
          color = `BBBBBB` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          x = 24
          y = 50
          w = 77
          h = 16
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          x = 20
          y = 95
          w = 170
          h = 8
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Delivery note {VBELN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Introduction`
          x = 20
          y = 106
          w = 170
          h = 6
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Dear {NAME}, we deliver the following items of your order {BSTNK} from {BSTDK}.` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          x = 20
          y = 116
          w = 170
          h = 30
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `POSNR` title = `Item` width = 15 align = `R` )
                         ( name = `MATNR` title = `Material` width = 35 align = `L` )
                         ( name = `ARKTX` title = `Description` width = 0 align = `L` )
                         ( name = `LFIMG` title = `Quantity` width = 25 align = `R` )
                         ( name = `MEINS` title = `Unit` width = 15 align = `L` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Rule`
          x = 20
          y = 152
          w = 170 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Closing`
          x = 20
          y = 156
          w = 170
          h = 6
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Thank you for your order.` ) ).

  ENDMETHOD.

  METHOD form_invoice.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Invoice`.
    result-footer = `Invoice {INVOICE_NO} - page {page} of {pages}`.
    result-absolute = abap_true.
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.

    " the totals and the payment line stand below the table and follow it
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          every_page = abap_true
          x = 20
          y = 10
          w = 20
          h = 20
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender`
          every_page = abap_true
          x = 120
          y = 12
          w = 70
          h = 6
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          color = `003366`
          text = `ACME Corporation` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          x = 24
          y = 50
          w = 77
          h = 16
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Dates box`
          x = 125
          y = 45
          w = 65
          h = 22
          color = `BBBBBB`
          fill = `F2F2F2` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Dates`
          x = 128
          y = 48
          w = 59
          h = 16
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Invoice no. \{INVOICE_NO\}\nDate \{INVOICE_DATE\}\nDue \{DUE_DATE\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          x = 20
          y = 95
          w = 170
          h = 8
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Invoice {INVOICE_NO}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          x = 20
          y = 108
          w = 170
          h = 30
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `POS` title = `Pos` width = 12 align = `R` )
                         ( name = `TEXT` title = `Description` width = 0 align = `L` )
                         ( name = `QUANTITY` title = `Quantity` width = 24 align = `R` )
                         ( name = `PRICE` title = `Price` width = 26 align = `R` )
                         ( name = `AMOUNT` title = `Amount` width = 28 align = `R` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Net`
          x = 110
          y = 142
          w = 80
          h = 5
          font = `Helvetica`
          size = 10
          align = `R`
          text = `Net {NET} {CURRENCY}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Tax`
          x = 110
          y = 148
          w = 80
          h = 5
          font = `Helvetica`
          size = 10
          align = `R`
          text = `VAT {TAX} {CURRENCY}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Total rule`
          x = 130
          y = 154
          w = 60 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Total`
          x = 110
          y = 156
          w = 80
          h = 6
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          text = `Total {GROSS} {CURRENCY}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Payment`
          x = 20
          y = 170
          w = 170
          h = 10
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Please transfer the total by {DUE_DATE} to our account {IBAN}.` ) ).

  ENDMETHOD.

  METHOD form_letter.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Letter`.
    result-margin_left = 25.
    result-footer = `Page {page} of {pages}`.

    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender line`
          fixed = abap_true
          x = 25
          y = 45
          w = 80
          font = `Helvetica`
          size = 7
          align = `L`
          color = `666666`
          text = `{SENDER_LINE}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          fixed = abap_true
          x = 25
          y = 50
          w = 80
          font = `Helvetica`
          size = 11
          align = `L`
          text = |\{RECIPIENT-NAME\}\n\{RECIPIENT-STREET\}\n\{RECIPIENT-POSTCODE\} \{RECIPIENT-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer
          name = `Below the address`
          h = 75 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Place and date`
          font = `Helvetica`
          size = 11
          align = `R`
          text = `{PLACE}, {LETTER_DATE}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 8 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Subject`
          font = `Helvetica-Bold`
          size = 12
          align = `L`
          text = `{SUBJECT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 6 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Salutation`
          font = `Helvetica`
          size = 11
          align = `L`
          text = `{SALUTATION}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 3 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Text`
          font = `Helvetica`
          size = 11
          align = `L`
          text = `{TEXT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 8 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Closing`
          font = `Helvetica`
          size = 11
          align = `L`
          text = `Kind regards` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 14 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Signature`
          font = `Helvetica`
          size = 11
          align = `L`
          text = `{SIGNATURE}` ) ).

  ENDMETHOD.

  METHOD form_certificate.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Certificate`.
    result-orientation = `L`.
    result-margin_left = 15.
    result-margin_top = 15.
    result-margin_right = 15.
    result-margin_bottom = 15.
    result-absolute = abap_true.

    " A4 landscape is 297 x 210 mm
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Frame`
          x = 12
          y = 12
          w = 273
          h = 186
          color = `003366`
          size = 2 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Inner frame`
          x = 15
          y = 15
          w = 267
          h = 180
          color = `003366` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Title`
          x = 20
          y = 38
          w = 257
          h = 14
          font = `Helvetica-Bold`
          size = 32
          align = `C`
          color = `003366`
          text = `CERTIFICATE` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Certifies`
          x = 20
          y = 66
          w = 257
          h = 6
          font = `Helvetica`
          size = 12
          align = `C`
          text = `This certifies that` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Participant`
          x = 20
          y = 78
          w = 257
          h = 12
          font = `Times-Bold`
          size = 26
          align = `C`
          text = `{PARTICIPANT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Name rule`
          x = 88
          y = 94
          w = 121
          color = `003366` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Completed`
          x = 20
          y = 102
          w = 257
          h = 6
          font = `Helvetica`
          size = 12
          align = `C`
          text = `has successfully completed the course` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Course`
          x = 20
          y = 113
          w = 257
          h = 9
          font = `Helvetica-Bold`
          size = 18
          align = `C`
          text = `{COURSE}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Hours and date`
          x = 20
          y = 128
          w = 257
          h = 6
          font = `Helvetica`
          size = 11
          align = `C`
          text = `{HOURS} hours, {COURSE_DATE}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Signature rule`
          x = 40
          y = 170
          w = 80 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Issuer`
          x = 40
          y = 172
          w = 80
          h = 5
          font = `Helvetica`
          size = 10
          align = `C`
          text = `{ISSUER}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Number`
          x = 197
          y = 172
          w = 60
          h = 5
          font = `Helvetica`
          size = 9
          align = `R`
          color = `666666`
          text = `No. {CERTIFICATE_NO}` ) ).

  ENDMETHOD.

  METHOD form_quotation.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.
    result-title = `Quotation`.
    result-footer = `Quotation {VBELN} - page {page} of {pages}`.

    " a flow: the items take as many pages as they need, the total and the
    " terms follow where they end
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          fixed = abap_true
          every_page = abap_true
          x = 172
          y = 10
          w = 18
          h = 18
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender line`
          fixed = abap_true
          x = 20
          y = 45
          w = 85
          font = `Helvetica`
          size = 7
          align = `L`
          color = `666666`
          text = `ACME Corporation - Main Street 1 - 12345 Springfield` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          fixed = abap_true
          x = 20
          y = 50
          w = 85
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Data`
          fixed = abap_true
          x = 125
          y = 50
          w = 65
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Quotation \{VBELN\}\nCustomer \{KUNNR\}\nDate \{ANGDT\}\nValid until \{BNDDT\}\nContact \{CONTACT\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer
          name = `Below the address`
          h = 63 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Quotation {VBELN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 3 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Introduction`
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Thank you for your inquiry. We are pleased to offer you the following items.` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `POSNR` title = `Item` width = 12 align = `R` )
                         ( name = `MATNR` title = `Material` width = 28 align = `L` )
                         ( name = `ARKTX` title = `Description` width = 0 align = `L` )
                         ( name = `KWMENG` title = `Quantity` width = 20 align = `R` )
                         ( name = `VRKME` title = `Unit` width = 12 align = `L` )
                         ( name = `NETPR` title = `Price` width = 22 align = `R` )
                         ( name = `NETWR` title = `Value` width = 24 align = `R` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Total`
          font = `Helvetica-Bold`
          size = 11
          align = `R`
          text = `Total net value {NETWR} {WAERK}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 6 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Terms`
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Prices plus VAT. Terms of payment: \{TERMS\}. Incoterms: \{INCOTERM\}.\n| &&
                 |This quotation is valid until \{BNDDT\}.| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 8 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Closing`
          font = `Helvetica`
          size = 10
          align = `L`
          text = |We look forward to your order.\n\nKind regards\n\{CONTACT\}| ) ).

  ENDMETHOD.

  METHOD form_order_confirmation.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Order confirmation`.
    result-footer = `Order {VBELN} - page {page} of {pages}`.
    result-absolute = abap_true.
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.

    " sold-to and ship-to side by side, the barcode of the order for the
    " goods receipt of the customer; the totals follow the table
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          every_page = abap_true
          x = 20
          y = 10
          w = 18
          h = 18
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender`
          every_page = abap_true
          x = 120
          y = 12
          w = 70
          h = 6
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          color = `003366`
          text = `ACME Corporation` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sold-to`
          x = 20
          y = 40
          w = 80
          h = 22
          font = `Helvetica`
          size = 10
          align = `L`
          text = |Sold-to\n\{SOLD_TO-NAME\}\n\{SOLD_TO-STREET\}\n\{SOLD_TO-POSTCODE\} \{SOLD_TO-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Ship-to`
          x = 110
          y = 40
          w = 80
          h = 22
          font = `Helvetica`
          size = 10
          align = `L`
          text = |Ship-to\n\{SHIP_TO-NAME\}\n\{SHIP_TO-STREET\}\n\{SHIP_TO-POSTCODE\} \{SHIP_TO-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          x = 20
          y = 72
          w = 110
          h = 8
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Order confirmation {VBELN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Order barcode`
          x = 140
          y = 68
          w = 50
          h = 14
          font = `Helvetica`
          size = 7
          text = `{VBELN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Data box`
          x = 20
          y = 86
          w = 170
          h = 12
          color = `BBBBBB`
          fill = `F2F2F2` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Data`
          x = 24
          y = 88
          w = 162
          h = 8
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Order date \{AUDAT\}    Customer \{KUNNR\}    Your order \{BSTNK\} of \{BSTDK\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          x = 20
          y = 104
          w = 170
          h = '32.5'
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `POSNR` title = `Item` width = 12 align = `R` )
                         ( name = `MATNR` title = `Material` width = 26 align = `L` )
                         ( name = `ARKTX` title = `Description` width = 0 align = `L` )
                         ( name = `KWMENG` title = `Quantity` width = 20 align = `R` )
                         ( name = `VRKME` title = `Unit` width = 12 align = `L` )
                         ( name = `EDATU` title = `Delivery` width = 22 align = `L` )
                         ( name = `NETWR` title = `Value` width = 24 align = `R` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Net`
          x = 110
          y = 141
          w = 80
          h = 5
          font = `Helvetica`
          size = 10
          align = `R`
          text = `Net value {NETWR} {WAERK}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Tax`
          x = 110
          y = 147
          w = 80
          h = 5
          font = `Helvetica`
          size = 10
          align = `R`
          text = `VAT {MWSBP} {WAERK}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Total rule`
          x = 130
          y = 153
          w = 60 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Total`
          x = 110
          y = 155
          w = 80
          h = 6
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          text = `Total {TOTAL} {WAERK}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Thanks`
          x = 20
          y = 168
          w = 170
          h = 10
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Thank you for your order. We deliver on the dates above.` ) ).

  ENDMETHOD.

  METHOD form_dunning.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.
    result-title = `Payment reminder`.
    result-footer = `Customer {KUNNR} - page {page} of {pages}`.

    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          fixed = abap_true
          every_page = abap_true
          x = 172
          y = 10
          w = 18
          h = 18
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender line`
          fixed = abap_true
          x = 20
          y = 45
          w = 85
          font = `Helvetica`
          size = 7
          align = `L`
          color = `666666`
          text = `ACME Corporation - Accounts receivable - 12345 Springfield` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          fixed = abap_true
          x = 20
          y = 50
          w = 85
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Data`
          fixed = abap_true
          x = 125
          y = 50
          w = 65
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Customer \{KUNNR\}\nDate \{LAUFD\}\nDunning level \{MAHNS\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer
          name = `Below the address`
          h = 63 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Payment reminder` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 3 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Introduction`
          font = `Helvetica`
          size = 10
          align = `L`
          text = |Dear \{CUSTOMER-NAME\}, according to our records the following items are overdue. | &&
                 |Perhaps your payment has crossed this letter - then please disregard it.| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Overdue items`
          source = `T_ITEMS`
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `BELNR` title = `Document` width = 30 align = `L` )
                         ( name = `BLDAT` title = `Document date` width = 30 align = `L` )
                         ( name = `FAEDT` title = `Due on` width = 30 align = `L` )
                         ( name = `VERZN` title = `Days overdue` width = 0 align = `R` )
                         ( name = `WRBTR` title = `Amount` width = 30 align = `R` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Open`
          font = `Helvetica`
          size = 10
          align = `R`
          text = `Overdue {OPEN} {WAERS}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Fees`
          font = `Helvetica`
          size = 10
          align = `R`
          text = `Dunning charges {FEES} {WAERS}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Total due`
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          text = `Amount due {TOTAL_DUE} {WAERS}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 6 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Payment`
          font = `Helvetica`
          size = 10
          align = `L`
          text = `Please transfer the amount due by {PAY_UNTIL} to our account {IBAN}, stating your customer number.` ) ).

  ENDMETHOD.

  METHOD form_statement.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Statement of account`.
    result-footer = `Account {KUNNR} - page {page} of {pages}`.
    result-absolute = abap_true.
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.

    " the opening balance above the postings, the closing one follows them
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          every_page = abap_true
          x = 20
          y = 10
          w = 18
          h = 18
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender`
          every_page = abap_true
          x = 120
          y = 12
          w = 70
          h = 6
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          color = `003366`
          text = `ACME Corporation` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          x = 20
          y = 45
          w = 85
          h = 16
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Account box`
          x = 125
          y = 42
          w = 65
          h = 22
          color = `BBBBBB`
          fill = `F2F2F2` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Account`
          x = 128
          y = 45
          w = 59
          h = 16
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Account \{KUNNR\}\nFrom \{DATE_FROM\}\nTo \{DATE_TO\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          x = 20
          y = 80
          w = 170
          h = 8
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Statement of account` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Opening balance`
          x = 20
          y = 92
          w = 170
          h = 5
          font = `Helvetica`
          size = 10
          align = `R`
          text = `Opening balance {DATE_FROM}: {OPENING} {WAERS}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Postings`
          source = `T_ITEMS`
          x = 20
          y = 100
          w = 170
          h = '32.5'
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `BUDAT` title = `Posted` width = 24 align = `L` )
                         ( name = `BELNR` title = `Document` width = 28 align = `L` )
                         ( name = `SGTXT` title = `Text` width = 0 align = `L` )
                         ( name = `DEBIT` title = `Debit` width = 28 align = `R` )
                         ( name = `CREDIT` title = `Credit` width = 28 align = `R` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Balance rule`
          x = 130
          y = 137
          w = 60 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Closing balance`
          x = 20
          y = 139
          w = 170
          h = 6
          font = `Helvetica-Bold`
          size = 11
          align = `R`
          text = `Closing balance {DATE_TO}: {CLOSING} {WAERS}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Note`
          x = 20
          y = 152
          w = 170
          h = 10
          font = `Helvetica`
          size = 9
          align = `L`
          color = `666666`
          text = `Please check this statement. If we do not hear from you within 30 days, we take it as confirmed.` ) ).

  ENDMETHOD.

  METHOD form_payment_advice.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.
    result-title = `Payment advice`.
    result-footer = `Payment {VBLNR} - page {page} of {pages}`.

    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          fixed = abap_true
          every_page = abap_true
          x = 172
          y = 10
          w = 18
          h = 18
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender line`
          fixed = abap_true
          x = 20
          y = 45
          w = 85
          font = `Helvetica`
          size = 7
          align = `L`
          color = `666666`
          text = `ACME Corporation - Accounts payable - 12345 Springfield` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          fixed = abap_true
          x = 20
          y = 50
          w = 85
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{VENDOR-NAME\}\n\{VENDOR-STREET\}\n\{VENDOR-POSTCODE\} \{VENDOR-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Data`
          fixed = abap_true
          x = 125
          y = 50
          w = 65
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Payment \{VBLNR\}\nPayment date \{LAUFD\}\nYour vendor number \{LIFNR\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer
          name = `Below the address`
          h = 63 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Payment advice` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 2 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Payment barcode`
          h = 12
          font = `Helvetica`
          size = 7
          text = `{VBLNR}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Introduction`
          font = `Helvetica`
          size = 10
          align = `L`
          text = `We have transferred {TOTAL} {WAERS} to your account {IBAN} ({BIC}). It settles the following invoices.` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Invoices`
          source = `T_ITEMS`
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `XBLNR` title = `Your invoice` width = 0 align = `L` )
                         ( name = `BLDAT` title = `Invoice date` width = 30 align = `L` )
                         ( name = `WRBTR` title = `Gross amount` width = 32 align = `R` )
                         ( name = `WSKTO` title = `Cash discount` width = 32 align = `R` )
                         ( name = `NET` title = `Paid` width = 32 align = `R` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Total`
          font = `Helvetica-Bold`
          size = 11
          align = `R`
          text = `Total paid {TOTAL} {WAERS}` ) ).

  ENDMETHOD.

  METHOD form_pick_list.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Pick list`.
    result-footer = `Pick list {PICK_LIST} - page {page} of {pages}`.
    result-absolute = abap_true.
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.

    " the barcode of the list starts the picking on the scanner, the one of
    " the delivery closes it at the gate; the bins come first in the table,
    " in the order of the way. The table is as high as the canvas draws it,
    " and what stands below it follows where its rows end
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          every_page = abap_true
          x = 20
          y = 12
          w = 16
          h = 16
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          x = 40
          y = 13
          w = 80
          h = 8
          font = `Helvetica-Bold`
          size = 18
          align = `L`
          text = `Pick list` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Warehouse`
          x = 40
          y = 22
          w = 80
          h = 5
          font = `Helvetica`
          size = 10
          align = `L`
          color = `666666`
          text = `Warehouse {WAREHOUSE}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Pick list barcode`
          x = 130
          y = 12
          w = 60
          h = 16
          font = `Helvetica`
          size = 8
          text = `{PICK_LIST}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Info box`
          x = 20
          y = 34
          w = 170
          h = 24
          color = `BBBBBB`
          fill = `F2F2F2` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Delivery`
          x = 24
          y = 37
          w = 70
          h = 18
          font = `Helvetica`
          size = 10
          align = `L`
          text = |Delivery \{DELIVERY\}\nShip-to \{SHIP_TO\}\nPick date \{PICK_DATE\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Route and gate`
          x = 96
          y = 37
          w = 44
          h = 12
          font = `Helvetica-Bold`
          size = 10
          align = `L`
          text = |Route \{ROUTE\}\nGate \{GATE\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Delivery barcode`
          x = 142
          y = 37
          w = 44
          h = 17
          font = `Helvetica`
          size = 7
          text = `{DELIVERY}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          x = 20
          y = 64
          w = 170
          h = '32.5'
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `POS` title = `Pos` width = 10 align = `R` )
                         ( name = `BIN` title = `Bin` width = 28 align = `L` )
                         ( name = `MATNR` title = `Material` width = 28 align = `L` )
                         ( name = `MAKTX` title = `Description` width = 0 align = `L` )
                         ( name = `BATCH` title = `Batch` width = 22 align = `L` )
                         ( name = `QUANTITY` title = `Quantity` width = 20 align = `R` )
                         ( name = `UNIT` title = `Unit` width = 12 align = `L` ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `How to pick`
          x = 20
          y = 101
          w = 170
          h = 10
          font = `Helvetica`
          size = 9
          align = `L`
          color = `666666`
          text = |Scan the bin, then the material: the rows follow the way through the warehouse. | &&
                 |Scan the delivery at the gate when the last one is picked.| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Picked by line`
          x = 20
          y = 128
          w = 70 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Picked by`
          x = 20
          y = 130
          w = 70
          h = 5
          font = `Helvetica`
          size = 8
          align = `L`
          text = `Picked by, date` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Checked line`
          x = 120
          y = 128
          w = 70 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Checked`
          x = 120
          y = 130
          w = 70
          h = 5
          font = `Helvetica`
          size = 8
          align = `L`
          text = `Checked at gate {GATE}` ) ).

  ENDMETHOD.

  METHOD form_goods_receipt.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Goods receipt`.
    result-margin_top = 35.
    result-footer = `Goods receipt {RECEIPT} - page {page} of {pages}`.

    " in the flow: the barcode is where the headline ends, the table where
    " the text ends - and the logo and the sender on every page
    " the handling unit and its bin as the scanner reads them, row by row
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          fixed = abap_true
          every_page = abap_true
          x = 172
          y = 10
          w = 18
          h = 18
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender`
          fixed = abap_true
          every_page = abap_true
          x = 20
          y = 14
          w = 140
          font = `Helvetica-Bold`
          size = 11
          align = `L`
          color = `003366`
          text = `ACME Corporation - central warehouse, plant {PLANT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Goods receipt {RECEIPT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 2 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Receipt barcode`
          h = 14
          font = `Helvetica`
          size = 8
          text = `{RECEIPT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Delivered`
          font = `Helvetica`
          size = 10
          align = `L`
          text = |Purchase order \{PURCHASE_ORDER\}, delivered by \{VENDOR\} with their delivery note | &&
                 |\{VENDOR_DELIVERY\} on \{RECEIVED_ON\}.| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 5 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Put away`
          font = `Helvetica-Bold`
          size = 11
          align = `L`
          text = `Put away` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 2 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `POS` title = `Pos` width = 10 align = `R` )
                         ( name = `MATNR` title = `Material` width = 22 align = `L` )
                         ( name = `MAKTX` title = `Description` width = 0 align = `L` )
                         ( name = `QUANTITY` title = `Quantity` width = 16 align = `R` )
                         ( name = `UNIT` title = `Unit` width = 10 align = `L` )
                         ( name = `BATCH` title = `Batch` width = 18 align = `L` )
                         ( name = `HU`
                           title = `Handling unit`
                           width = 34
                           align = `L`
                           symbology = zabaputil_cl_util_pdf_barcode=>cs_type-code128
                           height = 8 )
                         ( name = `TO_BIN`
                           title = `To bin`
                           width = 26
                           align = `L`
                           symbology = zabaputil_cl_util_pdf_barcode=>cs_type-code128
                           height = 8 ) ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `How to put away`
          font = `Helvetica`
          size = 9
          align = `L`
          color = `666666`
          text = `Scan each handling unit and then the barcode of its destination bin: the bin confirms the put-away.` ) ).

  ENDMETHOD.

  METHOD form_pallet_label.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Pallet label`.
    result-format = `A5`.
    result-margin_left = 8.
    result-margin_top = 8.
    result-margin_right = 8.
    result-margin_bottom = 8.
    result-absolute = abap_true.

    " the label of a logistic unit as GS1 lays it out: the parties at the
    " top, what is on the pallet in words, the same as barcodes - the SSCC
    " lowest. A5 is 148 x 210 mm. Left and right of every barcode ten of its
    " modules stay free, or a scanner does not find where it begins
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Frame`
          x = 6
          y = 6
          w = 136
          h = 198
          size = 1 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          x = 10
          y = 10
          w = 16
          h = 16
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `From`
          x = 30
          y = 10
          w = 44
          h = 22
          font = `Helvetica`
          size = 8
          align = `L`
          text = |FROM\n\{SENDER-NAME\}\n\{SENDER-STREET\}\n\{SENDER-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `To`
          x = 78
          y = 10
          w = 60
          h = 26
          font = `Helvetica-Bold`
          size = 11
          align = `L`
          text = |TO\n\{SHIP_TO-NAME\}\n\{SHIP_TO-STREET\}\n\{SHIP_TO-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Below the parties`
          x = 6
          y = 40
          w = 136 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `SSCC`
          x = 10
          y = 44
          w = 128
          h = 14
          font = `Helvetica`
          size = 8
          align = `L`
          text = |SSCC\n\{SSCC\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Content`
          x = 10
          y = 58
          w = 128
          h = 6
          font = `Helvetica-Bold`
          size = 12
          align = `L`
          text = `{CONTENT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Data`
          x = 10
          y = 66
          w = 62
          h = 22
          font = `Helvetica`
          size = 9
          align = `L`
          text = |GTIN \{GTIN\}\nCount \{COUNT\}\nBatch \{BATCH\}\nBest before \{BEST_BEFORE\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `References`
          x = 76
          y = 66
          w = 62
          h = 22
          font = `Helvetica`
          size = 9
          align = `L`
          text = |Gross weight \{GROSS_WEIGHT\} kg\nDelivery \{DELIVERY\}\nOrder \{PURCHASE_ORDER\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Above the barcodes`
          x = 6
          y = 92
          w = 136 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Content barcode`
          x = 14
          y = 98
          w = 120
          h = 26
          font = `Helvetica`
          size = 8
          text = `(02){GTIN}(37){COUNT}(10){BATCH}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Order barcode`
          x = 14
          y = 130
          w = 90
          h = 20
          font = `Helvetica`
          size = 8
          text = `(15){BEST_BEFORE}(400){PURCHASE_ORDER}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `SSCC barcode`
          x = 22
          y = 158
          w = 104
          h = 36
          font = `Helvetica-Bold`
          size = 10
          text = `(00){SSCC}` ) ).

  ENDMETHOD.

  METHOD form_bin_label.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Storage bin label`.
    result-format = `A5`.
    result-orientation = `L`.
    result-margin_left = 8.
    result-margin_top = 8.
    result-margin_right = 8.
    result-margin_bottom = 8.
    result-absolute = abap_true.

    " A5 landscape is 210 x 148 mm: the bin as large as it is read from the
    " aisle, and as the barcode the scanner reads from arm's length
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Frame`
          x = 8
          y = 8
          w = 194
          h = 132
          size = 2 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          x = 14
          y = 14
          w = 14
          h = 14
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Warehouse`
          x = 32
          y = 17
          w = 164
          h = 6
          font = `Helvetica`
          size = 12
          align = `L`
          text = `Warehouse {WAREHOUSE} - storage type {STORAGE_TYPE}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Bin`
          x = 14
          y = 34
          w = 182
          h = 20
          font = `Helvetica-Bold`
          size = 48
          align = `C`
          text = `{BIN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Bin barcode`
          x = 35
          y = 62
          w = 140
          h = 38
          font = `Helvetica`
          size = 10
          text = `{BIN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Place`
          x = 14
          y = 108
          w = 182
          h = 6
          font = `Helvetica-Bold`
          size = 13
          align = `C`
          text = `Aisle {AISLE}    Level {LEVEL}    Section {SECTION}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Bin type`
          x = 14
          y = 118
          w = 182
          h = 5
          font = `Helvetica`
          size = 10
          align = `C`
          color = `666666`
          text = `Bin type {BIN_TYPE} - at most {MAX_WEIGHT} kg` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `How to scan`
          x = 14
          y = 128
          w = 182
          h = 5
          font = `Helvetica`
          size = 9
          align = `C`
          text = `Scan the bin before you put away or pick.` ) ).

  ENDMETHOD.

  METHOD logo.

    " the logo of abap2UI5, 160 x 160 pixels: a PNG with transparency, as
    " a form carries an image - its bytes, in the text of the form
    DATA lv_base64 TYPE string.

    lv_base64 = `iVBORw0KGgoAAAANSUhEUgAAAKAAAACgCAYAAACLz2ctAAAQAElEQVR4AexdB3wUxRr/ZpOQOzqCgBTpUkOSp88nBBUbkGDv/dmf` &&
                `KOhTUMAOiopdUeyKiM+C7akkoD5FSbBLAoggvUlRSJCECyk3b/6bbLLZm9m73N1e7sLt7+Z26jffzH47M1+ZWY3iV50e2DxkiHvp` &&
                `kBH9lmZkZi4ZNuq6JRmZ05YMy5yZPyzzzfxhWTn5GZnfCLcyPyNruwhz3cGfkSniRBryiLwoU1V21HWABZh1KooH9B44YAlw/fDh` &&
                `rvyhmSMEMU1dMizrP+IuCCtr+66ENvu8CYm/ehnLZqQ9wxi7jREbQ8TOJ6JRxNhRwvUlRh1EuOoHP2MiTqQhj8iLMlVltWcACzBB` &&
                `rIIwfxf15Yn65gg3BTgAlypAB97/AUOAnM5JyB8y8siCjKzJYjT7fE+Fu5A0toAYu5MRXSDugrBMROUQLTBihzCioaK+i4S7CzgA` &&
                `F+AE3JYMHfV34OpQ9VEHtlET4LKjRvcXI8y4JRlZH+ZnFO+ihITvOKP7idgJwrkoai4mcGEnADemad8DV0GQH+RnZI5FG6IGTQcQ` &&
                `aXQE+MuQkQcVZIy6Ujy8BRWJ3qWksacYo9MYY60c6D9HQFbhyk4XI+QMtAFtEQR5xdrDT4yZNgTaMY2CAPFgDKIrS9B2cKa9JB7e` &&
                `CEYsMdCOiNZ8ehsYG0HEXt7rarIzf1jWJ8JdgjZTI7himgBXDM3qJkaHZ/e6k7bXm+hi8eExaiLQHi3cbLRZMDPPFBw5oocIx+xP` &&
                `i0XMfz46c4Do/P/s12itGOmuJcIaig6wi7kY0XXeJomrxUs4Z+mQrJRY7ICYIsCCjMyjhGxtnsbZL6LzLxAuIRY7PZw4633A2EXe` &&
                `BFoqpuZP8jNGDQsnfKdhxQQBLjtmRNf8jKy3OWPfiAV6FsUvVQ+MJqYtQl+hz1SZoik+qglwde/MZDHi3VZRmbiSGJ0bTR0X1biI` &&
                `vkKfidFwEh8+PKoZsaglwPyM0ccVd6BfGGPTGKOmUf3AoxA5vc+Y9kB+hbsAfRmFKOooRR0BYurIF9MtMf4FY6yXjmX8L+geYMQG` &&
                `oC/Rp+hbIgoalhMFo4YA49OtE4/XBJPRudE4LUcFARYMHdG+pAN9JEa8+HRroplwexmWMmJaLih3z1uSNrx1uOEHA6/BCXDJ0ZkZ` &&
                `nCUuJV3aH0wT4mXq3QOir1lz91L0fb3LhrlAgxEgLD7yMzLvIs6+Iua8FUqY+60RgGNd0ffiGdyJZ9FQDWoQAsSUW5BRvJAYm8KI` &&
                `DnhhckM9fEai7xmbimeBZ9IQeEScAKFG41rCT4L4Ykpi3xAPJ2J1MjZMPJMfC4aOHhSxOqsriigBLh2adQzz0mIi1oXiV5T1AOvK` &&
                `Nb4IBrGRRCxiBFgwLGuUV+Ofshiyy4vkg4iSulozjX25ZOjI0ZHCJyIEmD8063Iv0SdELJniV5T3AGtGmvZhQUbWVZFA1HECFCPf` &&
                `jaTRK4zEgjcSLYrXEXIPMGKJnNGL+cMyx4cMzA8ARwmwICPzcU70BMWvGO0B9siSjMyHnUTeMQLMzxg1iTP2byeRj8N2vgfEmn0C` &&
                `nqVTNTlCgAVDR51PQuXjFNKxBzfGMRbPUoyEFznRirATIDgor8ZedwLZOMwG7AFGswqGZZ4SbgzCSoBLj848lmnau0wsYsONaBxe` &&
                `w/YAnqlYz78Tbjlh2AgQGg6vl31MB+QGITpALuYSGqyc/IyRA8PV4LAQIPaoMi/LJkYtwoVYHE509gBjrC2R9gmeeTgwDAsB7nUl` &&
                `vc4YdQsHQnEYMdADjHX/y9XktXBgGjIB6iw6Y2FfnIajcXEYzvWAGHBOE5yxXzGbPwxCIkAwHWI4nuavknh6o+2Bh5YMGzU8lNYF` &&
                `TYCwHxNMx9ti3Rc0jFAQj5dt+B5gjCUxrr0FWggWm6CIR7Djot4EEF/tIY3BYhAvF9s9wKgDZ4lvgSaCaUhQBCgEkg8QsZCGXopf` &&
                `jacHGB2XPyzr7mAaVG8CFBUdJioKefEpYMR/jagHGPFJBRmj+ta3SfUmQCL+FFHcro/il6UHWDJn7ElLpN9gvQhwyZDM04nYSIqF` &&
                `K45jA/QAG1lFI4FXHTABLh8+vDlLIDH6BQ48nvPA6wHQyPIB5+AgzYAaHzABVlS47yBiXSl+xXvAtgdY1/KDSm6zzWJKDIgA44yH` &&
                `qcfiXr89UB+GJCACJM6nUpzxoFi5WHIyNRs8kJoO6EtaU3cDoC0YEmJTAqlY85dpyT9O6sMZneUvXzy94Xug/YVnUb85z9Hgz9+n` &&
                `3s88RH2ef4xSFrxLfWfPpEP+9U9KbNsmYkiCZn7OOKmTvwr9EiBLTBrP4gam/voxYumunt2ozcjjKan9wTV1Nj8infq/9RIdMuYK` &&
                `Su7WtSbe8Lh6dKP2F59LAz+cQx3+eb4R7egdNMN44q3+KrElwBVHjzxEqFgu9Qcknu5MDyS0aE5tT82kLjdfR31eeJxSF82jvq/N` &&
                `pEPvGC+m2AF6pU0H9adej99HTTofoof9/XW86hLqOulGf9nCk87YNf6OgbMlwDKu3cgYNcQiIuAOSDyoDTVLGyQe1Cg65NrLqefD` &&
                `U6jff16gTtdHZF91wHgGkzGhZQvqcstYanvGaGra/7A6IDCqsSZJdOhtN9WJDyRw0OgRBEIMJG8oeXTaad7033YwlAS4fvhwFxG7` &&
                `hqL8GvjfOdR7xnTxoMZR+4vOphZHHUHJXTuTu0/PKMfcP3plW7cRLyuTZnSLafXgs0/V2yrN4CcSU7G7Xx8/uUJPZkQ3VNGSHJaS` &&
                `AIvK3deKIpFbtYrKgvmVrtsoLebu1UMaH4lIED8Ygh4P3aOvuzB1Gi4l5x3q9dQD1O6Mk0lzJftFx7N2gzQP6sBIZk7c8/Vi2vHq` &&
                `f3RXmPO5OUnq7zw2IrNEm2pakuIgJcDqAwtvkZaIssjSdfIHlNC6JSW2juy3/Tpceh4N+vhNOuyVGQSGoOWQv/twnlrzZtQ8fTB1` &&
                `vnmMYBxephb/ONy2R0vXrpemJ3VsT8mHVh0yVvnXXlo9ZgJtuH0abX/lDd1tuv9xWnnxtaQqD6DNUgdR04H94HXUMWITqmnKpx4p` &&
                `AS4dVnISY8wvC+0DrQEiStfLR0Cg4uodmWm4SaeOOtF1vPpSShCEj7oDcRCL9HxkKrU+7mhldtUIaC6w9sbbaN/yX81Run//xs20` &&
                `5obJVLGrUA/L/tqeMlIWHd44Rp3zh+2VNlJKgF7Og+LVw4t1YNA8a+QjBEq7hcgCdycdRpC+s54Jac3ZVTASKi5WNcIbbdr98QLy` &&
                `rFlnBH3uGB23Pv2iT7wR0ebEYw2vs3fOLpNV4EOAPx5+SlPG6GxZ5miMs3tArp7dpShj6mp7WqbOQfae8SB1u/tW6nD5hfWejpoc` &&
                `0kHnujW34NekNQUWibVgl5vGSDN7bF4wFCj87EvcbF3R51/R/s1bpXkMrYk0MYyRjNiZMGixgvQhwITkynOJWDOKkats+07yekql` &&
                `2EJoa06AyKbzTWOo3xvPU5cJY6lN5olChJNCrcUo0PGKi6jPc49S/7df1kU65nIq/6F3TiDI6mTpe77+htbdcjcVHD1ad79deQPt` &&
                `+ihHllWPw1pQNgpiBKvYtVvPI/sr3SQnLGvePQvzrFE14RZHpNX4HfMwalFZ5jrZCt+HAJkWO9Ov0RjVQtvdq3YEhBwNaqp2Z/r0` &&
                `gQFGv2M91+WWcdRtyiQ9rPprnp5CzVKqhMHWPFsff5Y23H4f7f32x5okz29racvDT9Of735UE2f1gGmxxiHsUXD6SPN6PLj5dXt/` &&
                `LlDmSe7WVZkWzgQv03yWdnUIcNXhp7TjnI4PZ6WRgOVZJ+eEWZMm1KRLJ8IU2f2+25SjlQzH1scfTT0evEuWpMe1PkG+dtq3YhX9` &&
                `+f4neh7Z366P58ui9TgYD+gey5/qBUM2zRXY9O9ZvQ7ZpS4pYjpinmXdQVeHAPe5Ki5mjCVJsYziyFKFrAwou3t2p0Ou+Wcd3Sni` &&
                `A3EtM/5B4GxleXlFBZXkL/Nxf8z9ryx7bRxjtX6LD7haovSg3TrQ1T2w0atyz186LNlfUtuDZNFhj2OCtjhLPNMMuA4BEqPTKcKX` &&
                `1qypLguDFgPrMDgwBG2Ewh3TYSDoqEZAlG0qpP3thMYA/mAcZHtgNqxltz7xHK0ZN6na1d6x4LfmNcKtjhlKPe6/0wj63F2mJYM5` &&
                `0U7U5O7bx5zV1s/375emc69XGu9EJCcaZYZbQ4D4WKB4N/9hTnTK7+rVQx+VDnvpSUqZP5cgC4MeF4QHByKEwh0MQe+Zj1BToXC3` &&
                `w8VuBGx7eladon/lfksb7riflp5whs4crJ98L6k4RKMg8DH89bmDQWl76ijqNnUSDXhvFnWfdjv5e6mg47XWgfWjNc4IYy1q+O3u` &&
                `mttN4Hhlebz7AltHysrWP44P4ySGOqq6agiwuCMfQg4fraYJcQU0AH1nPU3tLzmX3H17k7+rWUp/6vPsI3TwOacps1buLRbCVjmn` &&
                `CCIwCm574TUCwe35Kq9GxwqCXHXZWCpestTI5nNvM+qEgNePaCNG3N5PT6dB2W9TF8HQQNBsNp/yqcAU4VKMgvs3bDblqvWCcUkM` &&
                `YA2HmaC2VF1fuQ2XXTdn6CExDbfNH5qVakCqIUAibbgR6cQ9WaxVDnv5KYIONBj4nW64htqcpEbRbp2E+qAb3fn6O/D6OCj8N97z` &&
                `EIGQfRKrI9qcqK4bWRKEig0WJrC563zjvwhqLsTX1ynXgevkjBbgd7r2ctxsXZsRavxLlv5iWzbsiYzXIKPVAq+NrI0Ljy+pQ3vq` &&
                `/eQDBCuVUCBiNFG97aU2Dwh1bnv5DdyUrmJ3Ie2Y/bYyvcVRap0tlgiQLcLCxJ8J/N7vfqK1N05W1qMaAe04YYzQrY7NUMKEef5B` &&
                `J49Upu/9SS2iURYKKYHVJUCn13/d751MEAKrcMbIAyHtH299QHbiAkxveMgyOHY601IhRyvfsVNWrE7c7uzP6oTNgeZpKeZgjd99` &&
                `WC/xct1v276ybTto+4uzacWZl9K6CXdR8c9LSTWlKkdAG04fyEDMhL6B6Alhw7U+4Rjq+ei9RtDnXrphE3lWrfGJdzaidh2oj4BO` &&
                `rv8w5UIILGsQFtdr/30bLc86TxfS/v7MS/TbFeNo84NPyLLrca2Pkb/pdpxi2bbtell/f9A6lCxbIc2Gkc0tMW7ofu9tZH3oBgAQ` &&
                `/oa7HqBfz71CH13L/9hlJJFn/YYav9kDKxdIBsxx8Jf6GeGRB0uAAXNfIagX4Qa89xp1u2ciQdWHdJnb9cE8WXTAccFkNK8DdQIk` &&
                `B9d/bc+oy4UaCOPNg3qqWDL87573WR0tglEGd0zBru6HwlvHAV6dCFOAl1eYQvbekmW+ViVGiaQOBxte/Q57PBVX+8c7H9Kqf15H` &&
                `e77M1fNa/7wl+6xRNWEZJ1wmRlGVyrGmoPBgpmkmRmu4pPbtRIz6h+WAndBcXTIMKdXrwCoC5LxWZxUG2AYIcKCyzkT61idfwE3p` &&
                `ShQjEQq4evsam/KyK2Ir6AAAEABJREFUctq/aQuSfVxCqxY+caoIO5FMUruD6hRrprClg+729xkv1slrDcAgwhpnhFXTsN06cMes` &&
                `N43iAd2xDMDoHFBmZzLpCugqAmTkCAFCW7D2hkkkc8U/LiHVldCqJbU+/hhVMqkekEdhvKnKL6ugsqREFq3HJbaqa+CK0VhPsPyV` &&
                `bpS/CEY2MC1gDIyw9e7qLX8cdgL3ooV5hDW0FZYsvHPOOwRGKLLyPwsm1TSnEyDjrJ8lOSxBTBnFS5aRzFkrwDoKD6XjlRfTgHdn` &&
                `kYobRDlVWqlgNpBudSBomTbDmg9hTeiPcZc5r2V/hkq91WxgX4JYRgYDU3YPoZeWpRlxqhemdI183YhysH3EGnrtDZNJ9nLjWez+` &&
                `ZAFhPbrt+bCcL45qg3YGzWlL0oa3FnLpDkFDCqEgCKPNiON0pf/g/32gb6bucNkFtotmVGe2ckHYcKU2C3WYOxn57O7Jh3ZWJltH`.
    lv_base64 = lv_base64 &&
                `jP1bfpfmhcahx/S7qUnH9jXpEEFhczi0O4nVulduIWgjs8qO0W4ENEzPioVAfe1Nd+ianpWXXEtrxQy0ZtxEWn7KhbR5+lOEtaRR` &&
                `T4PeGXVYImhP05q5HRn97BrnFtwk1FODPnmTYFMHpb9dfmtakpAryjhFO1FMu9MyrWCk4ZZHquV9+7fWJbjiArUAF6N5/7mvErQ+` &&
                `2JCEraLYHG6udOvTL5mDNX6snZMOblsTNjx2L5iVaEHc+4X2pFjMQCX5y4kr9MAG7Aa5N23aXfM6NP3KGoQ1U48H7qTDXp1BUE/J` &&
                `8pjjPCtXm4N1/K4e3eqEEdC3MSo6GvtD2p5qT4TN0gaR3VbFkuUrUU2NKylYTnZMCzK6hN4bd6sr/PRL2vPVYmt0TdhKUEiAvLR8` &&
                `55/w+jjVtO2TMYoiNPL200ij7hSBC9xw31efppbDjrKtDeKUbc+9Sr+IKWPHnLnKvKpp2KNYBwJQp3FXk8rmDoQCmR7yyRy4Rtko` &&
                `suXRZ2TZbeMg/9zyyNME7QuICpnLd/5BEIv88fYHukxUNdqp4nX5odsNUDHjvJrWT2OcOjqNMaZLrIkS27RWVgUzptX/uplWXTKG` &&
                `dr7xLlUU7SFVZwOIS6G0tyujuZIJB/Yccu1lOpOAcIu/pxOsXTBVJtps41QZkkKOufHuB4FSQO6vxd/T2pvvqNlGgO2Uy046k1ac` &&
                `dZmuJfldTMvQCpmF1mbAnrVqRsQVgU1YZlxC9YP2BBfM1VQRag3V5TsKxkLFheKt//W8K2njlIcI1sTVRfSb3fSmmnLsTLN0oOKv` &&
                `/UXn0KCcdyjls/ep52P3EUzARLTyBzXenq/V02XRF4to5YXX0F+LvpXCKN++UxdIg1DXT5xCZu4ZWye9pXI7PRkwO1mgalaQwYmO` &&
                `ON5aExyw4wSosmIBwa0TutGy3wNTlZk7za1YW3ls9glX2OyPNcM2+zHtrps4lbgQdJvjrX68LOtvu5eWjTqH1lx3i859ggNdfsoF` &&
                `tOKcywlCXxCqtVx9wx4bTh/LnPrCa9D8jAQBEnOUADH9GmIHa2N3CbmUNc4cbqrQNCAPThiQqZrsRsCiLxfRHiGwRflAXEVhkb6x` &&
                `227UscKBig1aHHCfcJVFalN4a9lAwnbtkzEugcBsuDxMECDnjhIghWDu3em6K8juknU4iEb10KFD3nDn/RSIAr7ws4W06vKxPssC` &&
                `O3wilCbWxvLTIFTLkkjhVd96OCeXxh22goYEHk6G3EGZJ8mi9WNlsVm82eCB0nQjEtJ/w2++exQnBRiL9C2PzSQYQhTO/x8ZazCY` &&
                `gWE9uv2l12nVZdfTpqkPUzBTthkPp/wqRiuhdUuyY/ScwidYuIy4S2NEge3rC7YWUc6zSi7Pg7k9bNXAiWJvA0767AhV3NuvEDaL` &&
                `i6IE7UOZYo0oGwFRRrVOqizZV6NlgShk07TH9AN8wIXCDAzr0R2vvUV20xzgN7Qzc8JoByxuYIyw6b5HqT4MTUO3g8TyTzAh3Nkp` &&
                `mIj25H0n/uW/Fkf+TedEez31oH7SZwfBMSeIN9nIjW2Oe7//2QjWubslVjHIAJnd7uzPadtzs2i94DpxShROKACnGlsPCK3xdbpO` &&
                `VzA2aBNGcjA421+eQ4ULvqBAN6r7Qm2AGAYuOAL17vp4AanWZXbVg7OEYNazeq08m1hEyBL+EgS/+YHHhTxxLkHuhmlWli9W4yqE` &&
                `jBRHktQXf1iUY9bBTkHsW8FB5v3feaW+YMKaXyPOisIKUQIMnCHe0vqMPlA5rRMCW2gK9v36G0F1te2F12jD7dP0aRNv/6rLx0lq` &&
                `i0ehB1xCTIVlTMerLyEoAQa8+yqlfPoeYZtrl/HXE3buYY0N+SyMWFEm4k7QnmBCSH6yT5ixKV6ylFZfO55U6zlzdZhiYMlhvOVg` &&
                `EDbd+wjtfP0dgkC4sY1o5rbX1w+jBVj64ERWGHZg5yGMH/rOerrq1K9Lz6eWQ48kGHCoYKvW0qr84YrnRKWCCeEBE2CoFUOeBq0H` &&
                `pkeMaCWmoy3AgUIN9atY28BsCMxHqPU11vLY+9F7xnTCvuMB78+mno9M1U9khWmb+7Be9W62W2EAW29A9SwguOBSwYQ4PwVb8QKD` &&
                `gBHNfLQFOFCs94xRz1rmQAnDbtBfW1sdO5RguQOzLX95A0l39YiIPYovKowVaUTc8TUgxS9pD8AyBwdlgiHA2YTQTcNuMLlbV2l+` &&
                `I7Ky6C/DG9Id1jiwnvb8tiYkOMEX5kUa5yxiU3DwiDa+kjrRPf8YdZkwlsAQQO2ouZL1hvrTaFQILljPGOAfFAHQu+M4361PPi/0` &&
                `1JP1rbC/nHYxwXr6z/c+DhBSmLNxKoroGjDM6EcdOOwDaX5EGh18/hmEw5X6znpGebybWZhsbYirl/2UCHWjtYwervTqmh3ovKHR` &&
                `2XDbvYQ197IRZxFM3TY/9JR+QCYYQkgX9DIN+MfBhBAjtYEZxa9AegDrtgEfzCaYePV6fJr+laY2I4/XN1a5FcJylToN9bl6HIqb` &&
                `0qlGwMLPF+oiqo13PUjQ6OxZ9G1AUgdlRQ4nMEbbNe5lde3MHa40NsHbY13+x5+U1K6tNFMwBIg9M1Jg1ZEqAgwXU1JdjeM30J6m` &&
                `MR4nwOquxkgGbUF1MOAbBOwq+WZS+4MJJmlWYHqZrdus0XoYWzfxHTg9IPkrL5TzjQktAt+ALwEb8SjQnuYt8RxwBIjT6MF9dhp7` &&
                `la4l6P/miwThLTjQYI9Vs5tSlVY7a9WrH5XBLaikUsGEJLZsjuSYcaA9LT1/YRHnfE/MYB0GRPGprC6C+zz4vDN0LQEOMjfAqojF` &&
                `SFfdbZmKnnKmwu5AJcN0TFZfRaH8ceHrmtb8GNFbDvm7Lqju9cT9utAaqjjsEFQtG6wwHAlz2gHaE3JAIsYOrHWg3Wjl6t2Tgrls` &&
                `YSq4WtVRIqjfbgQsLypCFh9ntgXE5njogaH/7fHQPdT+wrOo+eGp+nncMEbocstYAuMELYrq9DKfCsIYwauXfjoBihEw6qdh/euQ` &&
                `J48kyM96CU6z94wHCWfiwWq67Rmj9Q8ABto/diOPPxmcqg6VDSLyq2Da2R26JPueAQuuskgtiMaIh6OP+82eSR2EHhj57Rz0yPgY` &&
                `tuprAHZlQ0ljvGrQ0wlQ6OSikgCxeMdpAgM/eoPwBcquE28gCG0ha2uWlkKtjs2ggy84S/+iOD6BimMv2p5a5xB2aR9BMKtiGvzJ` &&
                `4KQAReT+DfIznEUSufv0ws3HqU7zQkZ/Ol0VEUK70vvph/weho46zA5fA4Ds0hwHv1OOUxXzqxMg59p8pyoKFi42sPd/6yXCeSrm` &&
                `qcUOHrjHLreMI3wRCVYidnltR58g99eWKrYC4HBLFT6w9JHhifVcos0+ZdU0fOjt42usvmVw7eIgu8RUbZcnbGmcLQQsnQDTFmcX` &&
                `EOe7EREN7pAxVxCO8LB7AHZ4QpeKUSChVUtlNrv1V7DmSUExInbbLHvJmRc0SsUJWwmdl5VRScFyKln2K5WbTmgFDJlD38NGUJYW` &&
                `xrii9MXZ+YCnEyAjQX7EFiGioR3WIuF4CzEa2h2DVmpzhIdbob3w1zelNsTkVhCTHdGq1o7Ao8JmHYh0z29rCXtElp98Aa0ZO5HW` &&
                `XDeBcEY1HPaQII/KtRfLGlVaOOI5p68MODoBVgW4PiRW+RvmHxuTsBaxqx1rLdgR4mBtvN12ebFObH5EujSLHdMQCyNgeWGhtF2I` &&
                `xAkN2CtStUekrq0JRkFYp+/6r/rLnW0yTwQYB10trdUSIGcNToBdbr5e2eiS/OX02+XjCJbSsCP87aob9TPwoGDH4eKqggcrvo5p` &&
                `Z1Xt7tVDBc42vtTmVAa3agS0+R6w2wYPvIB4Ea0O+2E2Tn3IFk8kbn3qecJpYvBbneZKJljnWOPDFjbRmmYAbeh1ILi35O5dDXTq` &&
                `3P/65gfCIYuy/b4wMcJ3eesUMAVaHn0UJbSQawgwTZmy1niT2reTqs9qMig82MeisuR2KeSLFbt2k8oyxWVjlICD3PEiWt36SVMD` &&
                `2prJy8rJzgyrWUp/RStDjq5Z/wFSDQGyBl4HQqQChGqcybP5/sdNIV8vbN3+fPcj34TqGNXbbDtiKQimGqTyptzBJ0q4JKf7i2jl` &&
                `PmQIk6E2RB4nXOHnNUsxH/BJbeXGFT4Z6xlhXv+haA0BIiCIsMHEMa6unYGCjysRHFyFQvdpzoyjNMxhsz9RwQ3bMQB2qjAzbKvf` &&
                `dm2pEC7blXErpm5rvcGEKwqLCE5WNrEeXxaQlVfFWWmsLgHyiveFVqRcVdjJeOs3OIy6KnbL1U5GunHHqQeG33pXbda251qDXAfa` &&
                `cNcqITc2a1lxNsIum3WgkceJu7c8/GQA2vJq/D0zvnUIMHXxpzuJWDY1wKVaO1UG+ClRLbmJEutSxfdDPLYMgFoGp6xIJNgRk0qs` &&
                `4rEjWpt1oKgupJ8u7G4jPxij7PcdIcGWF2bZf1uU84c5rQ4BIkHj3rdwj7Tbv3UbYQP6nx98QlsenkHgcrH53O6zXWYcWw490hys` &&
                `8WOKgeimJsLksWUAgpz6bIlJAdOWaAMYAbFORPth3QNNENSTpmYqvQfZiFs8Cq2OElggCV4+y5rNhwATmpR+Qpz2WjM6HQahrb7m` &&
                `Jtr62LO066P5BDFDfepse4pcB4wTsOzgqFRymttNwWgEvCX7COc9y+qEcBxwrWnQTeMUVWs8wnZfVMJxw7BjhMoSpx/AvhG68I6X` &&
                `X6Dk/AETDkSrkrmCK8c+beQLn+PFacmeT6zwfAhw0MKFxZz4+9aM0RzGGw/RiQzHnW9/KIuuifPYaC+cEEgnd+1UU7fZY8LDHK37` &&
                `3YrN5hD76BksfyByqCKtajkjG0QsfZ59hDAFG3HmuxPfjxPc73ts4cIKcz3w+xAgIon5DpV6fBT+4fRVvPEy1DCdY5qVpRlx9tNf` &&
                `cOvAsm3q9VOiwsBANRIDT5eCe/7TRpsBLh6nJnS+eQzByADHJMOwo/fMh/XzYVQGHhW7CmnnnHdQbXidgqakBJieO3+hmNZNAjAA` &&
                `AAuvSURBVIbVvRhe1EKC1nX89YQ33goE08j2l9+wRvuEPXYMQK/gOGHvPvWXMFWjjsdmJFaJYrCp3N9U2e6Mk/UtoofedQvBtK1Z` &&
                `ygCfPjBHbHrg8YAE2eYyAfjX6TQlySglQOQT0/CDuEeza3XMEIKmQ4bjthdnk/k0elkexNmJYpoqpj6Us3NJ1Z/ikuXBiyGLtx0B` &&
                `e6pH4o33TCc7u0JZXbI4bJJaN/5O/VslsvRQ4oT4ZYaqvJIAWyd5nhOFCoWLyh/WN4dOvkmKGzZeB3IONAp7hZgHn2GA3+qwV8Tu` &&
                `VClrfiOsMoBAepnitFd7rYx6JK4sLiFYu9jptlGvnUP7V197M+1VHARqVzaAtKJqWpJmVRJgj4ULSznRU9JSURDZbcokwkn5VlQg` &&
                `dIYZkjXeLmz9BJc5b/uLzjIH/fpbn3AM4eWQZfQKYtm/eassSY9TjYJY5yYo9NkoCFHTqitvpN9nvqLUbCCf1cGIY8fst2nVZWOV` &&
                `6kBrmfqGBQ09CVpSlVMSoF6geN8Tgnvx6P4o+sNmG9VaBh/CVnGHqiZgxFSlYQ3VLG2QKrlOfLJQJ3adMLZOnDlQ+MXX5qCP324U` &&
                `dClkiAYQfM/kjzffo19OvYg2P/gk7f32R58PFIJQ9/6wRGcyNtx+H/1yxqW0HUsV8WIYcMJ8L2rpKbNV5NchQGvl2DZHnL9gjW/I` &&
                `MKY31WYbTCG7531ab/RgbWNXqOfDUwlbG+3ytD7uaOoz8xHpqGyUg3zT8MvuHjvNjM060AoLfQALoaUnnkkQ5hsOxIlTZ7c9/xrt` &&
                `+fob4mVl1qJhDvPne/30uXwPaXVNtgSIPMkJ3umCIfGR3yAt0g5HyXa/+1ZptVjLbX7gCWmav0iMmHZfMYJ9HLY29n1tZtX2xvQU` &&
                `gvFs878NJozGA+a+St2mTqIE0+Hq1jrx/Td/wnU7hsjfCGitr6HDmDkT97Mn/OHhlwAHLFqwTYhk3vAHKBLp3adMVD7kzQ/PoPI/`.
    lv_base64 = lv_base64 &&
                `dwWNxvaX5/hMWVZgkK1hz4R+oj9O9X/yAX3rI75Uac1rDsPw8/dnXjZHSf0eiUgIXDNO/VdtXpICioJIRjR70A/Z2/2h4pcAASAx` &&
                `ofJOQYQRV8+hbsPhg4LN0lKMYJ07vrQJVyeynoH9m7bQxmmP1bOU/+wQSsOYFiO0v9zgRtEOvAyYQvEFzeVZ59HaGyfTrg+z/RWP` &&
                `nnShymUV/L5AENICyZTy9aebibz3B5LXiTyY7vBJVRlsPDSMfrK0+sZhs04w3/9V1VOybAWtue4Wwj4MVR5rPL4aumPWmzoTodIp` &&
                `W8tEX9h7f+p3OVsCwSsgAgSgxMIWj4m14Ar4I+mwrup290RllRunPEyq0QUnTMHU/6BTRlLnm8YQTlPA5wqUwETCLjHS4Hy9il27` &&
                `RSi4H4wL8EkJnfhCWBYEV3sDl+K0ErQSKBYBE+CgFXPLNGLjAwUcrnzd7rqVEtu2kYLbMfstwiiDRFiuwCQJX1rCl89x0tXg/32o` &&
                `f6C66603ULszTyZM4RAs+x7KAwi1DieMrjjvKsJUqCLu2ty1vpJlvwoRyBO0/JQL9U9K1KYcOD7G6CbQSqAt1gLNiHypudnzifgC` &&
                `+CPh2l90DuE7cqq6IJzF135wAA+++AOTJHxrrtXwDIJMTlUuEI4ScjVMhSvOvoywJwXbGEtMn5WAH19h2vnGXMJGoGUjzhbT7QTa` &&
                `Pe8zv8yMCq9Yjxec73+raCTwltSLAAE2oUIT+i++H34nHQTNHa+51LYKXUg8eCBpbpdtPmuiSrlvzYcwuNDdOZ/TlkeeJp8daBOn` &&
                `EL5Hh62Q0MAg/4Hr+H6tgqul8IqOqTcBpnw771cBy698R+QJ+seaNKFu90wkptUbvYDqDNbOLyDgB2gmTuzBQBkPcxcF9YRTc3Mm` &&
                `CyDfC+fIDxJ6lYFpKBVW7CokmDDtW7k6FDDxstYe4PRlWm72FGt0IOGgCFAIGXkTL50rKigSzpFf6YZNQcPFtFkiRCDgaGHiDznc` &&
                `8sxz6ZfTq7+LYbOHOOhKD9SCnHYwXnE+aCKYLgiKAFHRgMXZG3klvxx+J1ypjV7UqA8jJdRb2PcBSxB87guH70B4CxEIZHqwisax` &&
                `HjBbMsrF77U9EKqPM+/5Vbspg4MUNAGiuvRvcj7kXv4k/OF2nnUbakFWf4AFgmKIRjbcPo1WXngNQdmO3XObhAYDliCwDq6P0Le2` &&
                `grgvmB7As1dZOgcKLyQCRCWV+3feIu5hXw/ihCfY9f12xTgqGH4Krbz4WsKpThCN7Pl6Me2HXZ3g+0Xd8V8D9ADn/Ie0Jp4JoVYd` &&
                `MgEe8dNP5U6sB7EGLFzwBcWaEj7UBxIj5YuSOTuHSXa51Rf/kAkQFWI9qDF+uhBS1z2MDolx18h6gJfiWeOZh6NhYSFAIDJ4Uc5X` &&
                `3Os9W+iLo8J2EDjFXXh7AM8WzxjPOlyQw0aAQCh98YJ5mpdfQpy8CMddI+oB8UzxbPGMw9mqsBIgEEtdPP8tTty/0QIyx10s9cB1` &&
                `eLbhRjjsBAgE0/NyhKqOT4c/7hpBD3Dv5LS87OedaIkjBAhE03JzJhHnz8Efd7HcA3x6Wt58xw4pcIwA0eVpeTljBGccsqwIsOIu` &&
                `wj0gBH1CvfZvfSBxsGpHCRB4iwY8yjhdLdaFce4YHRIDjhNVimd2bmputiNaLnMXOE6AqCw1L/sl8nohJyxBOO6itweEcmmfIIqT` &&
                `UxfnvBsJLEVdkaiGCOw79/LjRG2OWdAI2LHwi1ocxSz1RwJjx4iRb36kkIwYAaJB6Yvn/8C87GixLtyMcNxFUw/wLQmkHTU4d95P` &&
                `kcRKi2RlqCt18bzlCeVlfxdvm/ojFcgYd5HrAc4/Zd7KwwXxrYtcpVU1RZwAUW3Kd//bkZbb/ARBhHdgwYu4uIt8D+h9z/ndqXk5` &&
                `o0Kx6QsF8wYhQCDMaG5lem7OtAQvHS/Cfo9wEHniv7D2AN9MjB8rRGVThbhF0GJYgQcMrMEI0MBw8OLsrxPK96cJsVOOERe/O9wD` &&
                `YsrlxZ7B6Yty8hyuyS/4BidAYKhPyXk5o+NTMnrDOSde8nLy0nhMuen5CyMvjZA0LSoIEHhhGsCUnKhV9CBO7yAu7sLXA2KOnatV` &&
                `UM+0xdmPoa/DBzk0SFFDgEYzcBBSWl72ecTZ8WJEjPhZNAYejebOaaXmpWPTc7PPDWbfrtP9EHUEaDQ4LW/el2mJnlTi3smQzhvx` &&
                `8XtgPSCm279E392cmrQvBevswEpFPlfUEiC6AnsOYImRmFDRj3h8WkafBOL06ZZX9hF99zj6MJAyDZUnqgnQ6BRjWk7gBAH2u4IY` &&
                `vUZa/F7dA1ywF5zeQx/p0+1ifPm0Oi2KbzFBgEb/peRl/5iem3MOI+8A4vwN8aZXGmkH6l1MteVCtfkK+kSsnc9GH8VSX8QUARod` &&
                `m5o3f1VaXs7FWllFH0GEM8UD8LMbzyjZmO4c33GZqXO2uTlXok9isXUxSYBGR6d+/+n69Nzs6zXSOnEvv0YwK1+LkVHQpJGjkd3F` &&
                `cIc2itn2X2gz2h6NnG19ej2mCdBoqFCiF6YvznkxPS/72ISEym6CGCeKUXGZkR77dy7awiehbWhjeu78F9Dm2G8XUaMgQPODAMMi` &&
                `iPGhtNycwczLcKw+zrbeZs4TC34x0m0SL9F0tAFtEW462hYLuNcHx0ZHgObGpy6etzwtN3t8Wm5O54QKNoBx71Xiob4iuOiVUTVV` &&
                `i6lV4LNK4PYq43S1l/GBaXnZ3QXek9AGc5sam79RE6DxsJh4sjjZVSzUXxYP9UrxcPsneb3tGPFThfDiPpH8gU6URgGn70I7odfp` &&
                `pfvES3EacEnLy+kncLsiNS/7pb8tylnBRAan0YgG+AcEAco6euA3C3an5uZ8LHSjd4oHf2ZaXnb/tNxsMePxgcxLZ4syd3KiN8VU` &&
                `+LUYoH4gTsvFfY2giy0i/k9xLxZ5qn+8uDpui56nKu8PKCvKzRFxtxN5z9QqK/Q6qurKORN1i5fiI+BSDSjst2gH+H8AAAD//1BL` &&
                `V+4AAAAGSURBVAMAXMr4Mr8z8tcAAAAASUVORK5CYII=`.
    result = zabaputil_cl_util_pdf_context=>conv_decode_x_base64( lv_base64 ).

  ENDMETHOD.

  METHOD form_invoice_totals.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Invoice`.
    result-margin_top = 30.
    result-margin_bottom = 25.

    " the header and footer areas of every page, the first one with the
    " logo and without the number it already shows in large
    result-header_area = VALUE #( left   = `ACME Trading GmbH`
                                  center = `Invoice {VBELN}`
                                  right  = `{FKDAT:date}` ).
    result-footer_area = VALUE #( left   = |ACME Trading GmbH\nWalldorf|
                                  center = |IBAN DE00 0000 0000 0000 0000 00\nBIC XXXXDEXXXXX|
                                  right  = `Page {page} of {pages}` ).
    result-first_page = abap_true.
    result-header_first = VALUE #( image       = logo( )
                                   image_align = `R`
                                   image_h     = 14 ).
    result-footer_first = result-footer_area.

    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Payer`
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{PAYER-NAME\}\n\{PAYER-STREET\}\n\{PAYER-POSTCODE\} \{PAYER-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 10 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          bookmark = 1
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Invoice {VBELN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Dates`
          font = `Helvetica`
          size = 9
          align = `L`
          text = `Billing date {FKDAT:date} - payer {KUNRG} - due {ZFBDT:date}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Items`
          source = `T_ITEMS`
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `AUBEL` title = `Order` width = 25 align = `L` )
                         ( name = `POSNR` title = `Item` width = 12 align = `R` )
                         ( name = `ARKTX` title = `Description` width = 0 align = `L` )
                         ( name = `FKIMG` title = `Quantity` width = 20 align = `R` )
                         ( name = `VRKME` title = `Unit` width = 18 align = `L` )
                         ( name = `NETWR` title = `Net value` width = 28 align = `R` ) )
          options = VALUE #( t_sum = VALUE #( ( `NETWR` ) )
                             group = `AUBEL`
                             subtotal_text = `Order total`
                             total_text = `Net total`
                             carry = abap_true
                             zebra = `F4F7FB`
                             border = `ROWS` ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Totals`
          font = `Helvetica`
          size = 10
          align = `R`
          text = |Net \{NETWR:amount:WAERK\}\nVAT \{MWSBK:amount:WAERK\}\n| &&
                 |<b>Total \{GROSS:amount:WAERK\}</b>|
          markup = abap_true )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Discount`
          condition = `DISCOUNT`
          font = `Helvetica-Oblique`
          size = 9
          align = `R`
          text = `{DISCOUNT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 6 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Terms`
          font = `Helvetica`
          size = 9
          align = `J`
          text = |Payable without deduction by \{ZFBDT:date\}. For an electronic invoice (ZUGFeRD / | &&
                 |Factur-X) switch the form to PDF/A, give it a font - and attach the XML of the | &&
                 |invoice as the export of the editor shows.| ) ).

  ENDMETHOD.

  METHOD form_shipping_label.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Parcel label`.
    result-format = `A5`.
    result-margin_left = 8.
    result-margin_top = 8.
    result-margin_right = 8.
    result-margin_bottom = 8.
    result-absolute = abap_true.

    " A5 is 148 x 210 mm: the parties, the routing large and as Data Matrix,
    " the tracking number as Code 128 and as a QR code to open in a phone
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-rect
          name = `Frame`
          x = 6
          y = 6
          w = 136
          h = 198
          size = 1
          radius = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          x = 10
          y = 10
          w = 14
          h = 14
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Sender`
          x = 28
          y = 10
          w = 70
          h = 16
          font = `Helvetica`
          size = 7
          align = `L`
          text = |\{SENDER-NAME\}\n\{SENDER-STREET\}\n\{SENDER-POSTCODE\} \{SENDER-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Parcel`
          x = 100
          y = 10
          w = 38
          h = 14
          font = `Helvetica-Bold`
          size = 12
          align = `R`
          text = |\{PARCEL_NO\} / \{PARCELS\}\n\{WEIGHT:number:1\} kg| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Below the sender`
          x = 6
          y = 30
          w = 136 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Ship-to`
          x = 12
          y = 36
          w = 86
          h = 34
          font = `Helvetica-Bold`
          size = 13
          align = `L`
          text = |\{SHIP_TO-NAME\}\n\{SHIP_TO-STREET\}\n\{SHIP_TO-POSTCODE\} \{SHIP_TO-CITY\}\n\{SHIP_TO-COUNTRY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Routing`
          symbology = `DATAMATRIX`
          x = 104
          y = 36
          w = 32
          h = 32
          text = `{ROUTING}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Routing code`
          x = 12
          y = 74
          w = 124
          h = 12
          font = `Helvetica-Bold`
          size = 22
          align = `L`
          text = `{ROUTING}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Above the tracking`
          x = 6
          y = 90
          w = 136 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Tracking barcode`
          x = 14
          y = 96
          w = 120
          h = 30
          font = `Helvetica`
          size = 9
          text = `{TRACKING_NO}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Tracking QR code`
          symbology = `QR`
          x = 14
          y = 136
          w = 34
          h = 34
          text = `{TRACKING_URL}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Tracking`
          x = 54
          y = 138
          w = 84
          h = 22
          font = `Helvetica`
          size = 8
          align = `L`
          text = |Track the parcel:\n\{TRACKING_URL\}\nDelivery \{DELIVERY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Article`
          symbology = `EAN13`
          x = 54
          y = 162
          w = 50
          h = 20
          font = `Helvetica`
          size = 8
          text = `{EAN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Fragile`
          condition = `FRAGILE`
          x = 112
          y = 196
          w = 60
          h = 10
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          color = `C00000`
          angle = 90
          opacity = `0.8`
          text = `FRAGILE` ) ).

  ENDMETHOD.

  METHOD form_packing_list.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Packing list`.
    result-footer_area = VALUE #( left  = `Packing list {VBELN}`
                                  right = `Page {page} of {pages}` ).
    result-space_after = 1.

    " a block per package: its number, what is in it and its barcode -
    " then all packages in a table with the total weight
    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          fixed = abap_true
          x = 170
          y = 12
          w = 20
          h = 20
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Headline`
          bookmark = 1
          font = `Helvetica-Bold`
          size = 16
          align = `L`
          text = `Packing list {VBELN}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Delivery`
          font = `Helvetica`
          size = 9
          align = `L`
          text = `Delivery date {LFDAT:date} - ship to {SHIP_TO}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 4 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-repeat
          name = `Package`
          source = `T_PACKAGES` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Package number`
          block = `Package`
          font = `Helvetica-Bold`
          size = 11
          align = `L`
          text = `Package {EXIDV} - {VHILM}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Package content`
          block = `Package`
          font = `Helvetica`
          size = 9
          align = `L`
          text = `{CONTENT}, {BRGEW:number:1} kg, {DIMENSIONS}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-barcode
          name = `Package barcode`
          block = `Package`
          w = 60
          h = 10
          font = `Helvetica`
          size = 7
          text = `{EXIDV}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer
          name = `Between packages`
          block = `Package`
          h = 3 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Overview`
          font = `Helvetica-Bold`
          size = 11
          align = `L`
          text = `All packages` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-table
          name = `Packages`
          source = `T_PACKAGES`
          font = `Helvetica`
          size = 9
          t_column = VALUE #(
                         ( name = `EXIDV` title = `Package` width = 40 align = `L` )
                         ( name = `VHILM` title = `Packaging` width = 30 align = `L` )
                         ( name = `CONTENT` title = `Content` width = 0 align = `L` )
                         ( name = `BRGEW` title = `Weight kg` width = 25 align = `R` ) )
          options = VALUE #( t_sum = VALUE #( ( `BRGEW` ) )
                             total_text = `Total weight`
                             border = `ROWS`
                             zebra = `F2F2F2` ) ) ).

  ENDMETHOD.

  METHOD form_letterhead.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Letter`.
    result-margin_top = 45.
    result-margin_bottom = 30.
    result-margin_left = 25.
    " the paper: a PDF under every page - here one made of a form, on a
    " system the letterhead the company prints on
    result-background = letterhead_paper( ).
    result-space_after = 2.
    result-keep_lines = 2.

    result-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Recipient`
          font = `Helvetica`
          size = 10
          align = `L`
          text = |\{RECIPIENT-NAME\}\n\{RECIPIENT-STREET\}\n\{RECIPIENT-POSTCODE\} \{RECIPIENT-CITY\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-spacer h = 12 )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Date`
          font = `Helvetica`
          size = 10
          align = `R`
          text = `Walldorf, {LETTER_DATE:date}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Subject`
          bookmark = 1
          font = `Helvetica-Bold`
          size = 11
          align = `L`
          text = `{SUBJECT}` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Salutation`
          font = `Helvetica`
          size = 10
          align = `L`
          text = `{SALUTATION},` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Body`
          markup = abap_true
          font = `Helvetica`
          size = 10
          align = `J`
          text = |thank you for renewing contract <b>\{CONTRACT\}</b>. The new terms apply from the | &&
                 |first day of the coming month; everything else stays as agreed. Please find the | &&
                 |conditions attached and send us a signed copy within <i>fourteen days</i>.| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Note`
          markup = abap_true
          font = `Helvetica`
          size = 10
          align = `J`
          text = |Should anything be unclear, <color=0A6ED1>our service team</color> is there for | &&
                 |you on weekdays from eight to six. We look forward to working with you.| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Closing`
          font = `Helvetica`
          size = 10
          align = `L`
          text = |Kind regards\n\n\{SIGNATURE\}| )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Copy stamp`
          condition = `COPY`
          fixed = abap_true
          x = 60
          y = 200
          w = 120
          h = 30
          font = `Helvetica-Bold`
          size = 60
          color = `C8C8C8`
          angle = 35
          opacity = `0.5`
          align = `L`
          text = `COPY` ) ).

  ENDMETHOD.

  METHOD letterhead_paper.

    DATA ls_paper TYPE zabaputil_cl_util_pdf_form=>ty_s_form.

    ls_paper = zabaputil_cl_util_pdf_form=>new_form( ).
    ls_paper-absolute = abap_true.
    ls_paper-t_element = VALUE #(
        ( type = zabaputil_cl_util_pdf_form=>cs_type-image
          name = `Logo`
          x = 170
          y = 12
          w = 22
          h = 22
          image = logo( ) )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Company`
          x = 25
          y = 14
          w = 120
          h = 8
          font = `Helvetica-Bold`
          size = 14
          color = `0A6ED1`
          text = `ACME Trading GmbH` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Address`
          x = 25
          y = 23
          w = 140
          h = 5
          font = `Helvetica`
          size = 8
          color = `666666`
          text = `Hauptstrasse 1 - 69190 Walldorf - +49 6227 000000 - www.example.com` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-line
          name = `Rule`
          x = 25
          y = 32
          w = 140
          size = 1
          color = `0A6ED1` )
        ( type = zabaputil_cl_util_pdf_form=>cs_type-text
          name = `Bank`
          x = 25
          y = 280
          w = 160
          h = 5
          font = `Helvetica`
          size = 7
          color = `666666`
          text = `Managing director: A. Example - Register court Mannheim HRB 000000 - IBAN DE00 0000 0000 0000 0000 00` ) ).
    result = zabaputil_cl_util_pdf_form=>render( ls_paper ).

  ENDMETHOD.

ENDCLASS.
