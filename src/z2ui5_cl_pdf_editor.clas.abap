CLASS z2ui5_cl_pdf_editor DEFINITION PUBLIC.

  PUBLIC SECTION.

    " The editor of a PDF form (z2ui5_cl_pdf_form=>ty_s_form): the elements
    " of the form on the left, the properties of the selected one in the
    " middle, the printout on the right. Every change renders the form
    " again. A form that names a data class (z2ui5_if_pdf_data) is printed
    " with the sample values of that class, and its fields are offered for
    " a click; without one the placeholders show.
    "
    " A form with the absolute layout (z2ui5_cl_pdf_form=>ty_s_form-absolute)
    " is drawn instead: the third pane is then a canvas, the control
    " z2ui5_ccc.pdf.Designer, on which the elements are moved and resized
    " with the mouse. The canvas works on mt_design, the elements as flat
    " rows; whatever it changed is taken over before an event is handled.
    "
    " A form is a class: one that implements z2ui5_if_pdf_data, with the
    " data as its public attributes and the form as the text its method
    " get( ) returns. Open reads the form of the class named in the toolbar.
    "
    " Export shows the form as ABAP source - always a whole class: the one
    " that was imported, with the form of the moment in its get( ); or, for
    " a class the system has, one written from its public attributes; or,
    " for a form without a class, one whose attributes are the fields the
    " form names. Import takes the source of a class back: the fields come
    " from the declarations of its public section, the form from its
    " get( ). A class goes in, a class comes out, and it prints with
    " z2ui5_cl_pdf_form=>print( NEW zcl_my_form( ) ).

    INTERFACES z2ui5_if_app.

    " a length in mm or a size in points is written out as the packed number
    " z2ui5_cl_pdf_form=>ty_length is, so that it reads as a number where
    " the view binds it

    TYPES:
      BEGIN OF ty_s_head,
        name          TYPE string,
        title         TYPE string,
        format        TYPE string,
        orientation   TYPE string,
        margin_left   TYPE p LENGTH 8 DECIMALS 2,
        margin_top    TYPE p LENGTH 8 DECIMALS 2,
        margin_right  TYPE p LENGTH 8 DECIMALS 2,
        margin_bottom TYPE p LENGTH 8 DECIMALS 2,
        header        TYPE string,
        footer        TYPE string,
        data_class    TYPE string,
        absolute      TYPE abap_bool,
      END OF ty_s_head.

    TYPES:
      BEGIN OF ty_s_row,
        title     TYPE string,
        info      TYPE string,
        icon      TYPE string,
        highlight TYPE string,
      END OF ty_s_row.
    TYPES ty_t_row TYPE STANDARD TABLE OF ty_s_row WITH EMPTY KEY.

    TYPES:
      BEGIN OF ty_s_edit,
        type       TYPE string,
        name       TYPE string,
        fixed      TYPE abap_bool,
        every_page TYPE abap_bool,
        x          TYPE p LENGTH 8 DECIMALS 2,
        y          TYPE p LENGTH 8 DECIMALS 2,
        w          TYPE p LENGTH 8 DECIMALS 2,
        h          TYPE p LENGTH 8 DECIMALS 2,
        text       TYPE string,
        font       TYPE string,
        size       TYPE p LENGTH 8 DECIMALS 2,
        color      TYPE string,
        align      TYPE string,
        fill       TYPE string,
        source     TYPE string,
      END OF ty_s_edit.

    " which properties the selected element has
    TYPES:
      BEGIN OF ty_s_show,
        element  TYPE abap_bool,
        text     TYPE abap_bool,
        font     TYPE abap_bool,
        fixed    TYPE abap_bool,
        position TYPE abap_bool,
        width    TYPE abap_bool,
        height   TYPE abap_bool,
        fill     TYPE abap_bool,
        table    TYPE abap_bool,
      END OF ty_s_show.

    " a field of the data class, as the list offers it
    TYPES:
      BEGIN OF ty_s_field,
        path   TYPE string,
        kind   TYPE string,
        parent TYPE string,
        info   TYPE string,
        icon   TYPE string,
      END OF ty_s_field.
    TYPES ty_t_field TYPE STANDARD TABLE OF ty_s_field WITH EMPTY KEY.

    " an element as the canvas has it: one flat row, the columns of a table
    " as name|title|width|align, a line each
    TYPES:
      BEGIN OF ty_s_design,
        id         TYPE string,
        type       TYPE string,
        name       TYPE string,
        every_page TYPE abap_bool,
        x          TYPE p LENGTH 8 DECIMALS 2,
        y          TYPE p LENGTH 8 DECIMALS 2,
        w          TYPE p LENGTH 8 DECIMALS 2,
        h          TYPE p LENGTH 8 DECIMALS 2,
        text       TYPE string,
        font       TYPE string,
        size       TYPE p LENGTH 8 DECIMALS 2,
        color      TYPE string,
        align      TYPE string,
        fill       TYPE string,
        source     TYPE string,
        columns    TYPE string,
      END OF ty_s_design.
    TYPES ty_t_design TYPE STANDARD TABLE OF ty_s_design WITH EMPTY KEY.

    " what a placeholder shows on the canvas
    TYPES:
      BEGIN OF ty_s_value,
        path  TYPE string,
        value TYPE string,
      END OF ty_s_value.
    TYPES ty_t_value TYPE STANDARD TABLE OF ty_s_value WITH EMPTY KEY.

    " ONLY bound data here
    DATA ms_head   TYPE ty_s_head.
    DATA mt_list   TYPE ty_t_row.
    DATA ms_edit   TYPE ty_s_edit.
    DATA ms_show   TYPE ty_s_show.
    DATA mt_column TYPE z2ui5_cl_pdf_form=>ty_t_column.
    DATA mt_field  TYPE ty_t_field.
    DATA mt_design TYPE ty_t_design.
    DATA mt_value  TYPE ty_t_value.
    "! the printout as the HTML of the preview pane: an iframe whose source is
    "! the file as a data URI
    DATA mv_preview TYPE string.
    "! the method get( ) of the form, as the Code dialog shows it
    DATA mv_code    TYPE string.
    "! what was pasted into the Paste dialog
    DATA mv_paste   TYPE string.

    "! The form as the editor holds it now, as ABAP source: a whole class -
    "! the one that was imported, one written from the attributes of the
    "! class the system has, or one made for the fields the form names
    "! @parameter method_only | the method get( ) alone, for a class that exists
    METHODS code
      IMPORTING
        method_only   TYPE abap_bool DEFAULT abap_false
      RETURNING
        VALUE(result) TYPE string.

    "! The form as the editor holds it now
    METHODS form
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.

  PROTECTED SECTION.

    DATA client      TYPE REF TO z2ui5_if_client.
    "! the printout as a data URI, what the download hands to the browser
    DATA mv_pdf      TYPE string.
    DATA mt_element  TYPE z2ui5_cl_pdf_form=>ty_t_element.
    "! the row of mt_element the properties show, 0 for none
    DATA mv_selected TYPE i.
    "! the properties as they were put on screen: what differs was typed
    DATA ms_edit_sent   TYPE ty_s_edit.
    DATA mt_column_sent TYPE z2ui5_cl_pdf_form=>ty_t_column.
    "! the rows as they were handed to the canvas: what differs was drawn
    DATA mt_design_sent TYPE ty_t_design.
    "! an absolute form shows its printout instead of the canvas
    DATA mv_show_pdf    TYPE abap_bool.
    "! the source of the form's class, as it was imported - what Export
    "! hands back with the form of the moment
    DATA mv_source      TYPE string.
    "! the name of a class for a form that has none
    CONSTANTS c_class TYPE string VALUE `ZCL_MY_FORM`.

    METHODS view_display.
    METHODS view_elements
      IMPORTING
        parent TYPE REF TO z2ui5_cl_ui5_view_builder.
    METHODS view_properties
      IMPORTING
        parent TYPE REF TO z2ui5_cl_ui5_view_builder.
    METHODS view_form_properties
      IMPORTING
        parent TYPE REF TO z2ui5_cl_ui5_view_builder.
    METHODS view_columns
      IMPORTING
        parent TYPE REF TO z2ui5_cl_ui5_view_builder.
    METHODS popup_code
      IMPORTING
        method_only TYPE abap_bool.
    METHODS popup_paste.

    METHODS on_event.
    METHODS on_event_element.
    METHODS on_event_form.

    "! The element list, the properties of the selected element and the printout
    METHODS refresh.
    METHODS preview
      IMPORTING
        data TYPE REF TO z2ui5_if_pdf_data.
    "! What was typed into the properties, into the selected element
    METHODS edit_store.
    "! The elements as the rows of the canvas
    METHODS design_load.
    "! What was drawn on the canvas, into the elements
    METHODS design_store.
    METHODS design_columns
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_t_column.
    "! The selected element into the properties on screen
    METHODS edit_load.

    METHODS element_add
      IMPORTING
        type TYPE string.
    METHODS element_move
      IMPORTING
        offset TYPE i.

    "! A click on a field of the data class: a value goes into the selected
    "! text, a table becomes the source of a table element, a column is added
    METHODS field_use
      IMPORTING
        val TYPE i.
    "! The sample instance of the form's data class; unbound without one, and
    "! with a message when the class is none
    METHODS data_sample
      RETURNING
        VALUE(result) TYPE REF TO z2ui5_if_pdf_data.
    METHODS field_list
      IMPORTING
        data TYPE REF TO z2ui5_if_pdf_data.

    METHODS form_set
      IMPORTING
        val TYPE z2ui5_cl_pdf_form=>ty_s_form.
    "! The form of the class named in the toolbar
    METHODS form_open.
    "! The form of what is in the Paste dialog: a class, a method, a text
    METHODS form_paste.
    "! The source that was pasted is the source of the class in the toolbar
    METHODS source_applies
      RETURNING
        VALUE(result) TYPE abap_bool.

    METHODS model_init.
    "! The form of the demo class, to start with something that prints
    METHODS sample
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.
    "! The delivery note in the absolute layout, to start with something to draw on
    METHODS sample_absolute
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.

  PRIVATE SECTION.
