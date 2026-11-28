CLASS z2ui5_cl_pdf_editor DEFINITION PUBLIC.

  PUBLIC SECTION.

    " The editor of a PDF form (z2ui5_cl_pdf_form=>ty_s_form): the elements
    " of the form on the left, the properties of the selected one in the
    " middle, the printout on the right. Every change renders the form
    " again. A form that names a data class (z2ui5_if_pdf_data) is printed
    " with the sample values of that class, and its fields are offered for
    " a click; without one the placeholders show.
    "
    " A form is stored under its name with z2ui5_cl_pdf_db and printed with
    " z2ui5_cl_pdf_form=>render( val = load( `NAME` ) data = ls_data ).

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

    TYPES:
      BEGIN OF ty_s_saved,
        name  TYPE string,
        title TYPE string,
      END OF ty_s_saved.
    TYPES ty_t_saved TYPE STANDARD TABLE OF ty_s_saved WITH EMPTY KEY.

    " ONLY bound data here
    DATA ms_head   TYPE ty_s_head.
    DATA mt_list   TYPE ty_t_row.
    DATA ms_edit   TYPE ty_s_edit.
    DATA ms_show   TYPE ty_s_show.
    DATA mt_column TYPE z2ui5_cl_pdf_form=>ty_t_column.
    DATA mt_field  TYPE ty_t_field.
    DATA mt_saved  TYPE ty_t_saved.
    "! the printout as the HTML of the preview pane: an iframe whose source is
    "! the file as a data URI
    DATA mv_preview TYPE string.

    "! The form a name is stored under
    "! @parameter val | the name the form was saved with
    CLASS-METHODS load
      IMPORTING
        val           TYPE clike
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.

    "! The form as the editor holds it now
    METHODS form
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.

  PROTECTED SECTION.

    " the handle the forms are stored under in the table of z2ui5_cl_pdf_db
    CONSTANTS c_handle TYPE string VALUE `PDF_FORM`.

    DATA client      TYPE REF TO z2ui5_if_client.
    "! the printout as a data URI, what the download hands to the browser
    DATA mv_pdf      TYPE string.
    DATA mt_element  TYPE z2ui5_cl_pdf_form=>ty_t_element.
    "! the row of mt_element the properties show, 0 for none
    DATA mv_selected TYPE i.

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
    METHODS popup_open.

    METHODS on_event.
    METHODS on_event_element.
    METHODS on_event_form.

    "! The element list, the properties of the selected element and the printout
    METHODS refresh.
    METHODS preview
      IMPORTING
        data TYPE REF TO z2ui5_if_pdf_data.
    "! The properties on screen back into the selected element
    METHODS edit_store.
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
    METHODS form_save.
    METHODS form_list.

    METHODS model_init.
    "! A delivery note, to start with something that prints
    METHODS sample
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

    DATA(page) = view->ele( `Page`
        )->a( n = `title`           v = `PDF Form Editor`
        )->a( n = `enableScrolling` v = `false`
        )->a( n = `showNavButton`   b = client->check_app_prev_stack( )
        )->a( n = `navButtonPress`  v = client->_event_nav_app_leave( ) ).

    page->ele( `subHeader`
        )->ele( `OverflowToolbar`
            )->tag( `Label`
                )->a( n = `text`     v = `Form`
                )->a( n = `labelFor` v = `formName`
            )->tag( `Input`
                )->a( n = `id`          v = `formName`
                )->a( n = `value`       v = client->_bind( ms_head-name )
                )->a( n = `placeholder` v = `Name`
                )->a( n = `maxLength`   v = `32`
                )->a( n = `width`       v = `14rem`
            )->tag( `Button`
                )->a( n = `text`  v = `Save`
                )->a( n = `icon`  v = `sap-icon://save`
                )->a( n = `type`  v = `Emphasized`
                )->a( n = `press` v = client->_event( `SAVE` )
            )->tag( `Button`
                )->a( n = `text`  v = `Open`
                )->a( n = `icon`  v = `sap-icon://open-folder`
                )->a( n = `press` v = client->_event( `OPEN` )
            )->tag( `Button`
                )->a( n = `text`  v = `New`
                )->a( n = `icon`  v = `sap-icon://document`
                )->a( n = `press` v = client->_event( `NEW` )
            )->tag( `Button`
                )->a( n = `text`  v = `Sample`
                )->a( n = `press` v = client->_event( `SAMPLE` )
            )->tag( `ToolbarSpacer`
            )->tag( `Button`
                )->a( n = `text`  v = `Download PDF`
                )->a( n = `icon`  v = `sap-icon://download`
                )->a( n = `press` v = client->_event( `DOWNLOAD` ) ).

    DATA(splitter) = page->ele( n = `Splitter` ns = `l`
        )->a( n = `height` v = `100%` ).

    view_elements( splitter ).
    view_properties( splitter ).

    " the browser's own PDF viewer in an iframe. Not sap.m.PDFViewer: from
    " UI5 1.154 on at the latest it takes no data URI (its URL check refuses
    " the scheme and the iframe stays empty)
    splitter->tag( n = `HTML` ns = `core`
        )->a( n = `content` v = client->_bind( mv_preview ) ).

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
            )->a( n = `text`  v = `Space`
            )->a( n = `icon`  v = `sap-icon://add`
            )->a( n = `press` v = client->_event( `ADD_SPACE` )
        )->tag( `Button`
            )->a( n = `text`  v = `Page break`
            )->a( n = `icon`  v = `sap-icon://add`
            )->a( n = `press` v = client->_event( `ADD_PAGE_BREAK` ) ).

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
            )->a( n = `text` v = `Data class`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_head-data_class )
            )->a( n = `placeholder` v = `a class with z2ui5_if_pdf_data`
            )->a( n = `maxLength`   v = `30`
            )->a( n = `change`      v = client->_event( `APPLY` )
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

  METHOD popup_open.

    DATA(popup) = z2ui5_cl_ui5_view_builder=>factory(
        )->ele( n = `FragmentDefinition` ns = `core`
            )->a( n = `xmlns`      v = `sap.m`
            )->a( n = `xmlns:core` v = `sap.ui.core`

            )->ele( `Dialog`
                )->a( n = `title`        v = `Open a form`
                )->a( n = `contentWidth` v = `28rem`

                )->ele( `List`
                    )->a( n = `items`      v = client->_bind( mt_saved )
                    )->a( n = `noDataText` v = `No form has been saved yet`

                    )->ele( `items`

                        )->tag( `StandardListItem`
                            )->a( n = `title`       v = `{NAME}`
                            )->a( n = `description` v = `{TITLE}`
                            )->a( n = `type`        v = `Active`
                            )->a( n = `press`       v = client->_event(
                                                          val    = `LOAD`
                                                          arg    = `${NAME}`
                                                          s_ctrl = VALUE #( check_arg_literal = abap_false ) )

                    )->end(
                )->end(

                )->ele( `endButton`
                    )->tag( `Button`
                        )->a( n = `text`  v = `Cancel`
                        )->a( n = `press` v = client->follow_up_action( z2ui5_if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD on_event.

    " what the user typed is in the bound attributes: take it over first,
    " whatever the event is
    edit_store( ).

    DATA(event) = client->get_event( ).
    CASE event.
      WHEN `SELECT` OR `ADD_TEXT` OR `ADD_TABLE` OR `ADD_LINE` OR `ADD_RECT` OR `ADD_SPACE` OR `ADD_PAGE_BREAK`
          OR `DELETE` OR `UP` OR `DOWN` OR `COLUMN_ADD` OR `COLUMN_DELETE` OR `FIELD` OR `APPLY`.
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
        DATA(ls_new) = z2ui5_cl_pdf_form=>new_form( ).
        form_set( ls_new ).

      WHEN `SAMPLE`.
        form_set( sample( ) ).

      WHEN `SAVE`.
        form_save( ).

      WHEN `OPEN`.
        form_list( ).
        popup_open( ).

      WHEN `LOAD`.
        TRY.
            form_set( load( client->get_event_arg( ) ) ).
            client->popup_destroy( ).
          CATCH z2ui5_cx_pdf_error INTO DATA(lx_load).
            client->message_box_display( text = lx_load
                                         type = `error` ).
        ENDTRY.

      WHEN `DOWNLOAD`.
        DATA(lv_file) = ms_head-name.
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
        client->message_toast_display( lx_data->get_text( ) ).
    ENDTRY.

  ENDMETHOD.

  METHOD field_list.

    DATA ls_field TYPE ty_s_field.

    CLEAR mt_field.
    IF data IS NOT BOUND.
      RETURN.
    ENDIF.

    LOOP AT z2ui5_cl_pdf_form=>fields( data ) ASSIGNING FIELD-SYMBOL(<field>).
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

    ASSIGN mt_element[ mv_selected ] TO FIELD-SYMBOL(<element>).
    <element>-name = ms_edit-name.
    <element>-fixed = ms_edit-fixed.
    <element>-every_page = ms_edit-every_page.
    <element>-x = ms_edit-x.
    <element>-y = ms_edit-y.
    <element>-w = ms_edit-w.
    <element>-h = ms_edit-h.
    <element>-text = ms_edit-text.
    <element>-font = ms_edit-font.
    <element>-size = ms_edit-size.
    <element>-color = ms_edit-color.
    <element>-align = ms_edit-align.
    <element>-fill = ms_edit-fill.
    <element>-source = ms_edit-source.
    <element>-t_column = mt_column.

  ENDMETHOD.

  METHOD edit_load.

    CLEAR ms_edit.
    CLEAR ms_show.
    CLEAR mt_column.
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

    " a box is always at its position; a text or a line may be
    DATA(lv_fixed) = xsdbool( <element>-fixed = abap_true OR <element>-type = z2ui5_cl_pdf_form=>cs_type-rect ).

    ms_show-element = abap_true.
    CASE <element>-type.
      WHEN z2ui5_cl_pdf_form=>cs_type-text.
        ms_show-text = abap_true.
        ms_show-font = abap_true.
        ms_show-fixed = abap_true.
        ms_show-position = lv_fixed.
        ms_show-width = lv_fixed.
      WHEN z2ui5_cl_pdf_form=>cs_type-table.
        ms_show-font = abap_true.
        ms_show-table = abap_true.
      WHEN z2ui5_cl_pdf_form=>cs_type-line.
        ms_show-fixed = abap_true.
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
    mt_element = val-t_element.

    mv_selected = 0.
    IF mt_element IS NOT INITIAL.
      mv_selected = 1.
    ENDIF.
    refresh( ).

  ENDMETHOD.

  METHOD form_save.

    ms_head-name = to_upper( condense( ms_head-name ) ).
    IF ms_head-name IS INITIAL.
      client->message_box_display( text = `Give the form a name before you save it`
                                   type = `warning` ).
      RETURN.
    ENDIF.

    TRY.
        z2ui5_cl_pdf_db=>save( handle  = c_handle
                               handle2 = ms_head-name
                               data    = form( ) ).
        client->message_toast_display( |Form { ms_head-name } saved| ).
      CATCH z2ui5_cx_pdf_error INTO DATA(lx_save).
        client->message_box_display( text = lx_save
                                     type = `error` ).
    ENDTRY.

  ENDMETHOD.

  METHOD form_list.

    DATA ls_form  TYPE z2ui5_cl_pdf_form=>ty_s_form.
    DATA ls_saved TYPE ty_s_saved.

    CLEAR mt_saved.
    LOOP AT z2ui5_cl_pdf_db=>load_multi_by_handle( handle = c_handle ) ASSIGNING FIELD-SYMBOL(<db>).
      CLEAR ls_saved.
      ls_saved-name = <db>-handle2.
      " the title is in the form itself; a row that cannot be read is listed
      " by its name alone
      TRY.
          CLEAR ls_form.
          z2ui5_cl_pdf_context=>xml_parse( EXPORTING xml = <db>-data
                                           IMPORTING any = ls_form ).
          ls_saved-title = ls_form-title.
        CATCH cx_root ##NO_HANDLER.
      ENDTRY.
      INSERT ls_saved INTO TABLE mt_saved.
    ENDLOOP.
    SORT mt_saved BY name.

  ENDMETHOD.

  METHOD load.

    z2ui5_cl_pdf_db=>load_by_handle( EXPORTING handle  = c_handle
                                               handle2 = to_upper( condense( val ) )
                                     IMPORTING result  = result ).

  ENDMETHOD.

  METHOD model_init.

    form_set( sample( ) ).

  ENDMETHOD.

  METHOD sample.

    " the name of the demo class from a reference typed with it: in a
    " renamed installation it is the renamed class
    DATA lo_demo TYPE REF TO z2ui5_cl_pdf_data_demo.

    result = z2ui5_cl_pdf_form=>new_form( ).
    result-name = `DELIVERY_NOTE`.
    result-title = `Delivery note`.
    result-header = `Delivery note {VBELN}`.
    result-footer = `Page {page} of {pages}`.
    result-data_class = z2ui5_cl_pdf_context=>rtti_get_ref_type_name( lo_demo ).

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

ENDCLASS.
