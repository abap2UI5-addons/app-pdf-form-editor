CLASS ltcl_samples DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.

  PRIVATE SECTION.

    METHODS eighteen_samples        FOR TESTING.
    METHODS what_a_form_can_do      FOR TESTING.
    METHODS sales_and_finance       FOR TESTING.
    METHODS logistics_scan          FOR TESTING.
    METHODS barcode_per_row         FOR TESTING.
    METHODS every_sample_is_a_class FOR TESTING.
    METHODS every_form_fits_its_class FOR TESTING.
    METHODS every_sample_prints     FOR TESTING.
    METHODS every_page_keeps_clear  FOR TESTING.
    METHODS bank_details_are_made_up FOR TESTING.
    METHODS unknown_is_the_first    FOR TESTING.

ENDCLASS.

CLASS ltcl_samples IMPLEMENTATION.

  METHOD eighteen_samples.
    DATA lt_sample TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    DATA ls_sample LIKE LINE OF lt_sample.
    DATA ls_flow TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_drawn TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lt_sample = /z2ui5/cl_pdf_samples=>list( ).
    cl_abap_unit_assert=>assert_equals( exp = 18 act = lines( lt_sample ) ).
    LOOP AT lt_sample INTO ls_sample.
      cl_abap_unit_assert=>assert_not_initial( ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( ls_sample-title ).
      cl_abap_unit_assert=>assert_not_initial( ls_sample-info ).
      cl_abap_unit_assert=>assert_true( act = xsdbool( `,Sales,Finance,Logistics,Office,` CS |,{ ls_sample-group },| )
                                        msg = ls_sample-group ).
    ENDLOOP.
    " two layouts: forms that flow and forms that are drawn
    ls_flow = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery ).
    ls_drawn = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-invoice ).
    cl_abap_unit_assert=>assert_false( ls_flow-absolute ).
    cl_abap_unit_assert=>assert_true( ls_drawn-absolute ).
  ENDMETHOD.

  METHOD sales_and_finance.
    " the groups follow each other in the menu, each sample once
    DATA lt_group TYPE string_table.
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_dunning TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_items TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_due TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_order TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_barcode TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample.
      IF lt_group IS INITIAL OR lt_group[ lines( lt_group ) ] <> ls_sample-group.
        cl_abap_unit_assert=>assert_false( act = xsdbool( line_exists( lt_group[ table_line = ls_sample-group ] ) )
                                           msg = ls_sample-group ).
        INSERT ls_sample-group INTO TABLE lt_group.
      ENDIF.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals(
        exp = VALUE string_table( ( `Sales` ) ( `Finance` ) ( `Logistics` ) ( `Office` ) )
        act = lt_group ).

    " a dunning letter lists the overdue items and says what is due; the
    " order confirmation carries the barcode of the order
    ls_dunning = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-dunning ).
    ls_items = ls_dunning-t_element[ name = `Overdue items` ].
    ls_due = ls_dunning-t_element[ name = `Total due` ].
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS`
                                        act = ls_items-source ).
    cl_abap_unit_assert=>assert_true( xsdbool( ls_due-text CS `{TOTAL_DUE}` ) ).
    ls_order = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-order_confirm ).
    ls_barcode = ls_order-t_element[ type = zabaputil_cl_util_pdf_form=>cs_type-barcode ].
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}`
                                        act = ls_barcode-text ).
    " every sample of sales and finance carries the logo
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample
         WHERE group = /z2ui5/cl_pdf_samples=>cs_group-sales OR group = /z2ui5/cl_pdf_samples=>cs_group-finance.
      IF ls_sample-id CP `DELIVERY*`.
        CONTINUE.
      ENDIF.
      " as an element, or in the header of the first page
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      cl_abap_unit_assert=>assert_true( act = xsdbool( line_exists( ls_form-t_element[ name = `Logo` ] ) OR ls_form-header_first-image IS NOT INITIAL )
                                        msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD barcode_per_row.
    " the goods receipt: the handling unit and its bin of every row as a
    " barcode to scan, the bars drawn in the printout
    DATA ls_form    TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_element TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_column  TYPE zabaputil_cl_util_pdf_form=>ty_s_column.
    DATA lv_symbols TYPE string.
    DATA lr_data    TYPE REF TO data.
    DATA lv_content TYPE string.
    DATA lv_bars    TYPE i.
    FIELD-SYMBOLS <data>    TYPE data.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    FIELD-SYMBOLS <column>  LIKE LINE OF <element>-t_column.

    ls_form = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-goods_receipt ).
    READ TABLE ls_form-t_element WITH KEY type = zabaputil_cl_util_pdf_form=>cs_type-table INTO ls_element.
    cl_abap_unit_assert=>assert_subrc( ).
    LOOP AT ls_element-t_column INTO ls_column WHERE symbology IS NOT INITIAL.
      lv_symbols = lv_symbols && ls_column-name && ` `.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = `HU TO_BIN ` act = lv_symbols ).

    lr_data = zabaputil_cl_util_pdf_source=>sample_data(
                  /z2ui5/cl_pdf_samples=>definition( /z2ui5/cl_pdf_samples=>cs_id-goods_receipt ) ).
    " without the data there is nothing to print: a failure, not a dump
    cl_abap_unit_assert=>assert_bound( act = lr_data
                                       msg = `no sample data of the goods receipt` ).
    ASSIGN lr_data->* TO <data>.
    lv_content = zabaputil_cl_util_pdf_form=>build( val  = ls_form
                                               data = <data> )->page( 1 )->content( ).
    lv_bars = count( val = lv_content
                     sub = ` re f` ).

    " the same table with texts: only the bars of the receipt are left
    LOOP AT ls_form-t_element ASSIGNING <element> WHERE type = zabaputil_cl_util_pdf_form=>cs_type-table.
      LOOP AT <element>-t_column ASSIGNING <column>.
        CLEAR <column>-symbology.
      ENDLOOP.
    ENDLOOP.
    lv_content = zabaputil_cl_util_pdf_form=>build( val  = ls_form
                                               data = <data> )->page( 1 )->content( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_bars > count( val = lv_content
                                                              sub = ` re f` ) ) ).
  ENDMETHOD.

  METHOD logistics_scan.
    " the documents of a warehouse carry barcodes - the pallet label GS1
    " data, its SSCC last - and the logo, as bytes of a PNG
    DATA lv_barcodes TYPE i.
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_label TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_last TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA lv_logo TYPE xstring.
    DATA lo_logo TYPE REF TO zabaputil_cl_util_pdf_image.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample WHERE group = `Logistics`.
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      cl_abap_unit_assert=>assert_true(
          act = xsdbool( line_exists( ls_form-t_element[ type = zabaputil_cl_util_pdf_form=>cs_type-barcode ] ) )
          msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_true(
          act = xsdbool( line_exists( ls_form-t_element[ type = zabaputil_cl_util_pdf_form=>cs_type-image ] ) )
          msg = ls_sample-id ).
      LOOP AT ls_form-t_element TRANSPORTING NO FIELDS WHERE type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
        lv_barcodes = lv_barcodes + 1.
      ENDLOOP.
    ENDLOOP.
    cl_abap_unit_assert=>assert_true( xsdbool( lv_barcodes >= 6 ) ).

    ls_label = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-pallet_label ).
    ls_last = ls_label-t_element[ lines( ls_label-t_element ) ].
    cl_abap_unit_assert=>assert_equals( exp = `(00){SSCC}`
                                        act = ls_last-text ).
    cl_abap_unit_assert=>assert_equals( exp = `A5`
                                        act = ls_label-format ).

    lv_logo = /z2ui5/cl_pdf_samples=>logo( ).
    cl_abap_unit_assert=>assert_equals( exp = `89504E47`
                                        act = |{ lv_logo(4) }| ).
    lo_logo = NEW #( content = lv_logo resource = `Im1` ).
    cl_abap_unit_assert=>assert_equals( exp = 160
                                        act = lo_logo->width( ) ).
  ENDMETHOD.

  METHOD every_sample_is_a_class.
    " a definition somebody can maintain: a class with the interface of a
    " form and fields, each sample its own
    DATA lt_name TYPE string_table.
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lv_definition TYPE string.
    DATA lv_name TYPE string.
    DATA lt_line TYPE string_table.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample.
      lv_definition = /z2ui5/cl_pdf_samples=>definition( ls_sample-id ).
      lv_name = zabaputil_cl_util_pdf_source=>class_name( lv_definition ).
      cl_abap_unit_assert=>assert_not_initial( act = lv_name
                                               msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_false( act = xsdbool( line_exists( lt_name[ table_line = lv_name ] ) )
                                         msg = lv_name ).
      INSERT lv_name INTO TABLE lt_name.
      cl_abap_unit_assert=>assert_true( act = zabaputil_cl_util_pdf_source=>has_interface( lv_definition )
                                        msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( act = zabaputil_cl_util_pdf_source=>fields( lv_definition )
                                               msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_equals( exp = lv_definition
                                          act = zabaputil_cl_util_pdf_source=>definition( lv_definition )
                                          msg = ls_sample-id ).
      " nothing the check of a definition has to say about it
      cl_abap_unit_assert=>assert_initial( act = zabaputil_cl_util_pdf_source=>check( lv_definition )
                                           msg = ls_sample-id ).
      " no line a source could not hold, nothing a system would trim
      SPLIT lv_definition AT |\n| INTO TABLE lt_line.
      LOOP AT lt_line INTO DATA(lv_line).
        cl_abap_unit_assert=>assert_true( act = xsdbool( strlen( lv_line ) <= 100 )
                                          msg = lv_line ).
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD every_form_fits_its_class.
    " what a form names, its class declares: every placeholder a value,
    " every table a table, every column a column of it
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lv_definition TYPE string.
    DATA lt_field TYPE zabaputil_cl_util_pdf_form=>ty_t_field.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lr_data TYPE REF TO data.
    FIELD-SYMBOLS <data> TYPE data.
    DATA lt_text TYPE string_table.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    DATA lv_source TYPE string.
    FIELD-SYMBOLS <column> LIKE LINE OF <element>-t_column.
    DATA lv_text LIKE LINE OF lt_text.
    DATA lv_resolved TYPE string.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample.
      lv_definition = /z2ui5/cl_pdf_samples=>definition( ls_sample-id ).
      lt_field = zabaputil_cl_util_pdf_source=>fields( lv_definition ).
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      lr_data = zabaputil_cl_util_pdf_source=>sample_data( lv_definition ).
      cl_abap_unit_assert=>assert_bound( act = lr_data
                                         msg = ls_sample-id ).
      ASSIGN lr_data->* TO <data>.


      lt_text = VALUE #( ( ls_form-header ) ( ls_form-footer ) ).
      LOOP AT ls_form-t_element ASSIGNING <element>.
        " a block names the components of a row: check( ) judges it
        IF <element>-block IS NOT INITIAL.
          CONTINUE.
        ENDIF.
        INSERT <element>-text INTO TABLE lt_text.
        IF <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-table.
          CONTINUE.
        ENDIF.
        lv_source = to_upper( <element>-source ).
        cl_abap_unit_assert=>assert_true(
            act = xsdbool( line_exists( lt_field[ path = lv_source kind = zabaputil_cl_util_pdf_form=>cs_field_kind-table ] ) )
            msg = |{ ls_sample-id }: { lv_source }| ).
        LOOP AT <element>-t_column ASSIGNING <column>.
          cl_abap_unit_assert=>assert_true(
              act = xsdbool( line_exists( lt_field[ path = to_upper( <column>-name ) kind = zabaputil_cl_util_pdf_form=>cs_field_kind-column parent = lv_source ] ) )
              msg = |{ ls_sample-id }: { lv_source }-{ <column>-name }| ).
        ENDLOOP.
      ENDLOOP.

      " nothing the form names that the class does not declare
      cl_abap_unit_assert=>assert_initial( act = zabaputil_cl_util_pdf_form=>check( val  = ls_form
                                                                          data = <data> )
                                           msg = ls_sample-id ).

      " a placeholder that is no field stays as it is written
      LOOP AT lt_text INTO lv_text.
        lv_resolved = zabaputil_cl_util_pdf_form=>resolve( val  = lv_text
                                                        data = <data> ).
        lv_resolved = replace( val = lv_resolved sub = `{page}` with = `` occ = 0 ).
        lv_resolved = replace( val = lv_resolved sub = `{pages}` with = `` occ = 0 ).
        cl_abap_unit_assert=>assert_false( act = xsdbool( lv_resolved CS `{` )
                                           msg = |{ ls_sample-id }: { lv_resolved }| ).
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD every_sample_prints.
    " with the sample values of its class, on one page, and its text reads
    " as the form again
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lr_data TYPE REF TO data.
    FIELD-SYMBOLS <data> TYPE data.
    DATA lo_pdf TYPE REF TO zabaputil_cl_util_pdf.
    DATA lv_file TYPE xstring.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample.
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      lr_data = zabaputil_cl_util_pdf_source=>sample_data( /z2ui5/cl_pdf_samples=>definition( ls_sample-id ) ).
      cl_abap_unit_assert=>assert_bound( act = lr_data
                                         msg = ls_sample-id ).
      ASSIGN lr_data->* TO <data>.
      lo_pdf = zabaputil_cl_util_pdf_form=>build( val  = ls_form
                                               data = <data> ).
      cl_abap_unit_assert=>assert_equals( exp = 1
                                          act = lo_pdf->page_count( )
                                          msg = ls_sample-id ).
      lv_file = lo_pdf->render( ).
      cl_abap_unit_assert=>assert_equals( exp = `255044462D`
                                          act = |{ lv_file(5) }|
                                          msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_equals(
          exp = ls_form
          act = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_form=>stringify( ls_form ) )
          msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD every_page_keeps_clear.
    " what stands on every page stands in a margin: on the second page the
    " flow, or a table that goes on, begins at the top margin - a sender
    " printed there would lie on its first row
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_bottom TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_found TYPE string.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample.
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      " the samples are A4 or smaller: what is below this is in the bottom margin
      lv_bottom = 297 - ls_form-margin_bottom.
      IF ls_form-format = `A5`.
        lv_bottom = 210 - ls_form-margin_bottom.
      ENDIF.
      IF ls_form-orientation = `L`.
        CONTINUE.
      ENDIF.
      LOOP AT ls_form-t_element ASSIGNING <element> WHERE every_page = abap_true.
        IF ( <element>-y + <element>-h > ls_form-margin_top OR <element>-y >= ls_form-margin_top ) AND <element>-y < lv_bottom
            AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-rect.
          lv_found = |{ lv_found } { ls_sample-id }/{ <element>-name }|.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
    cl_abap_unit_assert=>assert_initial( act = lv_found
                                         msg = lv_found ).
  ENDMETHOD.

  METHOD bank_details_are_made_up.
    " a sample is read by everybody: the account it names is nobody's. An
    " IBAN in a form is one of zeros, so that no real one is printed by
    " accident - and no text of a sample holds two letters and twenty digits
    " of another kind
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lv_text TYPE string.
    DATA lv_digits TYPE string.
    DATA lv_found TYPE string.
    DATA lv_at TYPE i.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample.
      lv_text = zabaputil_cl_util_pdf_form=>stringify( /z2ui5/cl_pdf_samples=>form( ls_sample-id ) ).
      lv_at = find( val = lv_text
                    sub = `IBAN DE` ).
      WHILE lv_at >= 0.
        lv_digits = condense( val  = substring( val = lv_text
                                                off = lv_at + 7
                                                len = nmin( val1 = 26
                                                            val2 = strlen( lv_text ) - lv_at - 7 ) )
                              from = ` `
                              to   = `` ).
        IF strlen( lv_digits ) >= 20 AND lv_digits(20) CN `0`.
          lv_found = |{ lv_found } { ls_sample-id }|.
        ENDIF.
        lv_at = find( val = lv_text
                      sub = `IBAN DE`
                      off = lv_at + 7 ).
      ENDWHILE.
    ENDLOOP.
    cl_abap_unit_assert=>assert_initial( act = lv_found
                                         msg = lv_found ).
  ENDMETHOD.

  METHOD what_a_form_can_do.
    " an invoice adds up per order and in total, over a page break, with
    " areas of three parts on every page and a first page of its own
    DATA ls_invoice TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_items TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_discount TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_parcel TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_fragile TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_packing TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_repeat TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA lv_in_block TYPE i.
    DATA ls_letter TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_body TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    ls_invoice = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-invoice_totals ).
    ls_items = ls_invoice-t_element[ name = `Items` ].
    cl_abap_unit_assert=>assert_equals( exp = VALUE string_table( ( `NETWR` ) ) act = ls_items-options-t_sum ).
    cl_abap_unit_assert=>assert_equals( exp = `AUBEL` act = ls_items-options-group ).
    cl_abap_unit_assert=>assert_true( ls_items-options-carry ).
    cl_abap_unit_assert=>assert_true( ls_invoice-first_page ).
    cl_abap_unit_assert=>assert_true( xsdbool( ls_invoice-footer_area-right CS `{pages}` ) ).
    ls_discount = ls_invoice-t_element[ name = `Discount` ].
    cl_abap_unit_assert=>assert_equals( exp = `DISCOUNT` act = ls_discount-condition ).

    " a parcel: the three symbologies besides Code 128, and a turned
    " warning that is there only when it applies
    ls_parcel = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-shipping_label ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( ls_parcel-t_element[ symbology = `QR` ] ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( ls_parcel-t_element[ symbology = `DATAMATRIX` ] ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( ls_parcel-t_element[ symbology = `EAN13` ] ) ) ).
    ls_fragile = ls_parcel-t_element[ name = `Fragile` ].
    cl_abap_unit_assert=>assert_equals( exp = 90 act = ls_fragile-angle ).
    cl_abap_unit_assert=>assert_equals( exp = `FRAGILE` act = ls_fragile-condition ).

    " a packing list: a block per package
    ls_packing = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-packing_list ).
    ls_repeat = ls_packing-t_element[ type = zabaputil_cl_util_pdf_form=>cs_type-repeat ].
    cl_abap_unit_assert=>assert_equals( exp = `T_PACKAGES` act = ls_repeat-source ).
    lv_in_block = 0.
    LOOP AT ls_packing-t_element TRANSPORTING NO FIELDS WHERE block = ls_repeat-name.
      lv_in_block = lv_in_block + 1.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = 4 act = lv_in_block ).

    " a letter on its paper - a PDF -, with markup and justified paragraphs
    ls_letter = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-letterhead ).
    cl_abap_unit_assert=>assert_equals( exp = `255044462D` act = |{ ls_letter-background(5) }| ).
    ls_body = ls_letter-t_element[ name = `Body` ].
    cl_abap_unit_assert=>assert_true( ls_body-markup ).
    cl_abap_unit_assert=>assert_equals( exp = `J` act = ls_body-align ).
  ENDMETHOD.

  METHOD unknown_is_the_first.
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>definition( /z2ui5/cl_pdf_samples=>cs_id-delivery )
                                        act = /z2ui5/cl_pdf_samples=>definition( `no such sample` ) ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery )
                                        act = /z2ui5/cl_pdf_samples=>form( `` ) ).
    " lower case is the same sample
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-letter )
                                        act = /z2ui5/cl_pdf_samples=>form( `letter` ) ).
  ENDMETHOD.

ENDCLASS.