ENDCLASS.


CLASS z2ui5_cl_pdf_editor IMPLEMENTATION.

  METHOD z2ui5_if_app~main.

    me->client = client.
    IF client->check_on_init( ).
      model_init( ).
      view_display( ).
    ELSEIF client->check_on_navigated( ).
      view_display( ).
    ELSEIF client->check_on_event( ).
      on_event( ).
    ENDIF.

  ENDMETHOD.

  METHOD view_display.

    DATA(view) = z2ui5_cl_ui5_view_builder=>factory(
        )->ele( n = `View` ns = `mvc`
            )->a( n = `xmlns`        v = `sap.m`
            )->a( n = `xmlns:mvc`    v = `sap.ui.core.mvc`
            )->a( n = `xmlns:core`   v = `sap.ui.core`
            )->a( n = `xmlns:l`      v = `sap.ui.layout`
            )->a( n = `xmlns:f`      v = `sap.ui.layout.form`
            )->a( n = `displayBlock` v = `true`
            )->a( n = `height`       v = `100%` ).

    " the canvas of an absolute form, unless its printout is asked for
    DATA(lv_canvas) = xsdbool( ms_head-absolute = abap_true AND mv_show_pdf = abap_false ).
    IF lv_canvas = abap_true.
      " the namespace of the designer control - only on a view that has one,
      " so that a system without its BSP still shows every other form
      z2ui5_cl_pdf_designer=>xmlns( view ).
    ENDIF.

    DATA(page) = view->ele( `Page`
        )->a( n = `title`           v = `PDF Form Editor`
        )->a( n = `enableScrolling` v = `false`
        )->a( n = `showNavButton`   b = client->check_app_prev_stack( )
        )->a( n = `navButtonPress`  v = client->_event_nav_app_leave( ) ).

    page->ele( `subHeader`
        )->ele( `OverflowToolbar`
            )->tag( `Label`
                )->a( n = `text`     v = `Class`
                )->a( n = `labelFor` v = `formClass`
            )->tag( `Input`
                )->a( n = `id`          v = `formClass`
                )->a( n = `value`       v = client->_bind( ms_head-data_class )
                )->a( n = `placeholder` v = `a class with z2ui5_if_pdf_data`
                )->a( n = `maxLength`   v = `30`
                )->a( n = `width`       v = `18rem`
                )->a( n = `change`      v = client->_event( `APPLY` )
            )->tag( `Button`
                )->a( n = `text`    v = `Open`
                )->a( n = `icon`    v = `sap-icon://open-folder`
                )->a( n = `tooltip` v = `Replace what is on screen with the form of the class`
                )->a( n = `press`   v = client->_event( `OPEN` )
            )->tag( `Button`
                )->a( n = `text`  v = `New`
                )->a( n = `icon`  v = `sap-icon://document`
                )->a( n = `press` v = client->_event( `NEW` )
            )->tag( `Button`
                )->a( n = `text`  v = `Sample`
                )->a( n = `press` v = client->_event( `SAMPLE` )
            )->tag( `Button`
                )->a( n = `text`  v = `Designer sample`
                )->a( n = `press` v = client->_event( `SAMPLE_ABSOLUTE` )
            )->tag( `ToolbarSpacer`
            )->tag( `Button`
                )->a( n = `text`    v = `Canvas`
                )->a( n = `icon`    v = `sap-icon://edit`
                )->a( n = `visible` b = xsdbool( ms_head-absolute = abap_true AND mv_show_pdf = abap_true )
                )->a( n = `press`   v = client->_event( `SHOW_CANVAS` )
            )->tag( `Button`
                )->a( n = `text`    v = `Printout`
                )->a( n = `icon`    v = `sap-icon://pdf-attachment`
                )->a( n = `visible` b = lv_canvas
                )->a( n = `press`   v = client->_event( `SHOW_PDF` )
            )->tag( `Button`
                )->a( n = `text`    v = `Import`
                )->a( n = `icon`    v = `sap-icon://upload`
                )->a( n = `tooltip` v = `Paste the source of a class: its fields and its form`
                )->a( n = `press`   v = client->_event( `PASTE` )
            )->tag( `Button`
                )->a( n = `text`    v = `Export`
                )->a( n = `icon`    v = `sap-icon://syntax`
                )->a( n = `type`    v = `Emphasized`
                )->a( n = `tooltip` v = `The form as an ABAP class, to copy`
                )->a( n = `press`   v = client->_event( `CODE` )
            )->tag( `Button`
                )->a( n = `text`  v = `Download PDF`
                )->a( n = `icon`  v = `sap-icon://download`
                )->a( n = `press` v = client->_event( `DOWNLOAD` ) ).

    DATA(splitter) = page->ele( n = `Splitter` ns = `l`
        )->a( n = `height` v = `100%` ).

    view_elements( splitter ).
    view_properties( splitter ).

    IF lv_canvas = abap_true.
      " the canvas draws mt_design and writes what the user made of it back
      " into it before it raises its event
      z2ui5_cl_pdf_designer=>render( view     = splitter
                                     form     = client->_bind( ms_head )
                                     elements = client->_bind( mt_design )
                                     values   = client->_bind( mt_value )
                                     change   = client->_event( `DESIGN` ) ).
    ELSE.
      " the browser's own PDF viewer in an iframe. Not sap.m.PDFViewer: from
      " UI5 1.154 on at the latest it takes no data URI (its URL check refuses
      " the scheme and the iframe stays empty)
      splitter->tag( n = `HTML` ns = `core`
          )->a( n = `content` v = client->_bind( mv_preview ) ).
    ENDIF.

    client->view_display( view->stringify( ) ).

  ENDMETHOD.

  METHOD view_elements.

    DATA(area) = parent->ele( `ScrollContainer`
        )->a( n = `height`     v = `100%`
        )->a( n = `vertical`   v = `true`
        )->a( n = `horizontal` v = `false` ).

    area->ele( `layoutData`
        )->tag( n = `SplitterLayoutData` ns = `l`
            )->a( n = `size`    v = `19rem`
            )->a( n = `minSize` v = `200` ).

    area->ele( `OverflowToolbar`
        )->tag( `Title`
            )->a( n = `text` v = `Elements`
        )->tag( `ToolbarSpacer`
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://navigation-up-arrow`
            )->a( n = `tooltip` v = `Move up`
            )->a( n = `enabled` v = client->_bind( ms_show-element )
            )->a( n = `press`   v = client->_event( `UP` )
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://navigation-down-arrow`
            )->a( n = `tooltip` v = `Move down`
            )->a( n = `enabled` v = client->_bind( ms_show-element )
            )->a( n = `press`   v = client->_event( `DOWN` )
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://delete`
            )->a( n = `tooltip` v = `Delete`
            )->a( n = `enabled` v = client->_bind( ms_show-element )
            )->a( n = `press`   v = client->_event( `DELETE` ) ).

    area->ele( `Toolbar`
        )->tag( `Button`
            )->a( n = `text`  v = `Text`
            )->a( n = `icon`  v = `sap-icon://add`
            )->a( n = `press` v = client->_event( `ADD_TEXT` )
        )->tag( `Button`
            )->a( n = `text`  v = `Table`
            )->a( n = `icon`  v = `sap-icon://add`
            )->a( n = `press` v = client->_event( `ADD_TABLE` )
        )->tag( `Button`
            )->a( n = `text`  v = `Line`
            )->a( n = `icon`  v = `sap-icon://add`
            )->a( n = `press` v = client->_event( `ADD_LINE` ) ).

    area->ele( `Toolbar`
        )->tag( `Button`
            )->a( n = `text`  v = `Box`
            )->a( n = `icon`  v = `sap-icon://add`
            )->a( n = `press` v = client->_event( `ADD_RECT` )
        )->tag( `Button`
            )->a( n = `text`    v = `Space`
            )->a( n = `icon`    v = `sap-icon://add`
            )->a( n = `visible` b = xsdbool( ms_head-absolute = abap_false )
            )->a( n = `press`   v = client->_event( `ADD_SPACE` )
        )->tag( `Button`
            )->a( n = `text`    v = `Page break`
            )->a( n = `icon`    v = `sap-icon://add`
            )->a( n = `visible` b = xsdbool( ms_head-absolute = abap_false )
            )->a( n = `press`   v = client->_event( `ADD_PAGE_BREAK` ) ).

    area->ele( `List`
        )->a( n = `items`      v = client->_bind( mt_list )
        )->a( n = `noDataText` v = `The form is empty - add an element`

        )->ele( `items`

            )->tag( `StandardListItem`
                )->a( n = `title`       v = `{TITLE}`
                )->a( n = `description` v = `{INFO}`
                )->a( n = `icon`        v = `{ICON}`
                )->a( n = `highlight`   v = `{HIGHLIGHT}`
                )->a( n = `type`        v = `Active`
                )->a( n = `press`       v = client->_event(
                                              val = `SELECT`
                                              arg = `$event.getSource().getBindingContext().getPath().split('/').pop()` ) ).

    area->ele( `Toolbar`
        )->tag( `Title`
            )->a( n = `text` v = `Data fields` ).

    area->ele( `List`
        )->a( n = `items`      v = client->_bind( mt_field )
        )->a( n = `noDataText` v = `Name a data class in the form properties`

        )->ele( `items`

            )->tag( `StandardListItem`
                )->a( n = `title`       v = `{PATH}`
                )->a( n = `description` v = `{INFO}`
                )->a( n = `icon`        v = `{ICON}`
                )->a( n = `type`        v = `Active`
                )->a( n = `press`       v = client->_event(
                                              val = `FIELD`
                                              arg = `$event.getSource().getBindingContext().getPath().split('/').pop()` ) ).

  ENDMETHOD.

  METHOD view_properties.

    DATA(area) = parent->ele( `ScrollContainer`
        )->a( n = `height`     v = `100%`
        )->a( n = `vertical`   v = `true`
        )->a( n = `horizontal` v = `false` ).

    area->ele( `layoutData`
        )->tag( n = `SplitterLayoutData` ns = `l`
            )->a( n = `size`    v = `24rem`
            )->a( n = `minSize` v = `240` ).

    DATA(content) = area->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable`      v = `true`
        )->a( n = `layout`        v = `ResponsiveGridLayout`
        )->a( n = `labelSpanXL`   v = `4`
        )->a( n = `labelSpanL`    v = `4`
        )->a( n = `labelSpanM`    v = `4`
        )->a( n = `labelSpanS`    v = `4`
        )->a( n = `columnsXL`     v = `1`
        )->a( n = `columnsL`      v = `1`
        )->a( n = `columnsM`      v = `1`

        )->ele( n = `content` ns = `f` ).

    content->tag( n = `Title` ns = `core`
        )->a( n = `text` v = `Element`
        )->tag( `Label`
            )->a( n = `text`    v = `Name`
            )->a( n = `visible` v = client->_bind( ms_show-element )
        )->tag( `Input`
            )->a( n = `value`   v = client->_bind( ms_edit-name )
            )->a( n = `visible` v = client->_bind( ms_show-element )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Text`
            )->a( n = `visible` v = client->_bind( ms_show-text )
        )->tag( `TextArea`
            )->a( n = `value`   v = client->_bind( ms_edit-text )
            )->a( n = `rows`    v = `4`
            )->a( n = `visible` v = client->_bind( ms_show-text )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Rows from`
            )->a( n = `visible` v = client->_bind( ms_show-table )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-source )
            )->a( n = `placeholder` v = `the table component of the data`
            )->a( n = `visible`     v = client->_bind( ms_show-table )
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Font`
            )->a( n = `visible` v = client->_bind( ms_show-font ) ).

    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( ms_edit-font )
        )->a( n = `visible`     v = client->_bind( ms_show-font )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Helvetica`
            )->a( n = `text` v = `Helvetica`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Helvetica-Bold`
            )->a( n = `text` v = `Helvetica Bold`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Helvetica-Oblique`
            )->a( n = `text` v = `Helvetica Oblique`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Times-Roman`
            )->a( n = `text` v = `Times`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Times-Bold`
            )->a( n = `text` v = `Times Bold`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Times-Italic`
            )->a( n = `text` v = `Times Italic`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Courier`
            )->a( n = `text` v = `Courier`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Courier-Bold`
            )->a( n = `text` v = `Courier Bold` ).

    content->tag( `Label`
        )->a( n = `text`    v = `Size (pt)`
        )->a( n = `visible` v = client->_bind( ms_show-font )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-size )
            )->a( n = `min`     v = `0`
            )->a( n = `max`     v = `200`
            )->a( n = `visible` v = client->_bind( ms_show-font )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Colour`
            )->a( n = `visible` v = client->_bind( ms_show-element )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-color )
            )->a( n = `placeholder` v = `RRGGBB`
            )->a( n = `maxLength`   v = `7`
            )->a( n = `visible`     v = client->_bind( ms_show-element )
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Fill colour`
            )->a( n = `visible` v = client->_bind( ms_show-fill )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-fill )
            )->a( n = `placeholder` v = `RRGGBB, empty for none`
            )->a( n = `maxLength`   v = `7`
            )->a( n = `visible`     v = client->_bind( ms_show-fill )
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Align`
            )->a( n = `visible` v = client->_bind( ms_show-text ) ).

    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( ms_edit-align )
        )->a( n = `visible`     v = client->_bind( ms_show-text )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `L`
            )->a( n = `text` v = `Left`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `C`
            )->a( n = `text` v = `Centre`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `R`
            )->a( n = `text` v = `Right` ).

    content->tag( `Label`
        )->a( n = `text`    v = `Position`
        )->a( n = `visible` v = client->_bind( ms_show-fixed )
        )->tag( `CheckBox`
            )->a( n = `text`     v = `fixed, not in the flow`
            )->a( n = `selected` v = client->_bind( ms_edit-fixed )
            )->a( n = `visible`  v = client->_bind( ms_show-fixed )
            )->a( n = `select`   v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Pages`
            )->a( n = `visible` v = client->_bind( ms_show-position )
        )->tag( `CheckBox`
            )->a( n = `text`     v = `on every page`
            )->a( n = `selected` v = client->_bind( ms_edit-every_page )
            )->a( n = `visible`  v = client->_bind( ms_show-position )
            )->a( n = `select`   v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `X / Y (mm)`
            )->a( n = `visible` v = client->_bind( ms_show-position )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-x )
            )->a( n = `visible` v = client->_bind( ms_show-position )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-y )
            )->a( n = `visible` v = client->_bind( ms_show-position )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Width (mm)`
            )->a( n = `visible` v = client->_bind( ms_show-width )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-w )
            )->a( n = `min`     v = `0`
            )->a( n = `visible` v = client->_bind( ms_show-width )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Height (mm)`
            )->a( n = `visible` v = client->_bind( ms_show-height )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-h )
            )->a( n = `min`     v = `0`
            )->a( n = `visible` v = client->_bind( ms_show-height )
            )->a( n = `change`  v = client->_event( `APPLY` ) ).

    view_columns( area ).
    view_form_properties( area ).

  ENDMETHOD.

  METHOD view_columns.

    DATA(table) = parent->ele( `Table`
        )->a( n = `items`   v = client->_bind( mt_column )
        )->a( n = `visible` v = client->_bind( ms_show-table ) ).

    table->ele( `headerToolbar`
        )->ele( `OverflowToolbar`
            )->tag( `Title`
                )->a( n = `text` v = `Columns`
            )->tag( `ToolbarSpacer`
            )->tag( `Button`
                )->a( n = `icon`    v = `sap-icon://add`
                )->a( n = `tooltip` v = `Add a column`
                )->a( n = `press`   v = client->_event( `COLUMN_ADD` ) ).

    table->ele( `columns`
        )->ele( `Column`
            )->tag( `Text`
                )->a( n = `text` v = `Field`
        )->end(
        )->ele( `Column`
            )->tag( `Text`
                )->a( n = `text` v = `Title`
        )->end(
        )->ele( `Column`
            )->a( n = `width` v = `5rem`
            )->tag( `Text`
                )->a( n = `text` v = `mm`
        )->end(
        )->ele( `Column`
            )->a( n = `width` v = `4.5rem`
            )->tag( `Text`
                )->a( n = `text` v = `Align`
        )->end(
        )->ele( `Column`
            )->a( n = `width` v = `3rem` ).

    DATA(cells) = table->ele( `items`
        )->ele( `ColumnListItem`
            )->ele( `cells` ).

    cells->tag( `Input`
        )->a( n = `value`  v = `{NAME}`
        )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`  v = `{TITLE}`
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`  v = `{WIDTH}`
            )->a( n = `type`   v = `Number`
            )->a( n = `change` v = client->_event( `APPLY` ) ).

    cells->ele( `Select`
        )->a( n = `selectedKey` v = `{ALIGN}`
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `L`
            )->a( n = `text` v = `L`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `C`
            )->a( n = `text` v = `C`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `R`
            )->a( n = `text` v = `R` ).

    cells->tag( `Button`
        )->a( n = `icon`    v = `sap-icon://delete`
        )->a( n = `type`    v = `Transparent`
        )->a( n = `tooltip` v = `Delete the column`
        )->a( n = `press`   v = client->_event(
                                  val = `COLUMN_DELETE`
                                  arg = `$event.getSource().getBindingContext().getPath().split('/').pop()` ) ).

  ENDMETHOD.

  METHOD view_form_properties.

    DATA(content) = parent->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable`      v = `true`
        )->a( n = `layout`        v = `ResponsiveGridLayout`
        )->a( n = `labelSpanXL`   v = `4`
        )->a( n = `labelSpanL`    v = `4`
        )->a( n = `labelSpanM`    v = `4`
        )->a( n = `labelSpanS`    v = `4`
        )->a( n = `columnsXL`     v = `1`
        )->a( n = `columnsL`      v = `1`
        )->a( n = `columnsM`      v = `1`

        )->ele( n = `content` ns = `f` ).

    content->tag( n = `Title` ns = `core`
        )->a( n = `text` v = `Form`
        )->tag( `Label`
            )->a( n = `text` v = `Title`
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-title )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Layout`
        )->tag( `CheckBox`
            )->a( n = `text`     v = `Absolute: drawn on a canvas`
            )->a( n = `selected` v = client->_bind( ms_head-absolute )
            )->a( n = `select`   v = client->_event( `LAYOUT` )
        )->tag( `Label`
            )->a( n = `text` v = `Page` ).

    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( ms_head-format )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `A4`
            )->a( n = `text` v = `A4`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `A5`
            )->a( n = `text` v = `A5`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `A3`
            )->a( n = `text` v = `A3`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `LETTER`
            )->a( n = `text` v = `Letter`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `LEGAL`
            )->a( n = `text` v = `Legal` ).

    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( ms_head-orientation )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `P`
            )->a( n = `text` v = `Portrait`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `L`
            )->a( n = `text` v = `Landscape` ).

    content->tag( `Label`
        )->a( n = `text` v = `Margins left / right (mm)`
        )->tag( `StepInput`
            )->a( n = `value`  v = client->_bind( ms_head-margin_left )
            )->a( n = `min`    v = `0`
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `StepInput`
            )->a( n = `value`  v = client->_bind( ms_head-margin_right )
            )->a( n = `min`    v = `0`
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Margins top / bottom (mm)`
        )->tag( `StepInput`
            )->a( n = `value`  v = client->_bind( ms_head-margin_top )
            )->a( n = `min`    v = `0`
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `StepInput`
            )->a( n = `value`  v = client->_bind( ms_head-margin_bottom )
            )->a( n = `min`    v = `0`
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Header`
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-header )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Footer`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_head-footer )
            )->a( n = `placeholder` v = `Page \{page\} of \{pages\}`
            )->a( n = `change`      v = client->_event( `APPLY` ) ).

  ENDMETHOD.

  METHOD popup_code.

    " what the source on screen is, and what to do with it
    DATA lv_hint TYPE string.
    IF method_only = abap_true.
      lv_hint = `The method get( ) alone: it is the whole form. Copy it into a class that exists.`.
    ELSEIF source_applies( ) = abap_true.
      lv_hint = `The class you imported, with the form as it is now. Replace the source of the class with it.`.
    ELSEIF ms_head-data_class IS NOT INITIAL AND mt_field IS NOT INITIAL.
      lv_hint = |{ ms_head-data_class }, written from its public attributes and the form. What else the class has - | &&
                `other methods, comments, its own type names - is not in it: import its source first to keep that, ` &&
                `or take the method alone.`.
    ELSE.
      lv_hint = `A class for this form: its attributes are the fields the form names. Create a class with this source.`.
    ENDIF.

    DATA(popup) = z2ui5_cl_ui5_view_builder=>factory(
        )->ele( n = `FragmentDefinition` ns = `core`
            )->a( n = `xmlns`      v = `sap.m`
            )->a( n = `xmlns:core` v = `sap.ui.core`

            )->ele( `Dialog`
                )->a( n = `title`        v = `Export: the form as an ABAP class`
                )->a( n = `contentWidth` v = `64rem`

                )->tag( `MessageStrip`
                    )->a( n = `text`     t = lv_hint
                    )->a( n = `type`     v = `Information`
                    )->a( n = `showIcon` v = `true`
                    )->a( n = `class`    v = `sapUiTinyMargin`
                )->tag( `TextArea`
                    )->a( n = `value`    v = client->_bind( mv_code )
                    )->a( n = `editable` v = `false`
                    )->a( n = `rows`     v = `22`
                    )->a( n = `width`    v = `100%`
                    )->a( n = `wrapping` v = `Off`

                )->ele( `buttons`
                    )->tag( `Button`
                        )->a( n = `text`  v = `Copy`
                        )->a( n = `icon`  v = `sap-icon://copy`
                        )->a( n = `type`  v = `Emphasized`
                        )->a( n = `press` v = client->_event( `CODE_COPY` )
                    )->tag( `Button`
                        )->a( n = `text`    v = `Method only`
                        )->a( n = `visible` b = xsdbool( method_only = abap_false )
                        )->a( n = `press`   v = client->_event( `CODE_METHOD` )
                    )->tag( `Button`
                        )->a( n = `text`    v = `Whole class`
                        )->a( n = `visible` b = method_only
                        )->a( n = `press`   v = client->_event( `CODE` )
                    )->tag( `Button`
                        )->a( n = `text`  v = `Close`
                        )->a( n = `press` v = client->follow_up_action( z2ui5_if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD popup_paste.

    DATA(popup) = z2ui5_cl_ui5_view_builder=>factory(
        )->ele( n = `FragmentDefinition` ns = `core`
            )->a( n = `xmlns`      v = `sap.m`
            )->a( n = `xmlns:core` v = `sap.ui.core`

            )->ele( `Dialog`
                )->a( n = `title`        v = `Import: the source of a class`
                )->a( n = `contentWidth` v = `64rem`

                )->tag( `TextArea`
                    )->a( n = `value`       v = client->_bind( mv_paste )
                    )->a( n = `placeholder` v = `A class, its method get( ), or the text of a form`
                    )->a( n = `rows`        v = `22`
                    )->a( n = `width`       v = `100%`
                    )->a( n = `wrapping`    v = `Off`

                )->ele( `beginButton`
                    )->tag( `Button`
                        )->a( n = `text`  v = `Import`
                        )->a( n = `type`  v = `Emphasized`
                        )->a( n = `press` v = client->_event( `PASTE_OPEN` )
                )->end(

                )->ele( `endButton`
                    )->tag( `Button`
                        )->a( n = `text`  v = `Cancel`
                        )->a( n = `press` v = client->follow_up_action( z2ui5_if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD on_event.

    " what the user drew and typed is in the bound attributes: take it over
    " first, whatever the event is. The canvas before the properties - it may
    " have removed the element they belong to
    design_store( ).
    edit_store( ).

    DATA(event) = client->get_event( ).
    CASE event.
      WHEN `SELECT` OR `ADD_TEXT` OR `ADD_TABLE` OR `ADD_LINE` OR `ADD_RECT` OR `ADD_SPACE` OR `ADD_PAGE_BREAK`
          OR `DELETE` OR `UP` OR `DOWN` OR `COLUMN_ADD` OR `COLUMN_DELETE` OR `FIELD` OR `APPLY` OR `DESIGN`.
        on_event_element( ).
        refresh( ).
      WHEN OTHERS.
        on_event_form( ).
    ENDCASE.

  ENDMETHOD.

  METHOD on_event_element.

    DATA lv_index TYPE i.

    CASE client->get_event( ).

      WHEN `SELECT`.
        " the position in the list, counted from 0
        lv_index = client->get_event_arg( ).
        mv_selected = lv_index + 1.

      WHEN `ADD_TEXT`.
        element_add( z2ui5_cl_pdf_form=>cs_type-text ).
      WHEN `ADD_TABLE`.
        element_add( z2ui5_cl_pdf_form=>cs_type-table ).
      WHEN `ADD_LINE`.
        element_add( z2ui5_cl_pdf_form=>cs_type-line ).
      WHEN `ADD_RECT`.
        element_add( z2ui5_cl_pdf_form=>cs_type-rect ).
      WHEN `ADD_SPACE`.
        element_add( z2ui5_cl_pdf_form=>cs_type-space ).
      WHEN `ADD_PAGE_BREAK`.
        element_add( z2ui5_cl_pdf_form=>cs_type-page_break ).

      WHEN `DELETE`.
        IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
          DELETE mt_element INDEX mv_selected.
          IF mv_selected > lines( mt_element ).
            mv_selected = lines( mt_element ).
          ENDIF.
        ENDIF.

      WHEN `FIELD`.
        lv_index = client->get_event_arg( ).
        field_use( lv_index + 1 ).

      WHEN `UP`.
        element_move( -1 ).
      WHEN `DOWN`.
        element_move( 1 ).

      WHEN `COLUMN_ADD`.
        IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
          ASSIGN mt_element[ mv_selected ] TO FIELD-SYMBOL(<element>).
          INSERT VALUE #( name  = `NAME`
                          title = `Title`
                          width = 0
                          align = `L` ) INTO TABLE <element>-t_column.
        ENDIF.

      WHEN `COLUMN_DELETE`.
        lv_index = client->get_event_arg( ).
        lv_index = lv_index + 1.
        IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
          ASSIGN mt_element[ mv_selected ] TO <element>.
          IF lv_index >= 1 AND lv_index <= lines( <element>-t_column ).
            DELETE <element>-t_column INDEX lv_index.
          ENDIF.
        ENDIF.

    ENDCASE.

    IF mv_selected < 0 OR mv_selected > lines( mt_element ).
      mv_selected = 0.
    ENDIF.

  ENDMETHOD.

  METHOD on_event_form.

    CASE client->get_event( ).

      WHEN `NEW`.
        " a new form has the layout of the one it replaces
        DATA(ls_new) = z2ui5_cl_pdf_form=>new_form( ).
        ls_new-absolute = ms_head-absolute.
        form_set( ls_new ).
        view_display( ).

      WHEN `SAMPLE`.
        TRY.
            CLEAR mv_source.
            form_set( sample( ) ).
            view_display( ).
          CATCH z2ui5_cx_pdf_error INTO DATA(lx_sample).
            client->message_box_display( text = lx_sample
                                         type = `error` ).
        ENDTRY.

      WHEN `SAMPLE_ABSOLUTE`.
        CLEAR mv_source.
        form_set( sample_absolute( ) ).
        view_display( ).

      WHEN `LAYOUT`.
        " the other layout is another third pane, and other buttons
        mv_show_pdf = abap_false.
        refresh( ).
        view_display( ).

      WHEN `SHOW_PDF`.
        mv_show_pdf = abap_true.
        refresh( ).
        view_display( ).

      WHEN `SHOW_CANVAS`.
        mv_show_pdf = abap_false.
        refresh( ).
        view_display( ).

      WHEN `OPEN`.
        form_open( ).

      WHEN `CODE`.
        mv_code = code( ).
        popup_code( abap_false ).

      WHEN `CODE_METHOD`.
        mv_code = code( abap_true ).
        popup_code( abap_true ).

      WHEN `CODE_COPY`.
        client->follow_up_action( val   = z2ui5_if_client=>cs_event-clipboard_copy
                                  t_arg = VALUE #( ( mv_code ) ) ).
        client->message_toast_display( `Copied` ).

      WHEN `PASTE`.
        CLEAR mv_paste.
        popup_paste( ).

      WHEN `PASTE_OPEN`.
        form_paste( ).

      WHEN `DOWNLOAD`.
        DATA(lv_file) = to_lower( ms_head-data_class ).
        IF lv_file IS INITIAL.
          lv_file = `form`.
        ENDIF.
        client->follow_up_action( val   = z2ui5_if_client=>cs_event-download_b64_file
                                  t_arg = VALUE #( ( mv_pdf )
                                                   ( |{ lv_file }.pdf| ) ) ).

    ENDCASE.

  ENDMETHOD.

  METHOD refresh.

    DATA ls_row TYPE ty_s_row.

    CLEAR mt_list.
    LOOP AT mt_element ASSIGNING FIELD-SYMBOL(<element>).
      CLEAR ls_row.
      ls_row-title = <element>-name.
      ls_row-highlight = `None`.
      IF sy-tabix = mv_selected.
        ls_row-highlight = `Information`.
      ENDIF.

      CASE <element>-type.
        WHEN z2ui5_cl_pdf_form=>cs_type-text.
          ls_row-icon = `sap-icon://text`.
          ls_row-info = <element>-text.
        WHEN z2ui5_cl_pdf_form=>cs_type-table.
          ls_row-icon = `sap-icon://table-view`.
          ls_row-info = |{ lines( <element>-t_column ) } columns from { <element>-source }|.
        WHEN z2ui5_cl_pdf_form=>cs_type-line.
          ls_row-icon = `sap-icon://less`.
          ls_row-info = `Line`.
        WHEN z2ui5_cl_pdf_form=>cs_type-rect.
          ls_row-icon = `sap-icon://border`.
          ls_row-info = |Box { <element>-w } x { <element>-h } mm|.
        WHEN z2ui5_cl_pdf_form=>cs_type-space.
          ls_row-icon = `sap-icon://resize-vertical`.
          ls_row-info = |Space { <element>-h } mm|.
        WHEN z2ui5_cl_pdf_form=>cs_type-page_break.
          ls_row-icon = `sap-icon://paging`.
          ls_row-info = `Page break`.
        WHEN OTHERS.
          ls_row-icon = `sap-icon://question-mark`.
          ls_row-info = <element>-type.
      ENDCASE.

      IF ls_row-title IS INITIAL.
        ls_row-title = ls_row-info.
        CLEAR ls_row-info.
      ENDIF.
      IF <element>-fixed = abap_true AND ls_row-info IS NOT INITIAL.
        ls_row-info = |{ ls_row-info } (fixed)|.
      ENDIF.
      INSERT ls_row INTO TABLE mt_list.
    ENDLOOP.

    edit_load( ).
    design_load( ).

    " one sample instance for both: the fields it offers and the printout
    DATA(li_data) = data_sample( ).
    field_list( li_data ).
    preview( li_data ).

  ENDMETHOD.

  METHOD preview.

    " the printout of the form as it is: with the sample values of its data
    " class, or without data, so that the placeholders show. A form that does
    " not print - a colour that is none - keeps the last printout on screen
    TRY.
        DATA(ls_form) = form( ).
        DATA lv_file TYPE xstring.
        IF data IS BOUND.
          lv_file = z2ui5_cl_pdf_form=>render( val  = ls_form
                                               data = data ).
        ELSE.
          lv_file = z2ui5_cl_pdf_form=>render( ls_form ).
        ENDIF.
        mv_pdf = `data:application/pdf;base64,` && z2ui5_cl_pdf_context=>conv_encode_x_base64( lv_file ).
        " base64 has no character that would end the attribute
        mv_preview = |<iframe title="Preview" style="width:100%;height:100%;border:none" src="{ mv_pdf }"></iframe>|.
      CATCH z2ui5_cx_pdf_error INTO DATA(lx_render).
        client->message_toast_display( lx_render->get_text( ) ).
    ENDTRY.

  ENDMETHOD.

  METHOD data_sample.

    ms_head-data_class = to_upper( condense( ms_head-data_class ) ).
    IF ms_head-data_class IS INITIAL.
      RETURN.
    ENDIF.

    TRY.
        result = z2ui5_cl_pdf_form=>data_sample( ms_head-data_class ).
      CATCH z2ui5_cx_pdf_error INTO DATA(lx_data).
        " a class that was pasted need not exist here: its source says
        " what its fields are, and the form prints its placeholders
        IF source_applies( ) = abap_false.
          client->message_toast_display( lx_data->get_text( ) ).
        ENDIF.
    ENDTRY.

  ENDMETHOD.

  METHOD field_list.

    DATA ls_field TYPE ty_s_field.

    DATA lt_field TYPE z2ui5_cl_pdf_form=>ty_t_field.

    CLEAR mt_field.
    CLEAR mt_value.
    IF data IS BOUND.
      lt_field = z2ui5_cl_pdf_form=>fields( data ).
    ELSEIF source_applies( ) = abap_true.
      " no instance, but the declarations of the class that was pasted
      lt_field = z2ui5_cl_pdf_source=>fields( mv_source ).
    ENDIF.

    LOOP AT lt_field ASSIGNING FIELD-SYMBOL(<field>).
      CLEAR ls_field.
      ls_field-path = <field>-path.
      ls_field-kind = <field>-kind.
      ls_field-parent = <field>-parent.
      CASE <field>-kind.
        WHEN z2ui5_cl_pdf_form=>cs_field_kind-table.
          ls_field-icon = `sap-icon://table-view`.
          ls_field-info = `Table`.
        WHEN z2ui5_cl_pdf_form=>cs_field_kind-column.
          ls_field-icon = `sap-icon://table-column`.
          ls_field-info = |Column of { <field>-parent }|.
        WHEN OTHERS.
          ls_field-icon = `sap-icon://tag`.
          ls_field-info = |\{{ <field>-path }\}|.
          " what the canvas shows in the place of the placeholder - without
          " an instance the placeholder itself
          IF data IS BOUND.
            INSERT VALUE #( path  = <field>-path
                            value = z2ui5_cl_pdf_form=>resolve( val  = ls_field-info
                                                                data = data ) ) INTO TABLE mt_value.
          ENDIF.
      ENDCASE.
      INSERT ls_field INTO TABLE mt_field.
    ENDLOOP.

  ENDMETHOD.

  METHOD field_use.

    DATA ls_column TYPE z2ui5_cl_pdf_form=>ty_s_column.

    IF val < 1 OR val > lines( mt_field ).
      RETURN.
    ENDIF.
    DATA(ls_field) = mt_field[ val ].

    " the selected element, when there is one
    DATA(lv_type) = ``.
    IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
      ASSIGN mt_element[ mv_selected ] TO FIELD-SYMBOL(<element>).
      lv_type = <element>-type.
    ENDIF.

    CASE ls_field-kind.

      WHEN z2ui5_cl_pdf_form=>cs_field_kind-value.
        IF lv_type <> z2ui5_cl_pdf_form=>cs_type-text.
          client->message_toast_display( `Select a text to put the field into` ).
          RETURN.
        ENDIF.
        <element>-text = |{ <element>-text }\{{ ls_field-path }\}|.

      WHEN z2ui5_cl_pdf_form=>cs_field_kind-table.
        " into the selected table, or into a new one behind the selection
        IF lv_type <> z2ui5_cl_pdf_form=>cs_type-table.
          element_add( z2ui5_cl_pdf_form=>cs_type-table ).
          ASSIGN mt_element[ mv_selected ] TO <element>.
        ENDIF.
        <element>-source = ls_field-path.
        CLEAR <element>-t_column.
        LOOP AT mt_field ASSIGNING FIELD-SYMBOL(<column>)
             WHERE kind = z2ui5_cl_pdf_form=>cs_field_kind-column AND parent = ls_field-path.
          ls_column-name = <column>-path.
          ls_column-title = <column>-path.
          ls_column-width = 0.
          ls_column-align = `L`.
          INSERT ls_column INTO TABLE <element>-t_column.
        ENDLOOP.

      WHEN z2ui5_cl_pdf_form=>cs_field_kind-column.
        IF lv_type <> z2ui5_cl_pdf_form=>cs_type-table.
          client->message_toast_display( `Select a table to add the column to` ).
          RETURN.
        ENDIF.
        IF <element>-source IS INITIAL.
          <element>-source = ls_field-parent.
        ENDIF.
        ls_column-name = ls_field-path.
        ls_column-title = ls_field-path.
        ls_column-width = 0.
        ls_column-align = `L`.
        INSERT ls_column INTO TABLE <element>-t_column.

    ENDCASE.

  ENDMETHOD.

  METHOD edit_store.

    IF mv_selected < 1 OR mv_selected > lines( mt_element ).
      RETURN.
    ENDIF.

    " only what differs from what was put on screen: the canvas may have
    " moved the element since, and a field nobody typed into would put it back
    ASSIGN mt_element[ mv_selected ] TO FIELD-SYMBOL(<element>).
    IF ms_edit-name <> ms_edit_sent-name.
      <element>-name = ms_edit-name.
    ENDIF.
    IF ms_edit-fixed <> ms_edit_sent-fixed.
      <element>-fixed = ms_edit-fixed.
    ENDIF.
    IF ms_edit-every_page <> ms_edit_sent-every_page.
      <element>-every_page = ms_edit-every_page.
    ENDIF.
    IF ms_edit-x <> ms_edit_sent-x.
      <element>-x = ms_edit-x.
    ENDIF.
    IF ms_edit-y <> ms_edit_sent-y.
      <element>-y = ms_edit-y.
    ENDIF.
    IF ms_edit-w <> ms_edit_sent-w.
      <element>-w = ms_edit-w.
    ENDIF.
    IF ms_edit-h <> ms_edit_sent-h.
      <element>-h = ms_edit-h.
    ENDIF.
    IF ms_edit-text <> ms_edit_sent-text.
      <element>-text = ms_edit-text.
    ENDIF.
    IF ms_edit-font <> ms_edit_sent-font.
      <element>-font = ms_edit-font.
    ENDIF.
    IF ms_edit-size <> ms_edit_sent-size.
      <element>-size = ms_edit-size.
    ENDIF.
    IF ms_edit-color <> ms_edit_sent-color.
      <element>-color = ms_edit-color.
    ENDIF.
    IF ms_edit-align <> ms_edit_sent-align.
      <element>-align = ms_edit-align.
    ENDIF.
    IF ms_edit-fill <> ms_edit_sent-fill.
      <element>-fill = ms_edit-fill.
    ENDIF.
    IF ms_edit-source <> ms_edit_sent-source.
      <element>-source = ms_edit-source.
    ENDIF.
    IF mt_column <> mt_column_sent.
      <element>-t_column = mt_column.
    ENDIF.

  ENDMETHOD.

  METHOD design_load.

    DATA ls_row TYPE ty_s_design.

    CLEAR mt_design.
    IF ms_head-absolute = abap_true.
      LOOP AT mt_element ASSIGNING FIELD-SYMBOL(<element>).
        CLEAR ls_row.
        " the row of the element: how it is found again when it comes back
        ls_row-id = |{ sy-tabix }|.
        ls_row-type = <element>-type.
        ls_row-name = <element>-name.
        ls_row-every_page = <element>-every_page.
        ls_row-x = <element>-x.
        ls_row-y = <element>-y.
        ls_row-w = <element>-w.
        ls_row-h = <element>-h.
        ls_row-text = <element>-text.
        ls_row-font = <element>-font.
        ls_row-size = <element>-size.
        ls_row-color = <element>-color.
        ls_row-align = <element>-align.
        ls_row-fill = <element>-fill.
        ls_row-source = <element>-source.
        LOOP AT <element>-t_column ASSIGNING FIELD-SYMBOL(<column>).
          IF ls_row-columns IS NOT INITIAL.
            ls_row-columns = ls_row-columns && |\n|.
          ENDIF.
          " a title cannot hold the two characters the row is written with
          DATA(lv_title) = translate( val  = <column>-title
                                      from = |\|\n|
                                      to   = `  ` ).
          ls_row-columns = ls_row-columns && |{ <column>-name }\|{ lv_title }\|{ <column>-width }\|{ <column>-align }|.
        ENDLOOP.
        INSERT ls_row INTO TABLE mt_design.
      ENDLOOP.
    ENDIF.
    mt_design_sent = mt_design.

  ENDMETHOD.

  METHOD design_store.

    DATA lt_element  TYPE z2ui5_cl_pdf_form=>ty_t_element.
    DATA ls_element  TYPE z2ui5_cl_pdf_form=>ty_s_element.
    DATA lv_index    TYPE i.
    DATA lv_selected TYPE i.

    " the rows are the canvas's while it is on screen, and they are news
    " only when they differ from the rows it was given
    IF ms_head-absolute = abap_false OR mv_show_pdf = abap_true OR mt_design = mt_design_sent.
      RETURN.
    ENDIF.

    LOOP AT mt_design ASSIGNING FIELD-SYMBOL(<row>).
      " a row that names an element is that element with what was drawn of
      " it - its image, which the canvas never had, stays. One without is new
      CLEAR ls_element.
      lv_index = 0.
      IF <row>-id IS NOT INITIAL AND <row>-id CO `0123456789`.
        lv_index = <row>-id.
      ENDIF.
      IF lv_index >= 1 AND lv_index <= lines( mt_element ).
        ls_element = mt_element[ lv_index ].
        IF lv_index = mv_selected.
          lv_selected = lines( lt_element ) + 1.
        ENDIF.
      ENDIF.
      ls_element-type = <row>-type.
      ls_element-name = <row>-name.
      ls_element-every_page = <row>-every_page.
      ls_element-x = <row>-x.
      ls_element-y = <row>-y.
      ls_element-w = <row>-w.
      ls_element-h = <row>-h.
      ls_element-text = <row>-text.
      ls_element-font = <row>-font.
      ls_element-size = <row>-size.
      ls_element-color = <row>-color.
      ls_element-align = <row>-align.
      ls_element-fill = <row>-fill.
      ls_element-source = <row>-source.
      ls_element-t_column = design_columns( <row>-columns ).
      INSERT ls_element INTO TABLE lt_element.
    ENDLOOP.

    " the properties on screen stay as they are: what was typed into them
    " is taken over next, for the element the selection followed
    mt_element = lt_element.
    mv_selected = lv_selected.

  ENDMETHOD.

  METHOD design_columns.

    DATA ls_column TYPE z2ui5_cl_pdf_form=>ty_s_column.
    DATA lv_width  TYPE string.

    DATA(lv_line_feed) = |\n|.
    SPLIT val AT lv_line_feed INTO TABLE DATA(lt_line).
    LOOP AT lt_line INTO DATA(lv_line).
      IF lv_line IS INITIAL.
        CONTINUE.
      ENDIF.
      CLEAR ls_column.
      CLEAR lv_width.
      SPLIT lv_line AT `|` INTO ls_column-name ls_column-title lv_width ls_column-align.
      TRY.
          ls_column-width = lv_width.
        CATCH cx_sy_conversion_error.
          ls_column-width = 0.
      ENDTRY.
      IF ls_column-align IS INITIAL.
        ls_column-align = `L`.
      ENDIF.
      INSERT ls_column INTO TABLE result.
    ENDLOOP.

  ENDMETHOD.

  METHOD edit_load.

    CLEAR ms_edit.
    CLEAR ms_show.
    CLEAR mt_column.
    CLEAR ms_edit_sent.
    CLEAR mt_column_sent.
    IF mv_selected < 1 OR mv_selected > lines( mt_element ).
      RETURN.
    ENDIF.

    ASSIGN mt_element[ mv_selected ] TO FIELD-SYMBOL(<element>).
    ms_edit-type = <element>-type.
    ms_edit-name = <element>-name.
    ms_edit-fixed = <element>-fixed.
    ms_edit-every_page = <element>-every_page.
    ms_edit-x = <element>-x.
    ms_edit-y = <element>-y.
    ms_edit-w = <element>-w.
    ms_edit-h = <element>-h.
    ms_edit-text = <element>-text.
    ms_edit-font = <element>-font.
    ms_edit-size = <element>-size.
    ms_edit-color = <element>-color.
    ms_edit-align = <element>-align.
    ms_edit-fill = <element>-fill.
    ms_edit-source = <element>-source.
    mt_column = <element>-t_column.
    ms_edit_sent = ms_edit.
    mt_column_sent = mt_column.

    " a box is always at its position; a text or a line may be, and in an
    " absolute form everything is
    DATA(lv_absolute) = ms_head-absolute.
    DATA(lv_fixed) = xsdbool( <element>-fixed = abap_true OR lv_absolute = abap_true
                              OR <element>-type = z2ui5_cl_pdf_form=>cs_type-rect ).
    DATA(lv_choice) = xsdbool( lv_absolute = abap_false ).

    ms_show-element = abap_true.
    CASE <element>-type.
      WHEN z2ui5_cl_pdf_form=>cs_type-text.
        ms_show-text = abap_true.
        ms_show-font = abap_true.
        ms_show-fixed = lv_choice.
        ms_show-position = lv_fixed.
        ms_show-width = lv_fixed.
      WHEN z2ui5_cl_pdf_form=>cs_type-table.
        ms_show-font = abap_true.
        ms_show-table = abap_true.
        ms_show-position = lv_absolute.
        ms_show-width = lv_absolute.
      WHEN z2ui5_cl_pdf_form=>cs_type-line.
        ms_show-fixed = lv_choice.
        ms_show-position = lv_fixed.
        ms_show-width = lv_fixed.
        ms_show-height = lv_fixed.
      WHEN z2ui5_cl_pdf_form=>cs_type-rect.
        ms_show-position = abap_true.
        ms_show-width = abap_true.
        ms_show-height = abap_true.
        ms_show-fill = abap_true.
      WHEN z2ui5_cl_pdf_form=>cs_type-space.
        ms_show-height = abap_true.
    ENDCASE.

  ENDMETHOD.

  METHOD element_add.

    DATA ls_element TYPE z2ui5_cl_pdf_form=>ty_s_element.

    ls_element-type = type.
    CASE type.
      WHEN z2ui5_cl_pdf_form=>cs_type-text.
        ls_element-text = `Text`.
        ls_element-font = `Helvetica`.
        ls_element-size = 10.
        ls_element-align = `L`.
      WHEN z2ui5_cl_pdf_form=>cs_type-table.
        ls_element-source = `T_ITEMS`.
        ls_element-font = `Helvetica`.
        ls_element-size = 9.
        ls_element-t_column = VALUE #( ( name = `POS`  title = `Pos`  width = 15 align = `R` )
                                       ( name = `TEXT` title = `Text` width = 0  align = `L` ) ).
      WHEN z2ui5_cl_pdf_form=>cs_type-rect.
        ls_element-fixed = abap_true.
        ls_element-x = 20.
        ls_element-y = 20.
        ls_element-w = 60.
        ls_element-h = 25.
      WHEN z2ui5_cl_pdf_form=>cs_type-space.
        ls_element-h = 5.
    ENDCASE.

    " on a canvas an element needs a place and a size to be seen: at the
    " top left of the page, to be dragged from there
    IF ms_head-absolute = abap_true.
      ls_element-x = ms_head-margin_left.
      ls_element-y = ms_head-margin_top.
      CASE type.
        WHEN z2ui5_cl_pdf_form=>cs_type-text.
          ls_element-w = 80.
          ls_element-h = 6.
        WHEN z2ui5_cl_pdf_form=>cs_type-table.
          ls_element-h = 20.
        WHEN z2ui5_cl_pdf_form=>cs_type-line.
          ls_element-w = 100.
        WHEN z2ui5_cl_pdf_form=>cs_type-rect.
          ls_element-fixed = abap_false.
      ENDCASE.
    ENDIF.

    " behind the selected element, or at the end
    IF mv_selected >= 1 AND mv_selected < lines( mt_element ).
      mv_selected = mv_selected + 1.
      INSERT ls_element INTO mt_element INDEX mv_selected.
    ELSE.
      INSERT ls_element INTO TABLE mt_element.
      mv_selected = lines( mt_element ).
    ENDIF.

  ENDMETHOD.

  METHOD element_move.

    DATA(lv_target) = mv_selected + offset.
    IF mv_selected < 1 OR mv_selected > lines( mt_element ) OR lv_target < 1 OR lv_target > lines( mt_element ).
      RETURN.
    ENDIF.

    DATA(ls_element) = mt_element[ mv_selected ].
    DELETE mt_element INDEX mv_selected.
    INSERT ls_element INTO mt_element INDEX lv_target.
    mv_selected = lv_target.

  ENDMETHOD.

  METHOD form.

    result-name = ms_head-name.
    result-title = ms_head-title.
    result-format = ms_head-format.
    result-orientation = ms_head-orientation.
    result-margin_left = ms_head-margin_left.
    result-margin_top = ms_head-margin_top.
    result-margin_right = ms_head-margin_right.
    result-margin_bottom = ms_head-margin_bottom.
    result-header = ms_head-header.
    result-footer = ms_head-footer.
    result-data_class = ms_head-data_class.
    result-absolute = ms_head-absolute.
    result-t_element = mt_element.

  ENDMETHOD.

  METHOD form_set.

    ms_head-name = val-name.
    ms_head-title = val-title.
    ms_head-format = val-format.
    ms_head-orientation = val-orientation.
    ms_head-margin_left = val-margin_left.
    ms_head-margin_top = val-margin_top.
    ms_head-margin_right = val-margin_right.
    ms_head-margin_bottom = val-margin_bottom.
    ms_head-header = val-header.
    ms_head-footer = val-footer.
    ms_head-data_class = val-data_class.
    ms_head-absolute = val-absolute.
    mt_element = val-t_element.
    mv_show_pdf = abap_false.

    mv_selected = 0.
    IF mt_element IS NOT INITIAL.
      mv_selected = 1.
    ENDIF.
    refresh( ).

  ENDMETHOD.

  METHOD form_open.

    ms_head-data_class = to_upper( condense( ms_head-data_class ) ).
    IF ms_head-data_class IS INITIAL.
      client->message_box_display( text = `Name the class of the form in the toolbar`
                                   type = `warning` ).
      RETURN.
    ENDIF.

    " created like the sample instance of the preview: only a class that
    " implements the interface, never one a name alone asks for
    TRY.
        DATA(li_data) = z2ui5_cl_pdf_form=>data_sample( ms_head-data_class ).
        DATA(ls_form) = z2ui5_cl_pdf_form=>form_of( li_data ).
        " the class of the system is the form now, not a source somebody pasted
        CLEAR mv_source.
        form_set( ls_form ).
        view_display( ).
      CATCH z2ui5_cx_pdf_error INTO DATA(lx_open).
        client->message_box_display( text = lx_open
                                     type = `error` ).
    ENDTRY.

  ENDMETHOD.

  METHOD form_paste.

    TRY.
        DATA(ls_form) = z2ui5_cl_pdf_form=>parse( z2ui5_cl_pdf_source=>form_text( mv_paste ) ).
      CATCH z2ui5_cx_pdf_error INTO DATA(lx_paste).
        client->message_box_display( text = lx_paste
                                     type = `error` ).
        RETURN.
    ENDTRY.

    " a whole class: it is the class of the form from now on, and what Code
    " hands back. A method or a text alone says nothing about a class - the
    " one in the toolbar stays
    DATA(lv_class) = z2ui5_cl_pdf_source=>class_name( mv_paste ).
    IF lv_class IS NOT INITIAL.
      mv_source = mv_paste.
      ms_head-data_class = lv_class.
    ENDIF.
    ls_form-data_class = ms_head-data_class.
    client->popup_destroy( ).
    form_set( ls_form ).
    view_display( ).

  ENDMETHOD.

  METHOD source_applies.

    result = xsdbool( mv_source IS NOT INITIAL AND ms_head-data_class IS NOT INITIAL
                      AND z2ui5_cl_pdf_source=>class_name( mv_source ) = to_upper( condense( ms_head-data_class ) ) ).

  ENDMETHOD.

  METHOD code.

    DATA li_data   TYPE REF TO z2ui5_if_pdf_data.
    DATA li_sample TYPE REF TO z2ui5_if_pdf_data.

    " the class is what names the form: its text does not
    DATA(ls_form) = form( ).
    CLEAR ls_form-name.
    CLEAR ls_form-data_class.
    DATA(lv_text) = z2ui5_cl_pdf_form=>stringify( ls_form ).

    " the name of the interface from a reference typed with it: in a renamed
    " installation it is the renamed interface
    DATA(lv_interface) = z2ui5_cl_pdf_context=>rtti_get_ref_type_name( li_data ).

    IF method_only = abap_true.
      result = z2ui5_cl_pdf_source=>method_get( text      = lv_text
                                                interface = lv_interface ).
      RETURN.
    ENDIF.

    " the class that was imported: its own source, with the form in it
    IF source_applies( ) = abap_true.
      result = z2ui5_cl_pdf_source=>with_form( val       = mv_source
                                               text      = lv_text
                                               interface = lv_interface ).
      RETURN.
    ENDIF.

    " a class the system has: written from what it shows of itself
    DATA(lv_class) = to_upper( condense( ms_head-data_class ) ).
    IF lv_class IS NOT INITIAL.
      TRY.
          li_sample = z2ui5_cl_pdf_form=>data_sample( lv_class ).
        CATCH z2ui5_cx_pdf_error ##NO_HANDLER.
          " no such class here: it is made for the form, below
      ENDTRY.
    ENDIF.
    IF li_sample IS BOUND.
      result = z2ui5_cl_pdf_source=>class_of_data( name      = lv_class
                                                   interface = lv_interface
                                                   data      = li_sample
                                                   text      = lv_text ).
      RETURN.
    ENDIF.

    " no class anywhere: one for the fields the form names
    IF lv_class IS INITIAL.
      lv_class = c_class.
    ENDIF.
    result = z2ui5_cl_pdf_source=>class_of_form( name      = lv_class
                                                 interface = lv_interface
                                                 form      = ls_form
                                                 text      = lv_text ).

  ENDMETHOD.

  METHOD model_init.

    form_set( sample( ) ).

  ENDMETHOD.

  METHOD sample.

    " the demo class is a form: its attributes, and the delivery note its
    " get( ) returns
    result = z2ui5_cl_pdf_form=>form_of( NEW z2ui5_cl_pdf_data_demo( ) ).

  ENDMETHOD.

  METHOD sample_absolute.

    DATA lo_demo TYPE REF TO z2ui5_cl_pdf_data_demo.

    result = z2ui5_cl_pdf_form=>new_form( ).
    result-name = `DELIVERY_NOTE_ABS`.
    result-title = `Delivery note`.
    result-footer = `Page {page} of {pages}`.
    result-data_class = z2ui5_cl_pdf_context=>rtti_get_ref_type_name( lo_demo ).
    result-absolute = abap_true.

    " the closing line and the rule stand below the table: they follow it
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

ENDCLASS.
