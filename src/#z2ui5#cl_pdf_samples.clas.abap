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

    DATA temp36 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    CLEAR temp36.
    DATA temp37 LIKE LINE OF temp36.
    temp37-id = cs_id-delivery.
    temp37-title = `Delivery note`.
    temp37-group = cs_group-sales.
    temp37-info = `Flow: texts and a table follow each other down the page`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-delivery_canvas.
    temp37-title = `Delivery note, drawn`.
    temp37-group = cs_group-sales.
    temp37-info = `Canvas: the same note with every element at its position`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-quotation.
    temp37-title = `Quotation`.
    temp37-group = cs_group-sales.
    temp37-info = `Flow: prices and values of the items, the total, validity and terms`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-order_confirm.
    temp37-title = `Order confirmation`.
    temp37-group = cs_group-sales.
    temp37-info = `Canvas: sold-to and ship-to, the dates of delivery, totals below the table`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-invoice.
    temp37-title = `Invoice`.
    temp37-group = cs_group-sales.
    temp37-info = `Canvas: a logo, a table of amounts, and totals that follow where it ends`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-invoice_totals.
    temp37-title = `Invoice with totals`.
    temp37-group = cs_group-sales.
    temp37-info = `Flow: subtotals per order, a total, header and footer areas, formats - e-invoice ready`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-dunning.
    temp37-title = `Dunning letter`.
    temp37-group = cs_group-finance.
    temp37-info = `Flow: the overdue items with their days in arrears, fees and the amount due`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-statement.
    temp37-title = `Statement of account`.
    temp37-group = cs_group-finance.
    temp37-info = `Canvas: the postings of a period between the opening and the closing balance`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-payment_advice.
    temp37-title = `Payment advice`.
    temp37-group = cs_group-finance.
    temp37-info = `Flow: the invoices a payment settles, cash discount, the barcode of the payment`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-pick_list.
    temp37-title = `Pick list`.
    temp37-group = cs_group-logistics.
    temp37-info = `Canvas: bins in the order of the way, barcodes of the list and the delivery`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-goods_receipt.
    temp37-title = `Goods receipt and put-away`.
    temp37-group = cs_group-logistics.
    temp37-info = `Flow: a barcode in the flow, handling units and their destination bins`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-pallet_label.
    temp37-title = `Pallet label (SSCC)`.
    temp37-group = cs_group-logistics.
    temp37-info = `Canvas: A5, sender and ship-to, GS1-128 barcodes of the SSCC and the content`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-bin_label.
    temp37-title = `Storage bin label`.
    temp37-group = cs_group-logistics.
    temp37-info = `Canvas: A5 landscape, the bin large and as a barcode to scan`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-shipping_label.
    temp37-title = `Parcel label`.
    temp37-group = cs_group-logistics.
    temp37-info = `Canvas: QR code to track, Data Matrix to route, EAN-13, FRAGILE only when it is`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-packing_list.
    temp37-title = `Packing list`.
    temp37-group = cs_group-logistics.
    temp37-info = `Flow: a block per package with its barcode, then all packages with the total weight`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-letter.
    temp37-title = `Business letter`.
    temp37-group = cs_group-office.
    temp37-info = `Flow: an address window and paragraphs, no table`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-certificate.
    temp37-title = `Certificate`.
    temp37-group = cs_group-office.
    temp37-info = `Canvas: A4 landscape, a frame, centred texts in several sizes`.
    INSERT temp37 INTO TABLE temp36.
    temp37-id = cs_id-letterhead.
    temp37-title = `Letter on letterhead`.
    temp37-group = cs_group-office.
    temp37-info = `Flow: a PDF as the paper, bold and italic words, justified paragraphs, a COPY stamp`.
    INSERT temp37 INTO TABLE temp36.
    result = temp36.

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

    DATA temp1 TYPE string.
    temp1 = to_upper( id ).
    CASE temp1.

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

    DATA temp1 TYPE string.
    temp1 = to_upper( id ).
    CASE temp1.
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

    DATA temp38 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp38.
    DATA temp39 LIKE LINE OF temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp39-name = `Address window`.
    temp39-fixed = abap_true.
    temp39-x = 20.
    temp39-y = 45.
    temp39-w = 85.
    temp39-h = 40.
    temp39-color = `BBBBBB`.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp39-name = `Address`.
    temp39-fixed = abap_true.
    temp39-x = 24.
    temp39-y = 50.
    temp39-w = 77.
    temp39-font = `Helvetica`.
    temp39-size = 10.
    temp39-align = `L`.
    temp39-text = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}|.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp39-name = `Sender`.
    temp39-fixed = abap_true.
    temp39-every_page = abap_true.
    temp39-x = 120.
    temp39-y = 20.
    temp39-w = 70.
    temp39-font = `Helvetica-Bold`.
    temp39-size = 12.
    temp39-align = `R`.
    temp39-color = `003366`.
    temp39-text = `ACME Corporation`.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp39-name = `Below the address`.
    temp39-h = 63.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp39-name = `Headline`.
    temp39-font = `Helvetica-Bold`.
    temp39-size = 16.
    temp39-align = `L`.
    temp39-text = `Delivery note {VBELN}`.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp39-h = 3.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp39-name = `Introduction`.
    temp39-font = `Helvetica`.
    temp39-size = 10.
    temp39-align = `L`.
    temp39-text = `Dear {NAME}, we deliver the following items of your order {BSTNK} from {BSTDK}.`.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp39-h = 4.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp39-name = `Items`.
    temp39-source = `T_ITEMS`.
    temp39-font = `Helvetica`.
    temp39-size = 9.
    DATA temp1 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp1.
    DATA temp2 LIKE LINE OF temp1.
    temp2-name = `POSNR`.
    temp2-title = `Item`.
    temp2-width = 15.
    temp2-align = `R`.
    INSERT temp2 INTO TABLE temp1.
    temp2-name = `MATNR`.
    temp2-title = `Material`.
    temp2-width = 35.
    temp2-align = `L`.
    INSERT temp2 INTO TABLE temp1.
    temp2-name = `ARKTX`.
    temp2-title = `Description`.
    temp2-width = 0.
    temp2-align = `L`.
    INSERT temp2 INTO TABLE temp1.
    temp2-name = `LFIMG`.
    temp2-title = `Quantity`.
    temp2-width = 25.
    temp2-align = `R`.
    INSERT temp2 INTO TABLE temp1.
    temp2-name = `MEINS`.
    temp2-title = `Unit`.
    temp2-width = 15.
    temp2-align = `L`.
    INSERT temp2 INTO TABLE temp1.
    temp39-t_column = temp1.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    INSERT temp39 INTO TABLE temp38.
    CLEAR temp39.
    temp39-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp39-name = `Closing`.
    temp39-font = `Helvetica`.
    temp39-size = 10.
    temp39-align = `L`.
    temp39-text = `Thank you for your order.`.
    INSERT temp39 INTO TABLE temp38.
    result-t_element = temp38.

  ENDMETHOD.

  METHOD form_delivery_canvas.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Delivery note`.
    result-footer = `Page {page} of {pages}`.
    result-absolute = abap_true.

    " the rule and the closing line stand below the table: they follow it
    " to wherever its rows end
    DATA temp40 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp40.
    DATA temp41 LIKE LINE OF temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp41-name = `Sender`.
    temp41-every_page = abap_true.
    temp41-x = 120.
    temp41-y = 12.
    temp41-w = 70.
    temp41-h = 6.
    temp41-font = `Helvetica-Bold`.
    temp41-size = 12.
    temp41-align = `R`.
    temp41-color = `003366`.
    temp41-text = `ACME Corporation`.
    INSERT temp41 INTO TABLE temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp41-name = `Address window`.
    temp41-x = 20.
    temp41-y = 45.
    temp41-w = 85.
    temp41-h = 40.
    temp41-color = `BBBBBB`.
    INSERT temp41 INTO TABLE temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp41-name = `Address`.
    temp41-x = 24.
    temp41-y = 50.
    temp41-w = 77.
    temp41-h = 16.
    temp41-font = `Helvetica`.
    temp41-size = 10.
    temp41-align = `L`.
    temp41-text = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}|.
    INSERT temp41 INTO TABLE temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp41-name = `Headline`.
    temp41-x = 20.
    temp41-y = 95.
    temp41-w = 170.
    temp41-h = 8.
    temp41-font = `Helvetica-Bold`.
    temp41-size = 16.
    temp41-align = `L`.
    temp41-text = `Delivery note {VBELN}`.
    INSERT temp41 INTO TABLE temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp41-name = `Introduction`.
    temp41-x = 20.
    temp41-y = 106.
    temp41-w = 170.
    temp41-h = 6.
    temp41-font = `Helvetica`.
    temp41-size = 10.
    temp41-align = `L`.
    temp41-text = `Dear {NAME}, we deliver the following items of your order {BSTNK} from {BSTDK}.`.
    INSERT temp41 INTO TABLE temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp41-name = `Items`.
    temp41-source = `T_ITEMS`.
    temp41-x = 20.
    temp41-y = 116.
    temp41-w = 170.
    temp41-h = 30.
    temp41-font = `Helvetica`.
    temp41-size = 9.
    DATA temp3 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp3.
    DATA temp4 LIKE LINE OF temp3.
    temp4-name = `POSNR`.
    temp4-title = `Item`.
    temp4-width = 15.
    temp4-align = `R`.
    INSERT temp4 INTO TABLE temp3.
    temp4-name = `MATNR`.
    temp4-title = `Material`.
    temp4-width = 35.
    temp4-align = `L`.
    INSERT temp4 INTO TABLE temp3.
    temp4-name = `ARKTX`.
    temp4-title = `Description`.
    temp4-width = 0.
    temp4-align = `L`.
    INSERT temp4 INTO TABLE temp3.
    temp4-name = `LFIMG`.
    temp4-title = `Quantity`.
    temp4-width = 25.
    temp4-align = `R`.
    INSERT temp4 INTO TABLE temp3.
    temp4-name = `MEINS`.
    temp4-title = `Unit`.
    temp4-width = 15.
    temp4-align = `L`.
    INSERT temp4 INTO TABLE temp3.
    temp41-t_column = temp3.
    INSERT temp41 INTO TABLE temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp41-name = `Rule`.
    temp41-x = 20.
    temp41-y = 152.
    temp41-w = 170.
    INSERT temp41 INTO TABLE temp40.
    CLEAR temp41.
    temp41-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp41-name = `Closing`.
    temp41-x = 20.
    temp41-y = 156.
    temp41-w = 170.
    temp41-h = 6.
    temp41-font = `Helvetica`.
    temp41-size = 10.
    temp41-align = `L`.
    temp41-text = `Thank you for your order.`.
    INSERT temp41 INTO TABLE temp40.
    result-t_element = temp40.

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
    DATA temp42 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp42.
    DATA temp43 LIKE LINE OF temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp43-name = `Logo`.
    temp43-every_page = abap_true.
    temp43-x = 20.
    temp43-y = 10.
    temp43-w = 20.
    temp43-h = 20.
    temp43-image = logo( ).
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Sender`.
    temp43-every_page = abap_true.
    temp43-x = 120.
    temp43-y = 12.
    temp43-w = 70.
    temp43-h = 6.
    temp43-font = `Helvetica-Bold`.
    temp43-size = 12.
    temp43-align = `R`.
    temp43-color = `003366`.
    temp43-text = `ACME Corporation`.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Address`.
    temp43-x = 24.
    temp43-y = 50.
    temp43-w = 77.
    temp43-h = 16.
    temp43-font = `Helvetica`.
    temp43-size = 10.
    temp43-align = `L`.
    temp43-text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}|.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp43-name = `Dates box`.
    temp43-x = 125.
    temp43-y = 45.
    temp43-w = 65.
    temp43-h = 22.
    temp43-color = `BBBBBB`.
    temp43-fill = `F2F2F2`.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Dates`.
    temp43-x = 128.
    temp43-y = 48.
    temp43-w = 59.
    temp43-h = 16.
    temp43-font = `Helvetica`.
    temp43-size = 9.
    temp43-align = `L`.
    temp43-text = |Invoice no. \{INVOICE_NO\}\nDate \{INVOICE_DATE\}\nDue \{DUE_DATE\}|.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Headline`.
    temp43-x = 20.
    temp43-y = 95.
    temp43-w = 170.
    temp43-h = 8.
    temp43-font = `Helvetica-Bold`.
    temp43-size = 16.
    temp43-align = `L`.
    temp43-text = `Invoice {INVOICE_NO}`.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp43-name = `Items`.
    temp43-source = `T_ITEMS`.
    temp43-x = 20.
    temp43-y = 108.
    temp43-w = 170.
    temp43-h = 30.
    temp43-font = `Helvetica`.
    temp43-size = 9.
    DATA temp5 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp5.
    DATA temp6 LIKE LINE OF temp5.
    temp6-name = `POS`.
    temp6-title = `Pos`.
    temp6-width = 12.
    temp6-align = `R`.
    INSERT temp6 INTO TABLE temp5.
    temp6-name = `TEXT`.
    temp6-title = `Description`.
    temp6-width = 0.
    temp6-align = `L`.
    INSERT temp6 INTO TABLE temp5.
    temp6-name = `QUANTITY`.
    temp6-title = `Quantity`.
    temp6-width = 24.
    temp6-align = `R`.
    INSERT temp6 INTO TABLE temp5.
    temp6-name = `PRICE`.
    temp6-title = `Price`.
    temp6-width = 26.
    temp6-align = `R`.
    INSERT temp6 INTO TABLE temp5.
    temp6-name = `AMOUNT`.
    temp6-title = `Amount`.
    temp6-width = 28.
    temp6-align = `R`.
    INSERT temp6 INTO TABLE temp5.
    temp43-t_column = temp5.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Net`.
    temp43-x = 110.
    temp43-y = 142.
    temp43-w = 80.
    temp43-h = 5.
    temp43-font = `Helvetica`.
    temp43-size = 10.
    temp43-align = `R`.
    temp43-text = `Net {NET} {CURRENCY}`.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Tax`.
    temp43-x = 110.
    temp43-y = 148.
    temp43-w = 80.
    temp43-h = 5.
    temp43-font = `Helvetica`.
    temp43-size = 10.
    temp43-align = `R`.
    temp43-text = `VAT {TAX} {CURRENCY}`.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp43-name = `Total rule`.
    temp43-x = 130.
    temp43-y = 154.
    temp43-w = 60.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Total`.
    temp43-x = 110.
    temp43-y = 156.
    temp43-w = 80.
    temp43-h = 6.
    temp43-font = `Helvetica-Bold`.
    temp43-size = 12.
    temp43-align = `R`.
    temp43-text = `Total {GROSS} {CURRENCY}`.
    INSERT temp43 INTO TABLE temp42.
    CLEAR temp43.
    temp43-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp43-name = `Payment`.
    temp43-x = 20.
    temp43-y = 170.
    temp43-w = 170.
    temp43-h = 10.
    temp43-font = `Helvetica`.
    temp43-size = 10.
    temp43-align = `L`.
    temp43-text = `Please transfer the total by {DUE_DATE} to our account {IBAN}.`.
    INSERT temp43 INTO TABLE temp42.
    result-t_element = temp42.

  ENDMETHOD.

  METHOD form_letter.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Letter`.
    result-margin_left = 25.
    result-footer = `Page {page} of {pages}`.

    DATA temp44 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp44.
    DATA temp45 LIKE LINE OF temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Sender line`.
    temp45-fixed = abap_true.
    temp45-x = 25.
    temp45-y = 45.
    temp45-w = 80.
    temp45-font = `Helvetica`.
    temp45-size = 7.
    temp45-align = `L`.
    temp45-color = `666666`.
    temp45-text = `{SENDER_LINE}`.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Address`.
    temp45-fixed = abap_true.
    temp45-x = 25.
    temp45-y = 50.
    temp45-w = 80.
    temp45-font = `Helvetica`.
    temp45-size = 11.
    temp45-align = `L`.
    temp45-text = |\{RECIPIENT-NAME\}\n\{RECIPIENT-STREET\}\n\{RECIPIENT-POSTCODE\} \{RECIPIENT-CITY\}|.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp45-name = `Below the address`.
    temp45-h = 75.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Place and date`.
    temp45-font = `Helvetica`.
    temp45-size = 11.
    temp45-align = `R`.
    temp45-text = `{PLACE}, {LETTER_DATE}`.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp45-h = 8.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Subject`.
    temp45-font = `Helvetica-Bold`.
    temp45-size = 12.
    temp45-align = `L`.
    temp45-text = `{SUBJECT}`.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp45-h = 6.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Salutation`.
    temp45-font = `Helvetica`.
    temp45-size = 11.
    temp45-align = `L`.
    temp45-text = `{SALUTATION}`.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp45-h = 3.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Text`.
    temp45-font = `Helvetica`.
    temp45-size = 11.
    temp45-align = `L`.
    temp45-text = `{TEXT}`.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp45-h = 8.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Closing`.
    temp45-font = `Helvetica`.
    temp45-size = 11.
    temp45-align = `L`.
    temp45-text = `Kind regards`.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp45-h = 14.
    INSERT temp45 INTO TABLE temp44.
    CLEAR temp45.
    temp45-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp45-name = `Signature`.
    temp45-font = `Helvetica`.
    temp45-size = 11.
    temp45-align = `L`.
    temp45-text = `{SIGNATURE}`.
    INSERT temp45 INTO TABLE temp44.
    result-t_element = temp44.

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
    DATA temp46 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp46.
    DATA temp47 LIKE LINE OF temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp47-name = `Frame`.
    temp47-x = 12.
    temp47-y = 12.
    temp47-w = 273.
    temp47-h = 186.
    temp47-color = `003366`.
    temp47-size = 2.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp47-name = `Inner frame`.
    temp47-x = 15.
    temp47-y = 15.
    temp47-w = 267.
    temp47-h = 180.
    temp47-color = `003366`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Title`.
    temp47-x = 20.
    temp47-y = 38.
    temp47-w = 257.
    temp47-h = 14.
    temp47-font = `Helvetica-Bold`.
    temp47-size = 32.
    temp47-align = `C`.
    temp47-color = `003366`.
    temp47-text = `CERTIFICATE`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Certifies`.
    temp47-x = 20.
    temp47-y = 66.
    temp47-w = 257.
    temp47-h = 6.
    temp47-font = `Helvetica`.
    temp47-size = 12.
    temp47-align = `C`.
    temp47-text = `This certifies that`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Participant`.
    temp47-x = 20.
    temp47-y = 78.
    temp47-w = 257.
    temp47-h = 12.
    temp47-font = `Times-Bold`.
    temp47-size = 26.
    temp47-align = `C`.
    temp47-text = `{PARTICIPANT}`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp47-name = `Name rule`.
    temp47-x = 88.
    temp47-y = 94.
    temp47-w = 121.
    temp47-color = `003366`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Completed`.
    temp47-x = 20.
    temp47-y = 102.
    temp47-w = 257.
    temp47-h = 6.
    temp47-font = `Helvetica`.
    temp47-size = 12.
    temp47-align = `C`.
    temp47-text = `has successfully completed the course`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Course`.
    temp47-x = 20.
    temp47-y = 113.
    temp47-w = 257.
    temp47-h = 9.
    temp47-font = `Helvetica-Bold`.
    temp47-size = 18.
    temp47-align = `C`.
    temp47-text = `{COURSE}`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Hours and date`.
    temp47-x = 20.
    temp47-y = 128.
    temp47-w = 257.
    temp47-h = 6.
    temp47-font = `Helvetica`.
    temp47-size = 11.
    temp47-align = `C`.
    temp47-text = `{HOURS} hours, {COURSE_DATE}`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp47-name = `Signature rule`.
    temp47-x = 40.
    temp47-y = 170.
    temp47-w = 80.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Issuer`.
    temp47-x = 40.
    temp47-y = 172.
    temp47-w = 80.
    temp47-h = 5.
    temp47-font = `Helvetica`.
    temp47-size = 10.
    temp47-align = `C`.
    temp47-text = `{ISSUER}`.
    INSERT temp47 INTO TABLE temp46.
    CLEAR temp47.
    temp47-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp47-name = `Number`.
    temp47-x = 197.
    temp47-y = 172.
    temp47-w = 60.
    temp47-h = 5.
    temp47-font = `Helvetica`.
    temp47-size = 9.
    temp47-align = `R`.
    temp47-color = `666666`.
    temp47-text = `No. {CERTIFICATE_NO}`.
    INSERT temp47 INTO TABLE temp46.
    result-t_element = temp46.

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
    DATA temp48 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp48.
    DATA temp49 LIKE LINE OF temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp49-name = `Logo`.
    temp49-fixed = abap_true.
    temp49-every_page = abap_true.
    temp49-x = 172.
    temp49-y = 10.
    temp49-w = 18.
    temp49-h = 18.
    temp49-image = logo( ).
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Sender line`.
    temp49-fixed = abap_true.
    temp49-x = 20.
    temp49-y = 45.
    temp49-w = 85.
    temp49-font = `Helvetica`.
    temp49-size = 7.
    temp49-align = `L`.
    temp49-color = `666666`.
    temp49-text = `ACME Corporation - Main Street 1 - 12345 Springfield`.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Address`.
    temp49-fixed = abap_true.
    temp49-x = 20.
    temp49-y = 50.
    temp49-w = 85.
    temp49-font = `Helvetica`.
    temp49-size = 10.
    temp49-align = `L`.
    temp49-text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}|.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Data`.
    temp49-fixed = abap_true.
    temp49-x = 125.
    temp49-y = 50.
    temp49-w = 65.
    temp49-font = `Helvetica`.
    temp49-size = 9.
    temp49-align = `L`.
    temp49-text = |Quotation \{VBELN\}\nCustomer \{KUNNR\}\nDate \{ANGDT\}\nValid until \{BNDDT\}\nContact \{CONTACT\}|.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp49-name = `Below the address`.
    temp49-h = 63.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Headline`.
    temp49-font = `Helvetica-Bold`.
    temp49-size = 16.
    temp49-align = `L`.
    temp49-text = `Quotation {VBELN}`.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp49-h = 3.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Introduction`.
    temp49-font = `Helvetica`.
    temp49-size = 10.
    temp49-align = `L`.
    temp49-text = `Thank you for your inquiry. We are pleased to offer you the following items.`.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp49-h = 4.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp49-name = `Items`.
    temp49-source = `T_ITEMS`.
    temp49-font = `Helvetica`.
    temp49-size = 9.
    DATA temp7 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp7.
    DATA temp8 LIKE LINE OF temp7.
    temp8-name = `POSNR`.
    temp8-title = `Item`.
    temp8-width = 12.
    temp8-align = `R`.
    INSERT temp8 INTO TABLE temp7.
    temp8-name = `MATNR`.
    temp8-title = `Material`.
    temp8-width = 28.
    temp8-align = `L`.
    INSERT temp8 INTO TABLE temp7.
    temp8-name = `ARKTX`.
    temp8-title = `Description`.
    temp8-width = 0.
    temp8-align = `L`.
    INSERT temp8 INTO TABLE temp7.
    temp8-name = `KWMENG`.
    temp8-title = `Quantity`.
    temp8-width = 20.
    temp8-align = `R`.
    INSERT temp8 INTO TABLE temp7.
    temp8-name = `VRKME`.
    temp8-title = `Unit`.
    temp8-width = 12.
    temp8-align = `L`.
    INSERT temp8 INTO TABLE temp7.
    temp8-name = `NETPR`.
    temp8-title = `Price`.
    temp8-width = 22.
    temp8-align = `R`.
    INSERT temp8 INTO TABLE temp7.
    temp8-name = `NETWR`.
    temp8-title = `Value`.
    temp8-width = 24.
    temp8-align = `R`.
    INSERT temp8 INTO TABLE temp7.
    temp49-t_column = temp7.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Total`.
    temp49-font = `Helvetica-Bold`.
    temp49-size = 11.
    temp49-align = `R`.
    temp49-text = `Total net value {NETWR} {WAERK}`.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp49-h = 6.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Terms`.
    temp49-font = `Helvetica`.
    temp49-size = 9.
    temp49-align = `L`.
    temp49-text = |Prices plus VAT. Terms of payment: \{TERMS\}. Incoterms: \{INCOTERM\}.\n| &&
