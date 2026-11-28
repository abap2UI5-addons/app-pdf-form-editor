CLASS ltcl_samples DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.

  PRIVATE SECTION.

    METHODS eighteen_samples        FOR TESTING.
    METHODS what_a_form_can_do      FOR TESTING.
    METHODS sales_and_finance       FOR TESTING.
    METHODS logistics_scan          FOR TESTING.
    METHODS every_sample_is_a_class FOR TESTING.
    METHODS every_form_fits_its_class FOR TESTING.
    METHODS every_sample_prints     FOR TESTING.
    METHODS unknown_is_the_first    FOR TESTING.

ENDCLASS.

CLASS ltcl_samples IMPLEMENTATION.

  METHOD eighteen_samples.
    DATA(lt_sample) = z2ui5_cl_pdf_samples=>list( ).
    cl_abap_unit_assert=>assert_equals( exp = 18 act = lines( lt_sample ) ).
    LOOP AT lt_sample INTO DATA(ls_sample).
      cl_abap_unit_assert=>assert_not_initial( ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( ls_sample-title ).
      cl_abap_unit_assert=>assert_not_initial( ls_sample-info ).
      cl_abap_unit_assert=>assert_true( act = xsdbool( `,Sales,Finance,Logistics,Office,` CS |,{ ls_sample-group },| )
                                        msg = ls_sample-group ).
    ENDLOOP.
    " two layouts: forms that flow and forms that are drawn
    DATA(ls_flow) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-delivery ).
    DATA(ls_drawn) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-invoice ).
    cl_abap_unit_assert=>assert_false( ls_flow-absolute ).
    cl_abap_unit_assert=>assert_true( ls_drawn-absolute ).
  ENDMETHOD.

  METHOD sales_and_finance.
    " the groups follow each other in the menu, each sample once
    DATA lt_group TYPE string_table.
    LOOP AT z2ui5_cl_pdf_samples=>list( ) INTO DATA(ls_sample).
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
    DATA(ls_dunning) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-dunning ).
    DATA(ls_items) = ls_dunning-t_element[ name = `Overdue items` ].
    DATA(ls_due) = ls_dunning-t_element[ name = `Total due` ].
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS`
                                        act = ls_items-source ).
    cl_abap_unit_assert=>assert_true( xsdbool( ls_due-text CS `{TOTAL_DUE}` ) ).
    DATA(ls_order) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-order_confirm ).
    DATA(ls_barcode) = ls_order-t_element[ type = z2ui5_cl_pdf_form=>cs_type-barcode ].
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}`
                                        act = ls_barcode-text ).
    " every sample of sales and finance carries the logo
    LOOP AT z2ui5_cl_pdf_samples=>list( ) INTO ls_sample
         WHERE group = z2ui5_cl_pdf_samples=>cs_group-sales OR group = z2ui5_cl_pdf_samples=>cs_group-finance.
      IF ls_sample-id CP `DELIVERY*`.
        CONTINUE.
      ENDIF.
      " as an element, or in the header of the first page
      DATA(ls_form) = z2ui5_cl_pdf_samples=>form( ls_sample-id ).
      cl_abap_unit_assert=>assert_true( act = xsdbool( line_exists( ls_form-t_element[ name = `Logo` ] )
                                                       OR ls_form-header_first-image IS NOT INITIAL )
                                        msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD logistics_scan.
    " the documents of a warehouse carry barcodes - the pallet label GS1
    " data, its SSCC last - and the logo, as bytes of a PNG
    DATA lv_barcodes TYPE i.
    LOOP AT z2ui5_cl_pdf_samples=>list( ) INTO DATA(ls_sample) WHERE group = `Logistics`.
      DATA(ls_form) = z2ui5_cl_pdf_samples=>form( ls_sample-id ).
      cl_abap_unit_assert=>assert_true(
          act = xsdbool( line_exists( ls_form-t_element[ type = z2ui5_cl_pdf_form=>cs_type-barcode ] ) )
          msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_true(
          act = xsdbool( line_exists( ls_form-t_element[ type = z2ui5_cl_pdf_form=>cs_type-image ] ) )
          msg = ls_sample-id ).
      LOOP AT ls_form-t_element TRANSPORTING NO FIELDS WHERE type = z2ui5_cl_pdf_form=>cs_type-barcode.
        lv_barcodes = lv_barcodes + 1.
      ENDLOOP.
    ENDLOOP.
    cl_abap_unit_assert=>assert_true( xsdbool( lv_barcodes >= 6 ) ).

    DATA(ls_label) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-pallet_label ).
    DATA(ls_last) = ls_label-t_element[ lines( ls_label-t_element ) ].
    cl_abap_unit_assert=>assert_equals( exp = `(00){SSCC}`
                                        act = ls_last-text ).
    cl_abap_unit_assert=>assert_equals( exp = `A5`
                                        act = ls_label-format ).

    DATA(lv_logo) = z2ui5_cl_pdf_samples=>logo( ).
    cl_abap_unit_assert=>assert_equals( exp = `89504E47`
                                        act = |{ lv_logo(4) }| ).
    DATA(lo_logo) = NEW z2ui5_cl_pdf_image( content  = lv_logo
                                            resource = `Im1` ).
    cl_abap_unit_assert=>assert_equals( exp = 160
                                        act = lo_logo->width( ) ).
  ENDMETHOD.

  METHOD every_sample_is_a_class.
    " a definition somebody can maintain: a class with the interface of a
    " form and fields, each sample its own
    DATA lt_name TYPE string_table.
    LOOP AT z2ui5_cl_pdf_samples=>list( ) INTO DATA(ls_sample).
      DATA(lv_definition) = z2ui5_cl_pdf_samples=>definition( ls_sample-id ).
      DATA(lv_name) = z2ui5_cl_pdf_source=>class_name( lv_definition ).
      cl_abap_unit_assert=>assert_not_initial( act = lv_name
                                               msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_false( act = xsdbool( line_exists( lt_name[ table_line = lv_name ] ) )
                                         msg = lv_name ).
      INSERT lv_name INTO TABLE lt_name.
      cl_abap_unit_assert=>assert_true( act = z2ui5_cl_pdf_source=>has_interface( lv_definition )
                                        msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( act = z2ui5_cl_pdf_source=>fields( lv_definition )
                                               msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_equals( exp = lv_definition
                                          act = z2ui5_cl_pdf_source=>definition( lv_definition )
                                          msg = ls_sample-id ).
      " nothing the check of a definition has to say about it
      cl_abap_unit_assert=>assert_initial( act = z2ui5_cl_pdf_source=>check( lv_definition )
                                           msg = ls_sample-id ).
      " no line a source could not hold, nothing a system would trim
      DATA(lv_line_feed) = |\n|.
      SPLIT lv_definition AT lv_line_feed INTO TABLE DATA(lt_line).
      LOOP AT lt_line INTO DATA(lv_line).
        cl_abap_unit_assert=>assert_true( act = xsdbool( strlen( lv_line ) <= 100 )
                                          msg = lv_line ).
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD every_form_fits_its_class.
    " what a form names, its class declares: every placeholder a value,
    " every table a table, every column a column of it
    LOOP AT z2ui5_cl_pdf_samples=>list( ) INTO DATA(ls_sample).
      DATA(lv_definition) = z2ui5_cl_pdf_samples=>definition( ls_sample-id ).
      DATA(lt_field) = z2ui5_cl_pdf_source=>fields( lv_definition ).
      DATA(ls_form) = z2ui5_cl_pdf_samples=>form( ls_sample-id ).
      DATA(lr_data) = z2ui5_cl_pdf_source=>sample_data( lv_definition ).
      cl_abap_unit_assert=>assert_bound( act = lr_data
                                         msg = ls_sample-id ).
      ASSIGN lr_data->* TO FIELD-SYMBOL(<data>).


      DATA(lt_text) = VALUE string_table( ( ls_form-header ) ( ls_form-footer ) ).
      LOOP AT ls_form-t_element ASSIGNING FIELD-SYMBOL(<element>).
        " a block names the components of a row: check( ) judges it
        IF <element>-block IS NOT INITIAL.
          CONTINUE.
        ENDIF.
        INSERT <element>-text INTO TABLE lt_text.
        IF <element>-type <> z2ui5_cl_pdf_form=>cs_type-table.
          CONTINUE.
        ENDIF.
        DATA(lv_source) = to_upper( <element>-source ).
        cl_abap_unit_assert=>assert_true(
            act = xsdbool( line_exists( lt_field[ path = lv_source
                                                  kind = z2ui5_cl_pdf_form=>cs_field_kind-table ] ) )
            msg = |{ ls_sample-id }: { lv_source }| ).
        LOOP AT <element>-t_column ASSIGNING FIELD-SYMBOL(<column>).
          cl_abap_unit_assert=>assert_true(
              act = xsdbool( line_exists( lt_field[ path   = to_upper( <column>-name )
                                                    kind   = z2ui5_cl_pdf_form=>cs_field_kind-column
                                                    parent = lv_source ] ) )
              msg = |{ ls_sample-id }: { lv_source }-{ <column>-name }| ).
        ENDLOOP.
      ENDLOOP.

      " nothing the form names that the class does not declare
      cl_abap_unit_assert=>assert_initial( act = z2ui5_cl_pdf_form=>check( val  = ls_form
                                                                          data = <data> )
                                           msg = ls_sample-id ).

      " a placeholder that is no field stays as it is written
      LOOP AT lt_text INTO DATA(lv_text).
        DATA(lv_resolved) = z2ui5_cl_pdf_form=>resolve( val  = lv_text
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
    LOOP AT z2ui5_cl_pdf_samples=>list( ) INTO DATA(ls_sample).
      DATA(ls_form) = z2ui5_cl_pdf_samples=>form( ls_sample-id ).
      DATA(lr_data) = z2ui5_cl_pdf_source=>sample_data( z2ui5_cl_pdf_samples=>definition( ls_sample-id ) ).
      ASSIGN lr_data->* TO FIELD-SYMBOL(<data>).
      DATA(lo_pdf) = z2ui5_cl_pdf_form=>build( val  = ls_form
                                               data = <data> ).
      cl_abap_unit_assert=>assert_equals( exp = 1
                                          act = lo_pdf->page_count( )
                                          msg = ls_sample-id ).
      DATA(lv_file) = lo_pdf->render( ).
      cl_abap_unit_assert=>assert_equals( exp = `255044462D`
                                          act = |{ lv_file(5) }|
                                          msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_equals(
          exp = ls_form
          act = z2ui5_cl_pdf_form=>parse( z2ui5_cl_pdf_form=>stringify( ls_form ) )
          msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD what_a_form_can_do.
    " an invoice adds up per order and in total, over a page break, with
    " areas of three parts on every page and a first page of its own
    DATA(ls_invoice) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-invoice_totals ).
    DATA(ls_items) = ls_invoice-t_element[ name = `Items` ].
    cl_abap_unit_assert=>assert_equals( exp = VALUE string_table( ( `NETWR` ) ) act = ls_items-options-t_sum ).
    cl_abap_unit_assert=>assert_equals( exp = `AUBEL` act = ls_items-options-group ).
    cl_abap_unit_assert=>assert_true( ls_items-options-carry ).
    cl_abap_unit_assert=>assert_true( ls_invoice-first_page ).
    cl_abap_unit_assert=>assert_true( xsdbool( ls_invoice-footer_area-right CS `{pages}` ) ).
    DATA(ls_discount) = ls_invoice-t_element[ name = `Discount` ].
    cl_abap_unit_assert=>assert_equals( exp = `DISCOUNT` act = ls_discount-condition ).

    " a parcel: the three symbologies besides Code 128, and a turned
    " warning that is there only when it applies
    DATA(ls_parcel) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-shipping_label ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( ls_parcel-t_element[ symbology = `QR` ] ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( ls_parcel-t_element[ symbology = `DATAMATRIX` ] ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( ls_parcel-t_element[ symbology = `EAN13` ] ) ) ).
    DATA(ls_fragile) = ls_parcel-t_element[ name = `Fragile` ].
    cl_abap_unit_assert=>assert_equals( exp = 90 act = ls_fragile-angle ).
    cl_abap_unit_assert=>assert_equals( exp = `FRAGILE` act = ls_fragile-condition ).

    " a packing list: a block per package
    DATA(ls_packing) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-packing_list ).
    DATA(ls_repeat) = ls_packing-t_element[ type = z2ui5_cl_pdf_form=>cs_type-repeat ].
    cl_abap_unit_assert=>assert_equals( exp = `T_PACKAGES` act = ls_repeat-source ).
    DATA(lv_in_block) = 0.
    LOOP AT ls_packing-t_element TRANSPORTING NO FIELDS WHERE block = ls_repeat-name.
      lv_in_block = lv_in_block + 1.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = 4 act = lv_in_block ).

    " a letter on its paper - a PDF -, with markup and justified paragraphs
    DATA(ls_letter) = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-letterhead ).
    cl_abap_unit_assert=>assert_equals( exp = `255044462D` act = |{ ls_letter-background(5) }| ).
    DATA(ls_body) = ls_letter-t_element[ name = `Body` ].
    cl_abap_unit_assert=>assert_true( ls_body-markup ).
    cl_abap_unit_assert=>assert_equals( exp = `J` act = ls_body-align ).
  ENDMETHOD.

  METHOD unknown_is_the_first.
    cl_abap_unit_assert=>assert_equals( exp = z2ui5_cl_pdf_samples=>definition( z2ui5_cl_pdf_samples=>cs_id-delivery )
                                        act = z2ui5_cl_pdf_samples=>definition( `no such sample` ) ).
    cl_abap_unit_assert=>assert_equals( exp = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-delivery )
                                        act = z2ui5_cl_pdf_samples=>form( `` ) ).
    " lower case is the same sample
    cl_abap_unit_assert=>assert_equals( exp = z2ui5_cl_pdf_samples=>form( z2ui5_cl_pdf_samples=>cs_id-letter )
                                        act = z2ui5_cl_pdf_samples=>form( `letter` ) ).
  ENDMETHOD.

ENDCLASS.