|This quotation is valid until \{BNDDT\}.|.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp49-h = 8.
    INSERT temp49 INTO TABLE temp48.
    CLEAR temp49.
    temp49-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp49-name = `Closing`.
    temp49-font = `Helvetica`.
    temp49-size = 10.
    temp49-align = `L`.
    temp49-text = |We look forward to your order.\n\nKind regards\n\{CONTACT\}|.
    INSERT temp49 INTO TABLE temp48.
    result-t_element = temp48.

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
    DATA temp50 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp50.
    DATA temp51 LIKE LINE OF temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp51-name = `Logo`.
    temp51-every_page = abap_true.
    temp51-x = 20.
    temp51-y = 10.
    temp51-w = 18.
    temp51-h = 18.
    temp51-image = logo( ).
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Sender`.
    temp51-every_page = abap_true.
    temp51-x = 120.
    temp51-y = 12.
    temp51-w = 70.
    temp51-h = 6.
    temp51-font = `Helvetica-Bold`.
    temp51-size = 12.
    temp51-align = `R`.
    temp51-color = `003366`.
    temp51-text = `ACME Corporation`.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Sold-to`.
    temp51-x = 20.
    temp51-y = 40.
    temp51-w = 80.
    temp51-h = 22.
    temp51-font = `Helvetica`.
    temp51-size = 10.
    temp51-align = `L`.
    temp51-text = |Sold-to\n\{SOLD_TO-NAME\}\n\{SOLD_TO-STREET\}\n\{SOLD_TO-POSTCODE\} \{SOLD_TO-CITY\}|.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Ship-to`.
    temp51-x = 110.
    temp51-y = 40.
    temp51-w = 80.
    temp51-h = 22.
    temp51-font = `Helvetica`.
    temp51-size = 10.
    temp51-align = `L`.
    temp51-text = |Ship-to\n\{SHIP_TO-NAME\}\n\{SHIP_TO-STREET\}\n\{SHIP_TO-POSTCODE\} \{SHIP_TO-CITY\}|.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Headline`.
    temp51-x = 20.
    temp51-y = 72.
    temp51-w = 110.
    temp51-h = 8.
    temp51-font = `Helvetica-Bold`.
    temp51-size = 16.
    temp51-align = `L`.
    temp51-text = `Order confirmation {VBELN}`.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp51-name = `Order barcode`.
    temp51-x = 140.
    temp51-y = 68.
    temp51-w = 50.
    temp51-h = 14.
    temp51-font = `Helvetica`.
    temp51-size = 7.
    temp51-text = `{VBELN}`.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp51-name = `Data box`.
    temp51-x = 20.
    temp51-y = 86.
    temp51-w = 170.
    temp51-h = 12.
    temp51-color = `BBBBBB`.
    temp51-fill = `F2F2F2`.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Data`.
    temp51-x = 24.
    temp51-y = 88.
    temp51-w = 162.
    temp51-h = 8.
    temp51-font = `Helvetica`.
    temp51-size = 9.
    temp51-align = `L`.
    temp51-text = |Order date \{AUDAT\}    Customer \{KUNNR\}    Your order \{BSTNK\} of \{BSTDK\}|.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp51-name = `Items`.
    temp51-source = `T_ITEMS`.
    temp51-x = 20.
    temp51-y = 104.
    temp51-w = 170.
    temp51-h = '32.5'.
    temp51-font = `Helvetica`.
    temp51-size = 9.
    DATA temp9 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp9.
    DATA temp10 LIKE LINE OF temp9.
    temp10-name = `POSNR`.
    temp10-title = `Item`.
    temp10-width = 12.
    temp10-align = `R`.
    INSERT temp10 INTO TABLE temp9.
    temp10-name = `MATNR`.
    temp10-title = `Material`.
    temp10-width = 26.
    temp10-align = `L`.
    INSERT temp10 INTO TABLE temp9.
    temp10-name = `ARKTX`.
    temp10-title = `Description`.
    temp10-width = 0.
    temp10-align = `L`.
    INSERT temp10 INTO TABLE temp9.
    temp10-name = `KWMENG`.
    temp10-title = `Quantity`.
    temp10-width = 20.
    temp10-align = `R`.
    INSERT temp10 INTO TABLE temp9.
    temp10-name = `VRKME`.
    temp10-title = `Unit`.
    temp10-width = 12.
    temp10-align = `L`.
    INSERT temp10 INTO TABLE temp9.
    temp10-name = `EDATU`.
    temp10-title = `Delivery`.
    temp10-width = 22.
    temp10-align = `L`.
    INSERT temp10 INTO TABLE temp9.
    temp10-name = `NETWR`.
    temp10-title = `Value`.
    temp10-width = 24.
    temp10-align = `R`.
    INSERT temp10 INTO TABLE temp9.
    temp51-t_column = temp9.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Net`.
    temp51-x = 110.
    temp51-y = 141.
    temp51-w = 80.
    temp51-h = 5.
    temp51-font = `Helvetica`.
    temp51-size = 10.
    temp51-align = `R`.
    temp51-text = `Net value {NETWR} {WAERK}`.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Tax`.
    temp51-x = 110.
    temp51-y = 147.
    temp51-w = 80.
    temp51-h = 5.
    temp51-font = `Helvetica`.
    temp51-size = 10.
    temp51-align = `R`.
    temp51-text = `VAT {MWSBP} {WAERK}`.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp51-name = `Total rule`.
    temp51-x = 130.
    temp51-y = 153.
    temp51-w = 60.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Total`.
    temp51-x = 110.
    temp51-y = 155.
    temp51-w = 80.
    temp51-h = 6.
    temp51-font = `Helvetica-Bold`.
    temp51-size = 12.
    temp51-align = `R`.
    temp51-text = `Total {TOTAL} {WAERK}`.
    INSERT temp51 INTO TABLE temp50.
    CLEAR temp51.
    temp51-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp51-name = `Thanks`.
    temp51-x = 20.
    temp51-y = 168.
    temp51-w = 170.
    temp51-h = 10.
    temp51-font = `Helvetica`.
    temp51-size = 10.
    temp51-align = `L`.
    temp51-text = `Thank you for your order. We deliver on the dates above.`.
    INSERT temp51 INTO TABLE temp50.
    result-t_element = temp50.

  ENDMETHOD.

  METHOD form_dunning.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.
    result-title = `Payment reminder`.
    result-footer = `Customer {KUNNR} - page {page} of {pages}`.

    DATA temp52 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp52.
    DATA temp53 LIKE LINE OF temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp53-name = `Logo`.
    temp53-fixed = abap_true.
    temp53-every_page = abap_true.
    temp53-x = 172.
    temp53-y = 10.
    temp53-w = 18.
    temp53-h = 18.
    temp53-image = logo( ).
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Sender line`.
    temp53-fixed = abap_true.
    temp53-x = 20.
    temp53-y = 45.
    temp53-w = 85.
    temp53-font = `Helvetica`.
    temp53-size = 7.
    temp53-align = `L`.
    temp53-color = `666666`.
    temp53-text = `ACME Corporation - Accounts receivable - 12345 Springfield`.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Address`.
    temp53-fixed = abap_true.
    temp53-x = 20.
    temp53-y = 50.
    temp53-w = 85.
    temp53-font = `Helvetica`.
    temp53-size = 10.
    temp53-align = `L`.
    temp53-text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}|.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Data`.
    temp53-fixed = abap_true.
    temp53-x = 125.
    temp53-y = 50.
    temp53-w = 65.
    temp53-font = `Helvetica`.
    temp53-size = 9.
    temp53-align = `L`.
    temp53-text = |Customer \{KUNNR\}\nDate \{LAUFD\}\nDunning level \{MAHNS\}|.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp53-name = `Below the address`.
    temp53-h = 63.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Headline`.
    temp53-font = `Helvetica-Bold`.
    temp53-size = 16.
    temp53-align = `L`.
    temp53-text = `Payment reminder`.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp53-h = 3.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Introduction`.
    temp53-font = `Helvetica`.
    temp53-size = 10.
    temp53-align = `L`.
    temp53-text = |Dear \{CUSTOMER-NAME\}, according to our records the following items are overdue. | &&
|Perhaps your payment has crossed this letter - then please disregard it.|.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp53-h = 4.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp53-name = `Overdue items`.
    temp53-source = `T_ITEMS`.
    temp53-font = `Helvetica`.
    temp53-size = 9.
    DATA temp11 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp11.
    DATA temp12 LIKE LINE OF temp11.
    temp12-name = `BELNR`.
    temp12-title = `Document`.
    temp12-width = 30.
    temp12-align = `L`.
    INSERT temp12 INTO TABLE temp11.
    temp12-name = `BLDAT`.
    temp12-title = `Document date`.
    temp12-width = 30.
    temp12-align = `L`.
    INSERT temp12 INTO TABLE temp11.
    temp12-name = `FAEDT`.
    temp12-title = `Due on`.
    temp12-width = 30.
    temp12-align = `L`.
    INSERT temp12 INTO TABLE temp11.
    temp12-name = `VERZN`.
    temp12-title = `Days overdue`.
    temp12-width = 0.
    temp12-align = `R`.
    INSERT temp12 INTO TABLE temp11.
    temp12-name = `WRBTR`.
    temp12-title = `Amount`.
    temp12-width = 30.
    temp12-align = `R`.
    INSERT temp12 INTO TABLE temp11.
    temp53-t_column = temp11.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Open`.
    temp53-font = `Helvetica`.
    temp53-size = 10.
    temp53-align = `R`.
    temp53-text = `Overdue {OPEN} {WAERS}`.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Fees`.
    temp53-font = `Helvetica`.
    temp53-size = 10.
    temp53-align = `R`.
    temp53-text = `Dunning charges {FEES} {WAERS}`.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Total due`.
    temp53-font = `Helvetica-Bold`.
    temp53-size = 12.
    temp53-align = `R`.
    temp53-text = `Amount due {TOTAL_DUE} {WAERS}`.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp53-h = 6.
    INSERT temp53 INTO TABLE temp52.
    CLEAR temp53.
    temp53-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp53-name = `Payment`.
    temp53-font = `Helvetica`.
    temp53-size = 10.
    temp53-align = `L`.
    temp53-text = `Please transfer the amount due by {PAY_UNTIL} to our account {IBAN}, stating your customer number.`.
    INSERT temp53 INTO TABLE temp52.
    result-t_element = temp52.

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
    DATA temp54 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp54.
    DATA temp55 LIKE LINE OF temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp55-name = `Logo`.
    temp55-every_page = abap_true.
    temp55-x = 20.
    temp55-y = 10.
    temp55-w = 18.
    temp55-h = 18.
    temp55-image = logo( ).
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp55-name = `Sender`.
    temp55-every_page = abap_true.
    temp55-x = 120.
    temp55-y = 12.
    temp55-w = 70.
    temp55-h = 6.
    temp55-font = `Helvetica-Bold`.
    temp55-size = 12.
    temp55-align = `R`.
    temp55-color = `003366`.
    temp55-text = `ACME Corporation`.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp55-name = `Address`.
    temp55-x = 20.
    temp55-y = 45.
    temp55-w = 85.
    temp55-h = 16.
    temp55-font = `Helvetica`.
    temp55-size = 10.
    temp55-align = `L`.
    temp55-text = |\{CUSTOMER-NAME\}\n\{CUSTOMER-STREET\}\n\{CUSTOMER-POSTCODE\} \{CUSTOMER-CITY\}|.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp55-name = `Account box`.
    temp55-x = 125.
    temp55-y = 42.
    temp55-w = 65.
    temp55-h = 22.
    temp55-color = `BBBBBB`.
    temp55-fill = `F2F2F2`.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp55-name = `Account`.
    temp55-x = 128.
    temp55-y = 45.
    temp55-w = 59.
    temp55-h = 16.
    temp55-font = `Helvetica`.
    temp55-size = 9.
    temp55-align = `L`.
    temp55-text = |Account \{KUNNR\}\nFrom \{DATE_FROM\}\nTo \{DATE_TO\}|.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp55-name = `Headline`.
    temp55-x = 20.
    temp55-y = 80.
    temp55-w = 170.
    temp55-h = 8.
    temp55-font = `Helvetica-Bold`.
    temp55-size = 16.
    temp55-align = `L`.
    temp55-text = `Statement of account`.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp55-name = `Opening balance`.
    temp55-x = 20.
    temp55-y = 92.
    temp55-w = 170.
    temp55-h = 5.
    temp55-font = `Helvetica`.
    temp55-size = 10.
    temp55-align = `R`.
    temp55-text = `Opening balance {DATE_FROM}: {OPENING} {WAERS}`.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp55-name = `Postings`.
    temp55-source = `T_ITEMS`.
    temp55-x = 20.
    temp55-y = 100.
    temp55-w = 170.
    temp55-h = '32.5'.
    temp55-font = `Helvetica`.
    temp55-size = 9.
    DATA temp13 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp13.
    DATA temp14 LIKE LINE OF temp13.
    temp14-name = `BUDAT`.
    temp14-title = `Posted`.
    temp14-width = 24.
    temp14-align = `L`.
    INSERT temp14 INTO TABLE temp13.
    temp14-name = `BELNR`.
    temp14-title = `Document`.
    temp14-width = 28.
    temp14-align = `L`.
    INSERT temp14 INTO TABLE temp13.
    temp14-name = `SGTXT`.
    temp14-title = `Text`.
    temp14-width = 0.
    temp14-align = `L`.
    INSERT temp14 INTO TABLE temp13.
    temp14-name = `DEBIT`.
    temp14-title = `Debit`.
    temp14-width = 28.
    temp14-align = `R`.
    INSERT temp14 INTO TABLE temp13.
    temp14-name = `CREDIT`.
    temp14-title = `Credit`.
    temp14-width = 28.
    temp14-align = `R`.
    INSERT temp14 INTO TABLE temp13.
    temp55-t_column = temp13.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp55-name = `Balance rule`.
    temp55-x = 130.
    temp55-y = 137.
    temp55-w = 60.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp55-name = `Closing balance`.
    temp55-x = 20.
    temp55-y = 139.
    temp55-w = 170.
    temp55-h = 6.
    temp55-font = `Helvetica-Bold`.
    temp55-size = 11.
    temp55-align = `R`.
    temp55-text = `Closing balance {DATE_TO}: {CLOSING} {WAERS}`.
    INSERT temp55 INTO TABLE temp54.
    CLEAR temp55.
    temp55-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp55-name = `Note`.
    temp55-x = 20.
    temp55-y = 152.
    temp55-w = 170.
    temp55-h = 10.
    temp55-font = `Helvetica`.
    temp55-size = 9.
    temp55-align = `L`.
    temp55-color = `666666`.
    temp55-text = `Please check this statement. If we do not hear from you within 30 days, we take it as confirmed.`.
    INSERT temp55 INTO TABLE temp54.
    result-t_element = temp54.

  ENDMETHOD.

  METHOD form_payment_advice.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    " the logo and the sender of every page stand in the top margin: on a
    " second page the flow, or a table that goes on, begins below them
    result-margin_top = 32.
    result-title = `Payment advice`.
    result-footer = `Payment {VBLNR} - page {page} of {pages}`.

    DATA temp56 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp56.
    DATA temp57 LIKE LINE OF temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp57-name = `Logo`.
    temp57-fixed = abap_true.
    temp57-every_page = abap_true.
    temp57-x = 172.
    temp57-y = 10.
    temp57-w = 18.
    temp57-h = 18.
    temp57-image = logo( ).
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp57-name = `Sender line`.
    temp57-fixed = abap_true.
    temp57-x = 20.
    temp57-y = 45.
    temp57-w = 85.
    temp57-font = `Helvetica`.
    temp57-size = 7.
    temp57-align = `L`.
    temp57-color = `666666`.
    temp57-text = `ACME Corporation - Accounts payable - 12345 Springfield`.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp57-name = `Address`.
    temp57-fixed = abap_true.
    temp57-x = 20.
    temp57-y = 50.
    temp57-w = 85.
    temp57-font = `Helvetica`.
    temp57-size = 10.
    temp57-align = `L`.
    temp57-text = |\{VENDOR-NAME\}\n\{VENDOR-STREET\}\n\{VENDOR-POSTCODE\} \{VENDOR-CITY\}|.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp57-name = `Data`.
    temp57-fixed = abap_true.
    temp57-x = 125.
    temp57-y = 50.
    temp57-w = 65.
    temp57-font = `Helvetica`.
    temp57-size = 9.
    temp57-align = `L`.
    temp57-text = |Payment \{VBLNR\}\nPayment date \{LAUFD\}\nYour vendor number \{LIFNR\}|.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp57-name = `Below the address`.
    temp57-h = 63.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp57-name = `Headline`.
    temp57-font = `Helvetica-Bold`.
    temp57-size = 16.
    temp57-align = `L`.
    temp57-text = `Payment advice`.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp57-h = 2.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp57-name = `Payment barcode`.
    temp57-h = 12.
    temp57-font = `Helvetica`.
    temp57-size = 7.
    temp57-text = `{VBLNR}`.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp57-h = 4.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp57-name = `Introduction`.
    temp57-font = `Helvetica`.
    temp57-size = 10.
    temp57-align = `L`.
    temp57-text = `We have transferred {TOTAL} {WAERS} to your account {IBAN} ({BIC}). It settles the following invoices.`.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp57-h = 4.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp57-name = `Invoices`.
    temp57-source = `T_ITEMS`.
    temp57-font = `Helvetica`.
    temp57-size = 9.
    DATA temp15 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp15.
    DATA temp16 LIKE LINE OF temp15.
    temp16-name = `XBLNR`.
    temp16-title = `Your invoice`.
    temp16-width = 0.
    temp16-align = `L`.
    INSERT temp16 INTO TABLE temp15.
    temp16-name = `BLDAT`.
    temp16-title = `Invoice date`.
    temp16-width = 30.
    temp16-align = `L`.
    INSERT temp16 INTO TABLE temp15.
    temp16-name = `WRBTR`.
    temp16-title = `Gross amount`.
    temp16-width = 32.
    temp16-align = `R`.
    INSERT temp16 INTO TABLE temp15.
    temp16-name = `WSKTO`.
    temp16-title = `Cash discount`.
    temp16-width = 32.
    temp16-align = `R`.
    INSERT temp16 INTO TABLE temp15.
    temp16-name = `NET`.
    temp16-title = `Paid`.
    temp16-width = 32.
    temp16-align = `R`.
    INSERT temp16 INTO TABLE temp15.
    temp57-t_column = temp15.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    INSERT temp57 INTO TABLE temp56.
    CLEAR temp57.
    temp57-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp57-name = `Total`.
    temp57-font = `Helvetica-Bold`.
    temp57-size = 11.
    temp57-align = `R`.
    temp57-text = `Total paid {TOTAL} {WAERS}`.
    INSERT temp57 INTO TABLE temp56.
    result-t_element = temp56.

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
    DATA temp58 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp58.
    DATA temp59 LIKE LINE OF temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp59-name = `Logo`.
    temp59-every_page = abap_true.
    temp59-x = 20.
    temp59-y = 12.
    temp59-w = 16.
    temp59-h = 16.
    temp59-image = logo( ).
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp59-name = `Headline`.
    temp59-x = 40.
    temp59-y = 13.
    temp59-w = 80.
    temp59-h = 8.
    temp59-font = `Helvetica-Bold`.
    temp59-size = 18.
    temp59-align = `L`.
    temp59-text = `Pick list`.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp59-name = `Warehouse`.
    temp59-x = 40.
    temp59-y = 22.
    temp59-w = 80.
    temp59-h = 5.
    temp59-font = `Helvetica`.
    temp59-size = 10.
    temp59-align = `L`.
    temp59-color = `666666`.
    temp59-text = `Warehouse {WAREHOUSE}`.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp59-name = `Pick list barcode`.
    temp59-x = 130.
    temp59-y = 12.
    temp59-w = 60.
    temp59-h = 16.
    temp59-font = `Helvetica`.
    temp59-size = 8.
    temp59-text = `{PICK_LIST}`.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp59-name = `Info box`.
    temp59-x = 20.
    temp59-y = 34.
    temp59-w = 170.
    temp59-h = 24.
    temp59-color = `BBBBBB`.
    temp59-fill = `F2F2F2`.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp59-name = `Delivery`.
    temp59-x = 24.
    temp59-y = 37.
    temp59-w = 70.
    temp59-h = 18.
    temp59-font = `Helvetica`.
    temp59-size = 10.
    temp59-align = `L`.
    temp59-text = |Delivery \{DELIVERY\}\nShip-to \{SHIP_TO\}\nPick date \{PICK_DATE\}|.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp59-name = `Route and gate`.
    temp59-x = 96.
    temp59-y = 37.
    temp59-w = 44.
    temp59-h = 12.
    temp59-font = `Helvetica-Bold`.
    temp59-size = 10.
    temp59-align = `L`.
    temp59-text = |Route \{ROUTE\}\nGate \{GATE\}|.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp59-name = `Delivery barcode`.
    temp59-x = 142.
    temp59-y = 37.
    temp59-w = 44.
    temp59-h = 17.
    temp59-font = `Helvetica`.
    temp59-size = 7.
    temp59-text = `{DELIVERY}`.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp59-name = `Items`.
    temp59-source = `T_ITEMS`.
    temp59-x = 20.
    temp59-y = 64.
    temp59-w = 170.
    temp59-h = '32.5'.
    temp59-font = `Helvetica`.
    temp59-size = 9.
    DATA temp17 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp17.
    DATA temp18 LIKE LINE OF temp17.
    temp18-name = `POS`.
    temp18-title = `Pos`.
    temp18-width = 10.
    temp18-align = `R`.
    INSERT temp18 INTO TABLE temp17.
    temp18-name = `BIN`.
    temp18-title = `Bin`.
    temp18-width = 28.
    temp18-align = `L`.
    INSERT temp18 INTO TABLE temp17.
    temp18-name = `MATNR`.
    temp18-title = `Material`.
    temp18-width = 28.
    temp18-align = `L`.
    INSERT temp18 INTO TABLE temp17.
    temp18-name = `MAKTX`.
    temp18-title = `Description`.
    temp18-width = 0.
    temp18-align = `L`.
    INSERT temp18 INTO TABLE temp17.
    temp18-name = `BATCH`.
    temp18-title = `Batch`.
    temp18-width = 22.
    temp18-align = `L`.
    INSERT temp18 INTO TABLE temp17.
    temp18-name = `QUANTITY`.
    temp18-title = `Quantity`.
    temp18-width = 20.
    temp18-align = `R`.
    INSERT temp18 INTO TABLE temp17.
    temp18-name = `UNIT`.
    temp18-title = `Unit`.
    temp18-width = 12.
    temp18-align = `L`.
    INSERT temp18 INTO TABLE temp17.
    temp59-t_column = temp17.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp59-name = `How to pick`.
    temp59-x = 20.
    temp59-y = 101.
    temp59-w = 170.
    temp59-h = 10.
    temp59-font = `Helvetica`.
    temp59-size = 9.
    temp59-align = `L`.
    temp59-color = `666666`.
    temp59-text = |Scan the bin, then the material: the rows follow the way through the warehouse. | &&
|Scan the delivery at the gate when the last one is picked.|.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp59-name = `Picked by line`.
    temp59-x = 20.
    temp59-y = 128.
    temp59-w = 70.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp59-name = `Picked by`.
    temp59-x = 20.
    temp59-y = 130.
    temp59-w = 70.
    temp59-h = 5.
    temp59-font = `Helvetica`.
    temp59-size = 8.
    temp59-align = `L`.
    temp59-text = `Picked by, date`.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp59-name = `Checked line`.
    temp59-x = 120.
    temp59-y = 128.
    temp59-w = 70.
    INSERT temp59 INTO TABLE temp58.
    CLEAR temp59.
    temp59-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp59-name = `Checked`.
    temp59-x = 120.
    temp59-y = 130.
    temp59-w = 70.
    temp59-h = 5.
    temp59-font = `Helvetica`.
    temp59-size = 8.
    temp59-align = `L`.
    temp59-text = `Checked at gate {GATE}`.
    INSERT temp59 INTO TABLE temp58.
    result-t_element = temp58.

  ENDMETHOD.

  METHOD form_goods_receipt.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Goods receipt`.
    result-margin_top = 35.
    result-footer = `Goods receipt {RECEIPT} - page {page} of {pages}`.

    " in the flow: the barcode is where the headline ends, the table where
    " the text ends - and the logo and the sender on every page
    " the handling unit and its bin as the scanner reads them, row by row
    DATA temp60 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp60.
    DATA temp61 LIKE LINE OF temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp61-name = `Logo`.
    temp61-fixed = abap_true.
    temp61-every_page = abap_true.
    temp61-x = 172.
    temp61-y = 10.
    temp61-w = 18.
    temp61-h = 18.
    temp61-image = logo( ).
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp61-name = `Sender`.
    temp61-fixed = abap_true.
    temp61-every_page = abap_true.
    temp61-x = 20.
    temp61-y = 14.
    temp61-w = 140.
    temp61-font = `Helvetica-Bold`.
    temp61-size = 11.
    temp61-align = `L`.
    temp61-color = `003366`.
    temp61-text = `ACME Corporation - central warehouse, plant {PLANT}`.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp61-name = `Headline`.
    temp61-font = `Helvetica-Bold`.
    temp61-size = 16.
    temp61-align = `L`.
    temp61-text = `Goods receipt {RECEIPT}`.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp61-h = 2.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp61-name = `Receipt barcode`.
    temp61-h = 14.
    temp61-font = `Helvetica`.
    temp61-size = 8.
    temp61-text = `{RECEIPT}`.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp61-h = 4.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp61-name = `Delivered`.
    temp61-font = `Helvetica`.
    temp61-size = 10.
    temp61-align = `L`.
    temp61-text = |Purchase order \{PURCHASE_ORDER\}, delivered by \{VENDOR\} with their delivery note | &&
|\{VENDOR_DELIVERY\} on \{RECEIVED_ON\}.|.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp61-h = 5.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp61-name = `Put away`.
    temp61-font = `Helvetica-Bold`.
    temp61-size = 11.
    temp61-align = `L`.
    temp61-text = `Put away`.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp61-h = 2.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp61-name = `Items`.
    temp61-source = `T_ITEMS`.
    temp61-font = `Helvetica`.
    temp61-size = 9.
    DATA temp19 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp19.
    DATA temp20 LIKE LINE OF temp19.
    CLEAR temp20.
    temp20-name = `POS`.
    temp20-title = `Pos`.
    temp20-width = 10.
    temp20-align = `R`.
    INSERT temp20 INTO TABLE temp19.
    CLEAR temp20.
    temp20-name = `MATNR`.
    temp20-title = `Material`.
    temp20-width = 22.
    temp20-align = `L`.
    INSERT temp20 INTO TABLE temp19.
    CLEAR temp20.
    temp20-name = `MAKTX`.
    temp20-title = `Description`.
    temp20-width = 0.
    temp20-align = `L`.
    INSERT temp20 INTO TABLE temp19.
    CLEAR temp20.
    temp20-name = `QUANTITY`.
    temp20-title = `Quantity`.
    temp20-width = 16.
    temp20-align = `R`.
    INSERT temp20 INTO TABLE temp19.
    CLEAR temp20.
    temp20-name = `UNIT`.
    temp20-title = `Unit`.
    temp20-width = 10.
    temp20-align = `L`.
    INSERT temp20 INTO TABLE temp19.
    CLEAR temp20.
    temp20-name = `BATCH`.
    temp20-title = `Batch`.
    temp20-width = 18.
    temp20-align = `L`.
    INSERT temp20 INTO TABLE temp19.
    CLEAR temp20.
    temp20-name = `HU`.
    temp20-title = `Handling unit`.
    temp20-width = 34.
    temp20-align = `L`.
    temp20-symbology = zabaputil_cl_util_pdf_barcode=>cs_type-code128.
    temp20-height = 8.
    INSERT temp20 INTO TABLE temp19.
    CLEAR temp20.
    temp20-name = `TO_BIN`.
    temp20-title = `To bin`.
    temp20-width = 26.
    temp20-align = `L`.
    temp20-symbology = zabaputil_cl_util_pdf_barcode=>cs_type-code128.
    temp20-height = 8.
    INSERT temp20 INTO TABLE temp19.
    temp61-t_column = temp19.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    INSERT temp61 INTO TABLE temp60.
    CLEAR temp61.
    temp61-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp61-name = `How to put away`.
    temp61-font = `Helvetica`.
    temp61-size = 9.
    temp61-align = `L`.
    temp61-color = `666666`.
    temp61-text = `Scan each handling unit and then the barcode of its destination bin: the bin confirms the put-away.`.
    INSERT temp61 INTO TABLE temp60.
    result-t_element = temp60.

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
    DATA temp62 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp62.
    DATA temp63 LIKE LINE OF temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp63-name = `Frame`.
    temp63-x = 6.
    temp63-y = 6.
    temp63-w = 136.
    temp63-h = 198.
    temp63-size = 1.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp63-name = `Logo`.
    temp63-x = 10.
    temp63-y = 10.
    temp63-w = 16.
    temp63-h = 16.
    temp63-image = logo( ).
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp63-name = `From`.
    temp63-x = 30.
    temp63-y = 10.
    temp63-w = 44.
    temp63-h = 22.
    temp63-font = `Helvetica`.
    temp63-size = 8.
    temp63-align = `L`.
    temp63-text = |FROM\n\{SENDER-NAME\}\n\{SENDER-STREET\}\n\{SENDER-CITY\}|.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp63-name = `To`.
    temp63-x = 78.
    temp63-y = 10.
    temp63-w = 60.
    temp63-h = 26.
    temp63-font = `Helvetica-Bold`.
    temp63-size = 11.
    temp63-align = `L`.
    temp63-text = |TO\n\{SHIP_TO-NAME\}\n\{SHIP_TO-STREET\}\n\{SHIP_TO-CITY\}|.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp63-name = `Below the parties`.
    temp63-x = 6.
    temp63-y = 40.
    temp63-w = 136.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp63-name = `SSCC`.
    temp63-x = 10.
    temp63-y = 44.
    temp63-w = 128.
    temp63-h = 14.
    temp63-font = `Helvetica`.
    temp63-size = 8.
    temp63-align = `L`.
    temp63-text = |SSCC\n\{SSCC\}|.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp63-name = `Content`.
    temp63-x = 10.
    temp63-y = 58.
    temp63-w = 128.
    temp63-h = 6.
    temp63-font = `Helvetica-Bold`.
    temp63-size = 12.
    temp63-align = `L`.
    temp63-text = `{CONTENT}`.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp63-name = `Data`.
    temp63-x = 10.
    temp63-y = 66.
    temp63-w = 62.
    temp63-h = 22.
    temp63-font = `Helvetica`.
    temp63-size = 9.
    temp63-align = `L`.
    temp63-text = |GTIN \{GTIN\}\nCount \{COUNT\}\nBatch \{BATCH\}\nBest before \{BEST_BEFORE\}|.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp63-name = `References`.
    temp63-x = 76.
    temp63-y = 66.
    temp63-w = 62.
    temp63-h = 22.
    temp63-font = `Helvetica`.
    temp63-size = 9.
    temp63-align = `L`.
    temp63-text = |Gross weight \{GROSS_WEIGHT\} kg\nDelivery \{DELIVERY\}\nOrder \{PURCHASE_ORDER\}|.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp63-name = `Above the barcodes`.
    temp63-x = 6.
    temp63-y = 92.
    temp63-w = 136.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp63-name = `Content barcode`.
    temp63-x = 14.
    temp63-y = 98.
    temp63-w = 120.
    temp63-h = 26.
    temp63-font = `Helvetica`.
    temp63-size = 8.
    temp63-text = `(02){GTIN}(37){COUNT}(10){BATCH}`.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp63-name = `Order barcode`.
    temp63-x = 14.
    temp63-y = 130.
    temp63-w = 90.
    temp63-h = 20.
    temp63-font = `Helvetica`.
    temp63-size = 8.
    temp63-text = `(15){BEST_BEFORE}(400){PURCHASE_ORDER}`.
    INSERT temp63 INTO TABLE temp62.
    CLEAR temp63.
    temp63-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp63-name = `SSCC barcode`.
    temp63-x = 22.
    temp63-y = 158.
    temp63-w = 104.
    temp63-h = 36.
    temp63-font = `Helvetica-Bold`.
    temp63-size = 10.
    temp63-text = `(00){SSCC}`.
    INSERT temp63 INTO TABLE temp62.
    result-t_element = temp62.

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
    DATA temp64 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp64.
    DATA temp65 LIKE LINE OF temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp65-name = `Frame`.
    temp65-x = 8.
    temp65-y = 8.
    temp65-w = 194.
    temp65-h = 132.
    temp65-size = 2.
    INSERT temp65 INTO TABLE temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp65-name = `Logo`.
    temp65-x = 14.
    temp65-y = 14.
    temp65-w = 14.
    temp65-h = 14.
    temp65-image = logo( ).
    INSERT temp65 INTO TABLE temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp65-name = `Warehouse`.
    temp65-x = 32.
    temp65-y = 17.
    temp65-w = 164.
    temp65-h = 6.
    temp65-font = `Helvetica`.
    temp65-size = 12.
    temp65-align = `L`.
    temp65-text = `Warehouse {WAREHOUSE} - storage type {STORAGE_TYPE}`.
    INSERT temp65 INTO TABLE temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp65-name = `Bin`.
    temp65-x = 14.
    temp65-y = 34.
    temp65-w = 182.
    temp65-h = 20.
    temp65-font = `Helvetica-Bold`.
    temp65-size = 48.
    temp65-align = `C`.
    temp65-text = `{BIN}`.
    INSERT temp65 INTO TABLE temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp65-name = `Bin barcode`.
    temp65-x = 35.
    temp65-y = 62.
    temp65-w = 140.
    temp65-h = 38.
    temp65-font = `Helvetica`.
    temp65-size = 10.
    temp65-text = `{BIN}`.
    INSERT temp65 INTO TABLE temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp65-name = `Place`.
    temp65-x = 14.
    temp65-y = 108.
    temp65-w = 182.
    temp65-h = 6.
    temp65-font = `Helvetica-Bold`.
    temp65-size = 13.
    temp65-align = `C`.
    temp65-text = `Aisle {AISLE}    Level {LEVEL}    Section {SECTION}`.
    INSERT temp65 INTO TABLE temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp65-name = `Bin type`.
    temp65-x = 14.
    temp65-y = 118.
    temp65-w = 182.
    temp65-h = 5.
    temp65-font = `Helvetica`.
    temp65-size = 10.
    temp65-align = `C`.
    temp65-color = `666666`.
    temp65-text = `Bin type {BIN_TYPE} - at most {MAX_WEIGHT} kg`.
    INSERT temp65 INTO TABLE temp64.
    CLEAR temp65.
    temp65-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp65-name = `How to scan`.
    temp65-x = 14.
    temp65-y = 128.
    temp65-w = 182.
    temp65-h = 5.
    temp65-font = `Helvetica`.
    temp65-size = 9.
    temp65-align = `C`.
    temp65-text = `Scan the bin before you put away or pick.`.
    INSERT temp65 INTO TABLE temp64.
    result-t_element = temp64.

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
    CLEAR result-header_area.
    result-header_area-left = `ACME Trading GmbH`.
    result-header_area-center = `Invoice {VBELN}`.
    result-header_area-right = `{FKDAT:date}`.
    CLEAR result-footer_area.
    result-footer_area-left = |ACME Trading GmbH\nWalldorf|.
    result-footer_area-center = |IBAN DE00 0000 0000 0000 0000 00\nBIC XXXXDEXXXXX|.
    result-footer_area-right = `Page {page} of {pages}`.
    result-first_page = abap_true.
    CLEAR result-header_first.
    result-header_first-image = logo( ).
    result-header_first-image_align = `R`.
    result-header_first-image_h = 14.
    result-footer_first = result-footer_area.

    DATA temp66 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp66.
    DATA temp67 LIKE LINE OF temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp67-name = `Payer`.
    temp67-font = `Helvetica`.
    temp67-size = 10.
    temp67-align = `L`.
    temp67-text = |\{PAYER-NAME\}\n\{PAYER-STREET\}\n\{PAYER-POSTCODE\} \{PAYER-CITY\}|.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp67-h = 10.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp67-name = `Headline`.
    temp67-bookmark = 1.
    temp67-font = `Helvetica-Bold`.
    temp67-size = 16.
    temp67-align = `L`.
    temp67-text = `Invoice {VBELN}`.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp67-name = `Dates`.
    temp67-font = `Helvetica`.
    temp67-size = 9.
    temp67-align = `L`.
    temp67-text = `Billing date {FKDAT:date} - payer {KUNRG} - due {ZFBDT:date}`.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp67-h = 4.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp67-name = `Items`.
    temp67-source = `T_ITEMS`.
    temp67-font = `Helvetica`.
    temp67-size = 9.
    DATA temp21 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp21.
    DATA temp22 LIKE LINE OF temp21.
    temp22-name = `AUBEL`.
    temp22-title = `Order`.
    temp22-width = 25.
    temp22-align = `L`.
    INSERT temp22 INTO TABLE temp21.
    temp22-name = `POSNR`.
    temp22-title = `Item`.
    temp22-width = 12.
    temp22-align = `R`.
    INSERT temp22 INTO TABLE temp21.
    temp22-name = `ARKTX`.
    temp22-title = `Description`.
    temp22-width = 0.
    temp22-align = `L`.
    INSERT temp22 INTO TABLE temp21.
    temp22-name = `FKIMG`.
    temp22-title = `Quantity`.
    temp22-width = 20.
    temp22-align = `R`.
    INSERT temp22 INTO TABLE temp21.
    temp22-name = `VRKME`.
    temp22-title = `Unit`.
    temp22-width = 18.
    temp22-align = `L`.
    INSERT temp22 INTO TABLE temp21.
    temp22-name = `NETWR`.
    temp22-title = `Net value`.
    temp22-width = 28.
    temp22-align = `R`.
    INSERT temp22 INTO TABLE temp21.
    temp67-t_column = temp21.
    CLEAR temp67-options.
    DATA temp1 TYPE string_table.
    CLEAR temp1.
    INSERT `NETWR` INTO TABLE temp1.
    temp67-options-t_sum = temp1.
    temp67-options-group = `AUBEL`.
    temp67-options-subtotal_text = `Order total`.
    temp67-options-total_text = `Net total`.
    temp67-options-carry = abap_true.
    temp67-options-zebra = `F4F7FB`.
    temp67-options-border = `ROWS`.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp67-h = 4.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp67-name = `Totals`.
    temp67-font = `Helvetica`.
    temp67-size = 10.
    temp67-align = `R`.
    temp67-text = |Net \{NETWR:amount:WAERK\}\nVAT \{MWSBK:amount:WAERK\}\n| &&
|<b>Total \{GROSS:amount:WAERK\}</b>|.
    temp67-markup = abap_true.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp67-name = `Discount`.
    temp67-condition = `DISCOUNT`.
    temp67-font = `Helvetica-Oblique`.
    temp67-size = 9.
    temp67-align = `R`.
    temp67-text = `{DISCOUNT}`.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp67-h = 6.
    INSERT temp67 INTO TABLE temp66.
    CLEAR temp67.
    temp67-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp67-name = `Terms`.
    temp67-font = `Helvetica`.
    temp67-size = 9.
    temp67-align = `J`.
    temp67-text = |Payable without deduction by \{ZFBDT:date\}. For an electronic invoice (ZUGFeRD / | &&
|Factur-X) switch the form to PDF/A, give it a font - and attach the XML of the | &&
|invoice as the export of the editor shows.|.
    INSERT temp67 INTO TABLE temp66.
    result-t_element = temp66.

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
    DATA temp68 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp68.
    DATA temp69 LIKE LINE OF temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-rect.
    temp69-name = `Frame`.
    temp69-x = 6.
    temp69-y = 6.
    temp69-w = 136.
    temp69-h = 198.
    temp69-size = 1.
    temp69-radius = 4.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp69-name = `Logo`.
    temp69-x = 10.
    temp69-y = 10.
    temp69-w = 14.
    temp69-h = 14.
    temp69-image = logo( ).
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp69-name = `Sender`.
    temp69-x = 28.
    temp69-y = 10.
    temp69-w = 70.
    temp69-h = 16.
    temp69-font = `Helvetica`.
    temp69-size = 7.
    temp69-align = `L`.
    temp69-text = |\{SENDER-NAME\}\n\{SENDER-STREET\}\n\{SENDER-POSTCODE\} \{SENDER-CITY\}|.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp69-name = `Parcel`.
    temp69-x = 100.
    temp69-y = 10.
    temp69-w = 38.
    temp69-h = 14.
    temp69-font = `Helvetica-Bold`.
    temp69-size = 12.
    temp69-align = `R`.
    temp69-text = |\{PARCEL_NO\} / \{PARCELS\}\n\{WEIGHT:number:1\} kg|.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp69-name = `Below the sender`.
    temp69-x = 6.
    temp69-y = 30.
    temp69-w = 136.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp69-name = `Ship-to`.
    temp69-x = 12.
    temp69-y = 36.
    temp69-w = 86.
    temp69-h = 34.
    temp69-font = `Helvetica-Bold`.
    temp69-size = 13.
    temp69-align = `L`.
    temp69-text = |\{SHIP_TO-NAME\}\n\{SHIP_TO-STREET\}\n\{SHIP_TO-POSTCODE\} \{SHIP_TO-CITY\}\n\{SHIP_TO-COUNTRY\}|.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp69-name = `Routing`.
    temp69-symbology = `DATAMATRIX`.
    temp69-x = 104.
    temp69-y = 36.
    temp69-w = 32.
    temp69-h = 32.
    temp69-text = `{ROUTING}`.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp69-name = `Routing code`.
    temp69-x = 12.
    temp69-y = 74.
    temp69-w = 124.
    temp69-h = 12.
    temp69-font = `Helvetica-Bold`.
    temp69-size = 22.
    temp69-align = `L`.
    temp69-text = `{ROUTING}`.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp69-name = `Above the tracking`.
    temp69-x = 6.
    temp69-y = 90.
    temp69-w = 136.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp69-name = `Tracking barcode`.
    temp69-x = 14.
    temp69-y = 96.
    temp69-w = 120.
    temp69-h = 30.
    temp69-font = `Helvetica`.
    temp69-size = 9.
    temp69-text = `{TRACKING_NO}`.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp69-name = `Tracking QR code`.
    temp69-symbology = `QR`.
    temp69-x = 14.
    temp69-y = 136.
    temp69-w = 34.
    temp69-h = 34.
    temp69-text = `{TRACKING_URL}`.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp69-name = `Tracking`.
    temp69-x = 54.
    temp69-y = 138.
    temp69-w = 84.
    temp69-h = 22.
    temp69-font = `Helvetica`.
    temp69-size = 8.
    temp69-align = `L`.
    temp69-text = |Track the parcel:\n\{TRACKING_URL\}\nDelivery \{DELIVERY\}|.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp69-name = `Article`.
    temp69-symbology = `EAN13`.
    temp69-x = 54.
    temp69-y = 162.
    temp69-w = 50.
    temp69-h = 20.
    temp69-font = `Helvetica`.
    temp69-size = 8.
    temp69-text = `{EAN}`.
    INSERT temp69 INTO TABLE temp68.
    CLEAR temp69.
    temp69-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp69-name = `Fragile`.
    temp69-condition = `FRAGILE`.
    temp69-x = 112.
    temp69-y = 196.
    temp69-w = 60.
    temp69-h = 10.
    temp69-font = `Helvetica-Bold`.
    temp69-size = 16.
    temp69-align = `L`.
    temp69-color = `C00000`.
    temp69-angle = 90.
    temp69-opacity = `0.8`.
    temp69-text = `FRAGILE`.
    INSERT temp69 INTO TABLE temp68.
    result-t_element = temp68.

  ENDMETHOD.

  METHOD form_packing_list.

    result = zabaputil_cl_util_pdf_form=>new_form( ).
    result-title = `Packing list`.
    CLEAR result-footer_area.
    result-footer_area-left = `Packing list {VBELN}`.
    result-footer_area-right = `Page {page} of {pages}`.
    result-space_after = 1.

    " a block per package: its number, what is in it and its barcode -
    " then all packages in a table with the total weight
    DATA temp70 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp70.
    DATA temp71 LIKE LINE OF temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp71-name = `Logo`.
    temp71-fixed = abap_true.
    temp71-x = 170.
    temp71-y = 12.
    temp71-w = 20.
    temp71-h = 20.
    temp71-image = logo( ).
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp71-name = `Headline`.
    temp71-bookmark = 1.
    temp71-font = `Helvetica-Bold`.
    temp71-size = 16.
    temp71-align = `L`.
    temp71-text = `Packing list {VBELN}`.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp71-name = `Delivery`.
    temp71-font = `Helvetica`.
    temp71-size = 9.
    temp71-align = `L`.
    temp71-text = `Delivery date {LFDAT:date} - ship to {SHIP_TO}`.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp71-h = 4.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-repeat.
    temp71-name = `Package`.
    temp71-source = `T_PACKAGES`.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp71-name = `Package number`.
    temp71-block = `Package`.
    temp71-font = `Helvetica-Bold`.
    temp71-size = 11.
    temp71-align = `L`.
    temp71-text = `Package {EXIDV} - {VHILM}`.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp71-name = `Package content`.
    temp71-block = `Package`.
    temp71-font = `Helvetica`.
    temp71-size = 9.
    temp71-align = `L`.
    temp71-text = `{CONTENT}, {BRGEW:number:1} kg, {DIMENSIONS}`.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
    temp71-name = `Package barcode`.
    temp71-block = `Package`.
    temp71-w = 60.
    temp71-h = 10.
    temp71-font = `Helvetica`.
    temp71-size = 7.
    temp71-text = `{EXIDV}`.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp71-name = `Between packages`.
    temp71-block = `Package`.
    temp71-h = 3.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp71-name = `Overview`.
    temp71-font = `Helvetica-Bold`.
    temp71-size = 11.
    temp71-align = `L`.
    temp71-text = `All packages`.
    INSERT temp71 INTO TABLE temp70.
    CLEAR temp71.
    temp71-type = zabaputil_cl_util_pdf_form=>cs_type-table.
    temp71-name = `Packages`.
    temp71-source = `T_PACKAGES`.
    temp71-font = `Helvetica`.
    temp71-size = 9.
    DATA temp23 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    CLEAR temp23.
    DATA temp24 LIKE LINE OF temp23.
    temp24-name = `EXIDV`.
    temp24-title = `Package`.
    temp24-width = 40.
    temp24-align = `L`.
    INSERT temp24 INTO TABLE temp23.
    temp24-name = `VHILM`.
    temp24-title = `Packaging`.
    temp24-width = 30.
    temp24-align = `L`.
    INSERT temp24 INTO TABLE temp23.
    temp24-name = `CONTENT`.
    temp24-title = `Content`.
    temp24-width = 0.
    temp24-align = `L`.
    INSERT temp24 INTO TABLE temp23.
    temp24-name = `BRGEW`.
    temp24-title = `Weight kg`.
    temp24-width = 25.
    temp24-align = `R`.
    INSERT temp24 INTO TABLE temp23.
    temp71-t_column = temp23.
    CLEAR temp71-options.
    DATA temp3 TYPE string_table.
    CLEAR temp3.
    INSERT `BRGEW` INTO TABLE temp3.
    temp71-options-t_sum = temp3.
    temp71-options-total_text = `Total weight`.
    temp71-options-border = `ROWS`.
    temp71-options-zebra = `F2F2F2`.
    INSERT temp71 INTO TABLE temp70.
    result-t_element = temp70.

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

    DATA temp72 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp72.
    DATA temp73 LIKE LINE OF temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Recipient`.
    temp73-font = `Helvetica`.
    temp73-size = 10.
    temp73-align = `L`.
    temp73-text = |\{RECIPIENT-NAME\}\n\{RECIPIENT-STREET\}\n\{RECIPIENT-POSTCODE\} \{RECIPIENT-CITY\}|.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-spacer.
    temp73-h = 12.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Date`.
    temp73-font = `Helvetica`.
    temp73-size = 10.
    temp73-align = `R`.
    temp73-text = `Walldorf, {LETTER_DATE:date}`.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Subject`.
    temp73-bookmark = 1.
    temp73-font = `Helvetica-Bold`.
    temp73-size = 11.
    temp73-align = `L`.
    temp73-text = `{SUBJECT}`.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Salutation`.
    temp73-font = `Helvetica`.
    temp73-size = 10.
    temp73-align = `L`.
    temp73-text = `{SALUTATION},`.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Body`.
    temp73-markup = abap_true.
    temp73-font = `Helvetica`.
    temp73-size = 10.
    temp73-align = `J`.
    temp73-text = |thank you for renewing contract <b>\{CONTRACT\}</b>. The new terms apply from the | &&
|first day of the coming month; everything else stays as agreed. Please find the | &&
|conditions attached and send us a signed copy within <i>fourteen days</i>.|.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Note`.
    temp73-markup = abap_true.
    temp73-font = `Helvetica`.
    temp73-size = 10.
    temp73-align = `J`.
    temp73-text = |Should anything be unclear, <color=0A6ED1>our service team</color> is there for | &&
|you on weekdays from eight to six. We look forward to working with you.|.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Closing`.
    temp73-font = `Helvetica`.
    temp73-size = 10.
    temp73-align = `L`.
    temp73-text = |Kind regards\n\n\{SIGNATURE\}|.
    INSERT temp73 INTO TABLE temp72.
    CLEAR temp73.
    temp73-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp73-name = `Copy stamp`.
    temp73-condition = `COPY`.
    temp73-fixed = abap_true.
    temp73-x = 60.
    temp73-y = 200.
    temp73-w = 120.
    temp73-h = 30.
    temp73-font = `Helvetica-Bold`.
    temp73-size = 60.
    temp73-color = `C8C8C8`.
    temp73-angle = 35.
    temp73-opacity = `0.5`.
    temp73-align = `L`.
    temp73-text = `COPY`.
    INSERT temp73 INTO TABLE temp72.
    result-t_element = temp72.

  ENDMETHOD.

  METHOD letterhead_paper.

    DATA ls_paper TYPE zabaputil_cl_util_pdf_form=>ty_s_form.

    ls_paper = zabaputil_cl_util_pdf_form=>new_form( ).
    ls_paper-absolute = abap_true.
    DATA temp74 TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    CLEAR temp74.
    DATA temp75 LIKE LINE OF temp74.
    CLEAR temp75.
    temp75-type = zabaputil_cl_util_pdf_form=>cs_type-image.
    temp75-name = `Logo`.
    temp75-x = 170.
    temp75-y = 12.
    temp75-w = 22.
    temp75-h = 22.
    temp75-image = logo( ).
    INSERT temp75 INTO TABLE temp74.
    CLEAR temp75.
    temp75-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp75-name = `Company`.
    temp75-x = 25.
    temp75-y = 14.
    temp75-w = 120.
    temp75-h = 8.
    temp75-font = `Helvetica-Bold`.
    temp75-size = 14.
    temp75-color = `0A6ED1`.
    temp75-text = `ACME Trading GmbH`.
    INSERT temp75 INTO TABLE temp74.
    CLEAR temp75.
    temp75-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp75-name = `Address`.
    temp75-x = 25.
    temp75-y = 23.
    temp75-w = 140.
    temp75-h = 5.
    temp75-font = `Helvetica`.
    temp75-size = 8.
    temp75-color = `666666`.
    temp75-text = `Hauptstrasse 1 - 69190 Walldorf - +49 6227 000000 - www.example.com`.
    INSERT temp75 INTO TABLE temp74.
    CLEAR temp75.
    temp75-type = zabaputil_cl_util_pdf_form=>cs_type-line.
    temp75-name = `Rule`.
    temp75-x = 25.
    temp75-y = 32.
    temp75-w = 140.
    temp75-size = 1.
    temp75-color = `0A6ED1`.
    INSERT temp75 INTO TABLE temp74.
    CLEAR temp75.
    temp75-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp75-name = `Bank`.
    temp75-x = 25.
    temp75-y = 280.
    temp75-w = 160.
    temp75-h = 5.
    temp75-font = `Helvetica`.
    temp75-size = 7.
    temp75-color = `666666`.
    temp75-text = `Managing director: A. Example - Register court Mannheim HRB 000000 - IBAN DE00 0000 0000 0000 0000 00`.
    INSERT temp75 INTO TABLE temp74.
    ls_paper-t_element = temp74.
    result = zabaputil_cl_util_pdf_form=>render( ls_paper ).

  ENDMETHOD.

ENDCLASS.
