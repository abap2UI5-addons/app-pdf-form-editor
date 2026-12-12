CLASS /z2ui5/cl_pdf_editor DEFINITION PUBLIC.

  PUBLIC SECTION.

    " The editor of a PDF form (zabaputil_cl_util_pdf_form=>ty_s_form): the elements
    " of the form on the left, the properties of the selected one in the
    " middle, the printout on the right. Every change renders the form
    " again. A form that names a data class (zabaputil_if_util_pdf_data) is printed
    " with the sample values of that class, and its fields are offered for
    " a click; without one the placeholders show.
    "
    " A form with the absolute layout (zabaputil_cl_util_pdf_form=>ty_s_form-absolute)
    " is drawn instead: the third pane is then a canvas, the control
    " z2ui5_cci.cc.PdfDesigner of abap2UI5-addons/custom-controls, on which
    " the elements are moved and resized
    " with the mouse. The canvas works on mt_design, the elements as flat
    " rows; whatever it changed is taken over before an event is handled.
    "
    " A form is a class: one that implements zabaputil_if_util_pdf_data, with the
    " data as its public attributes and the form as the text its method
    " get( ) returns. The editor works on its source, like a playground:
    "
    " - the definition part of the class is in a code editor on the left,
    "   and is the model: the fields a form can name are read from its
    "   declarations, and the preview prints with sample values for them.
    "   The class need not exist anywhere
    " - Samples starts from one of the forms of z2ui5_cl_pdf_samples,
    "   Import from the source of a class somebody pastes
    " - Export shows the whole class - the definition as it is, and an
    "   implementation with the form in get( ) - and the statements that
    "   print it: zabaputil_cl_util_pdf_form=>print( NEW zcl_my_form( ) ).
    "
    " Nothing is stored on the system: a form leaves the editor as source
    " and comes back as source. The browser keeps a draft - the class as
    " Export would show it - and the editor takes it up again when it starts.

    INTERFACES /z2ui5/if_app.

    " a length in mm or a size in points is written out as the packed number
    " zabaputil_cl_util_pdf_form=>ty_length is, so that it reads as a number where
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
        "! the three parts of the header and footer areas, and of those of the
        "! first page (first_page)
        header_left   TYPE string,
        header_center TYPE string,
        header_right  TYPE string,
        footer_left   TYPE string,
        footer_center TYPE string,
        footer_right  TYPE string,
        first_page    TYPE abap_bool,
        first_header_left   TYPE string,
        first_header_center TYPE string,
        first_header_right  TYPE string,
        first_footer_left   TYPE string,
        first_footer_center TYPE string,
        first_footer_right  TYPE string,
        "! the space around a paragraph of the flow, in mm, and the lines of
        "! a paragraph kept together at a page break
        space_before  TYPE p LENGTH 8 DECIMALS 2,
        space_after   TYPE p LENGTH 8 DECIMALS 2,
        keep_lines    TYPE i,
        pdfa          TYPE abap_bool,
        "! from right to left: the tables mirrored, the texts at the right
        rtl           TYPE abap_bool,
        "! what the form carries besides its elements, as the editor says it
        font_info       TYPE string,
        background_info TYPE string,
        has_font        TYPE abap_bool,
        has_background  TYPE abap_bool,
      END OF ty_s_head.

    TYPES:
      BEGIN OF ty_s_row,
        title     TYPE string,
        info      TYPE string,
        icon      TYPE string,
        highlight TYPE string,
        "! a placeholder of the element that is no field of the class
        status    TYPE string,
        "! None, or Warning when there is one
        state     TYPE string,
        warn      TYPE abap_bool,
        "! the row the properties show
        selected  TYPE abap_bool,
        "! printed once per row of a block: shown below it, moved in
        indent    TYPE abap_bool,
        "! ticked, while several rows are selected at once
        mark      TYPE abap_bool,
        "! not printed for now: the eye of the row, and what it says
        eye       TYPE string,
        eye_tip   TYPE string,
      END OF ty_s_row.
    TYPES ty_t_row TYPE STANDARD TABLE OF ty_s_row WITH DEFAULT KEY.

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
        "! of an image: what the form carries, as the editor says it
        image_info TYPE string,
        condition  TYPE string,
        block      TYPE string,
        markup     TYPE abap_bool,
        angle      TYPE p LENGTH 8 DECIMALS 2,
        opacity    TYPE p LENGTH 8 DECIMALS 2,
        radius     TYPE p LENGTH 8 DECIMALS 2,
        bookmark   TYPE i,
        symbology  TYPE string,
        "! of a table: the components added up, comma separated
        sum        TYPE string,
        total_text TYPE string,
        group      TYPE string,
        carry      TYPE abap_bool,
        zebra      TYPE string,
        border     TYPE string,
        header_fill TYPE string,
        "! of a table and of HTML: from right to left
        rtl        TYPE abap_bool,
        "! the font as its parts: Helvetica, Times or Courier - bold, italic
        family     TYPE string,
        bold       TYPE abap_bool,
        italic     TYPE abap_bool,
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
        align    TYPE abap_bool,
        image    TYPE abap_bool,
        "! an image that carries its bytes, which can be removed
        bytes    TYPE abap_bool,
        barcode  TYPE abap_bool,
        "! the element names what the class does not have
        unknown  TYPE abap_bool,
        "! the table a table or a REPEAT element takes its rows from
        rows     TYPE abap_bool,
        "! printed only when a field is filled; part of a repeated block
        condition TYPE abap_bool,
        block    TYPE abap_bool,
        markup   TYPE abap_bool,
        bookmark TYPE abap_bool,
        "! a text that is HTML; what can run from right to left
        html     TYPE abap_bool,
        rtl      TYPE abap_bool,
        "! turned and transparent, at a fixed position
        rotate   TYPE abap_bool,
        radius   TYPE abap_bool,
        color    TYPE abap_bool,
        "! no element is selected: the pane says what to do
        empty    TYPE abap_bool,
        "! the groups of the properties that have something to show: how it
        "! looks, where it stands, and what only some forms need
        look     TYPE abap_bool,
        place    TYPE abap_bool,
        more     TYPE abap_bool,
        "! a text the fields of the class can be put into
        insert   TYPE abap_bool,
        "! a placeholder the class can be given an attribute for
        declare  TYPE abap_bool,
        "! an amount or a quantity is inserted: the field of its currency or unit
        ref      TYPE abap_bool,
      END OF ty_s_show.

    " what Check lists: a text, and the element it is about - 0 for the
    " class and for the header and the footer of the form
    TYPES:
      BEGIN OF ty_s_problem,
        text    TYPE string,
        info    TYPE string,
        icon    TYPE string,
        element TYPE i,
        "! CLASS or FORM, where no element is named
        target  TYPE string,
      END OF ty_s_problem.
    TYPES ty_t_problem TYPE STANDARD TABLE OF ty_s_problem WITH DEFAULT KEY.

    " a form to start from, as the dialog Samples lists it
    TYPES:
      BEGIN OF ty_s_gallery,
        id       TYPE string,
        title    TYPE string,
        info     TYPE string,
        selected TYPE abap_bool,
      END OF ty_s_gallery.
    TYPES ty_t_gallery TYPE STANDARD TABLE OF ty_s_gallery WITH DEFAULT KEY.

    " which of the two contents of the middle pane is on screen
    TYPES:
      BEGIN OF ty_s_pane,
        element TYPE abap_bool,
        form    TYPE abap_bool,
      END OF ty_s_pane.

    " a field of the data class, as the list offers it
    TYPES:
      BEGIN OF ty_s_field,
        path   TYPE string,
        kind   TYPE string,
        parent TYPE string,
        info   TYPE string,
        icon   TYPE string,
      END OF ty_s_field.
    TYPES ty_t_field TYPE STANDARD TABLE OF ty_s_field WITH DEFAULT KEY.

    " an element as the canvas has it: one flat row, the columns of a table
    " as name|title|width|align, a line each - and what a placeholder shows
    " there. The types of the control, PdfDesigner of custom-controls
    TYPES ty_s_design TYPE /z2ui5/cl_cci_pdf_designer=>ty_s_element.
    TYPES ty_t_design TYPE /z2ui5/cl_cci_pdf_designer=>ty_t_element.
    TYPES ty_t_value TYPE /z2ui5/cl_cci_pdf_designer=>ty_t_value.

    " the draft in the storage of the browser, as the control z2ui5.cc.Storage
    " reads it and the frontend action STORE_DATA writes it
    TYPES:
      BEGIN OF ty_s_draft,
        type   TYPE string,
        prefix TYPE string,
        key    TYPE string,
        value  TYPE string,
      END OF ty_s_draft.

    " ONLY bound data here
    DATA ms_head   TYPE ty_s_head.
    DATA mt_list   TYPE ty_t_row.
    DATA ms_edit   TYPE ty_s_edit.
    DATA ms_show   TYPE ty_s_show.
    DATA mt_column TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    DATA mt_field  TYPE ty_t_field.
    DATA mt_design TYPE ty_t_design.
    DATA mt_value  TYPE ty_t_value.
    "! the printout as the HTML of the preview pane: an iframe whose source is
    "! the file as a data URI
    DATA mv_preview TYPE string.
    "! the definition part of the form's class: the model, edited as source
    DATA mv_definition TYPE string.
    "! what the left pane shows: CLASS, ELEMENTS or FIELDS
    DATA mv_tab     TYPE string.
    "! what the right pane shows: CANVAS or PDF - the key of the switch
    "! above it. A form of the flow has no canvas and always shows PDF
    DATA mv_view    TYPE string.
    "! the title of the page, with the name of the class
    DATA mv_title   TYPE string.
    "! the whole class, as the Export dialog shows it
    DATA mv_code    TYPE string.
    "! how a program prints the form, as the Export dialog shows it
    DATA mv_call    TYPE string.
    "! what was pasted into the Import dialog
    DATA mv_paste   TYPE string.
    "! the statements that print the form on a release before 7.40
    DATA mv_call_classic TYPE string.
    "! the placeholders of the selected element that are no field of the class
    DATA mv_unknown TYPE string.
    "! of the whole form, as the Export dialog says it
    DATA mv_unknown_all TYPE string.
    "! how a field is put into a text: empty for the value as it is, date,
    "! time, number, number:2
    DATA mv_field_format TYPE string.
    "! a file the user picked, as a data URI, and its name
    DATA mv_upload      TYPE string.
    DATA mv_upload_name TYPE string.
    DATA ms_draft       TYPE ty_s_draft.
    "! what the middle pane shows: ELEMENT or FORM - the key of the switch
    "! above it, and the two flags its contents are bound to
    DATA mv_pane        TYPE string.
    DATA ms_pane        TYPE ty_s_pane.
    "! the group of the properties few elements need is open
    DATA mv_more        TYPE abap_bool.
    "! there is a step to take back, and one to do again
    DATA mv_can_undo    TYPE abap_bool.
    DATA mv_can_redo    TYPE abap_bool.
    "! the fields the menu next to a text offers
    DATA mt_insert      TYPE ty_t_field.
    "! several rows of the list are ticked at once
    DATA mv_multi       TYPE abap_bool.
    "! there are copied elements, and what the menu Add says of them
    DATA mv_can_paste   TYPE abap_bool.
    DATA mv_paste_text  TYPE string.
    "! what a condition and a block can name: the fields of the class, the
    "! blocks of the form
    DATA mt_choice_cond  TYPE ty_t_field.
    DATA mt_choice_block TYPE ty_t_field.
    "! the field of the currency or the unit of an inserted amount or quantity
    DATA mv_field_ref   TYPE string.
    "! the row of the canvas that is the selected element, counted from 0 -
    "! -1 when none is selected or the canvas was not given it
    DATA mv_canvas_row  TYPE i.
    "! the header and the footer of the form, as the row above the list says them
    DATA mv_head_info   TYPE string.
    "! what the form names that the class does not have, and what keeps the
    "! class from being one: the list of Check, and the text of its button
    DATA mt_problem     TYPE ty_t_problem.
    DATA mv_problem_text TYPE string.
    "! the values the printout is made with, as the dialog Sample values shows them
    DATA mt_sample      TYPE ty_t_value.
    "! the data of a real document as JSON, as the dialog has it
    DATA mv_sample_json TYPE string.
    "! the dialog Samples: its forms, and the printout of the selected one
    DATA mt_gallery     TYPE ty_t_gallery.
    DATA mv_gallery     TYPE string.

    "! The form as the editor holds it now, as ABAP source: the whole class
    "! - the definition as it is on screen, and an implementation with the
    "! form in its get( ). Without a definition, a class for the fields the
    "! form names
    METHODS code
      RETURNING
        VALUE(result) TYPE string.

    "! The statements that print the form on a system
    "! @parameter classic | for a release before 7.40
    METHODS call
      IMPORTING
        classic       TYPE abap_bool DEFAULT abap_false
      RETURNING
        VALUE(result) TYPE string.

    "! The form as the editor holds it now
    METHODS form
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.

  PROTECTED SECTION.

    DATA client      TYPE REF TO /z2ui5/if_client.
    "! the printout as a data URI, what the download hands to the browser
    DATA mv_pdf      TYPE string.
    DATA mt_element  TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    "! the row of mt_element the properties show, 0 for none
    DATA mv_selected TYPE i.
    "! the properties as they were put on screen: what differs was typed
    DATA ms_edit_sent   TYPE ty_s_edit.
    DATA mt_column_sent TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    "! the rows as they were handed to the canvas: what differs was drawn
    DATA mt_design_sent TYPE ty_t_design.
    "! an absolute form shows its printout instead of the canvas. The user's
    "! choice: it stays when another form is opened, a sample or New
    DATA mv_show_pdf    TYPE abap_bool.
    "! the implementation part of a class that was imported: what Export
    "! hands back around the form, so that its other methods stay
    DATA mv_implementation TYPE string.
    "! the name of a class for a form that has none
    CONSTANTS c_class TYPE string VALUE `ZCL_MY_FORM`.
    "! what keeps the definition from being the model of a form, and how
    "! many messages there were when the class was put on screen - the strip
    "! above the code is drawn with the view
    DATA mt_check       TYPE zabaputil_cl_util_pdf_source=>ty_t_message.
    DATA mv_check_count TYPE i.
    "! what the form names and the class does not declare: check( ) of the
    "! form with the sample data of the definition
    DATA mt_unknown     TYPE zabaputil_cl_util_pdf_form=>ty_t_unknown.
    "! the first view, which reads the draft, is drawn
    DATA mv_draft_read  TYPE abap_bool.
    "! what of the form is not on screen: the size and images of the header
    "! and footer areas, the fallback font, the background pages
    DATA ms_form_rest   TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a step of the history: the form as it was, and the element that was
    " selected then
    TYPES:
      BEGIN OF ty_s_undo,
        form     TYPE zabaputil_cl_util_pdf_form=>ty_s_form,
        selected TYPE i,
      END OF ty_s_undo.
    TYPES ty_t_undo TYPE STANDARD TABLE OF ty_s_undo WITH DEFAULT KEY.
    "! the form as the last roundtrip left it, the steps before it and the
    "! ones taken back. Of this session only - the draft does not carry them
    DATA ms_undo_now    TYPE ty_s_undo.
    DATA mt_undo        TYPE ty_t_undo.
    DATA mt_redo        TYPE ty_t_undo.
    "! how many steps are kept, and how many bytes of images and files they
    "! may carry together - the history travels with every roundtrip
    CONSTANTS c_undo_steps TYPE i VALUE 20.
    CONSTANTS c_undo_bytes TYPE i VALUE 2000000.
    "! the rows a table of the preview can be given at most
    CONSTANTS c_sample_rows TYPE i VALUE 500.
    "! the values of the preview the user has set: they replace what the
    "! class would be filled with, field by field
    DATA mt_sample_set  TYPE ty_t_value.
    "! this roundtrip has built the list and the properties anew; the
    "! printout is made although the form is the one of the last roundtrip;
    "! the definition the last printout was made for
    DATA mv_refreshed   TYPE abap_bool.
    DATA mv_print_force TYPE abap_bool.
    DATA mv_printed_def TYPE string.
    "! the printout is older than the form: it was not made while the
    "! canvas was on screen
    DATA mv_stale       TYPE abap_bool.
    "! the data of a real document the preview is filled with, as JSON
    DATA mv_json        TYPE string.
    "! the values the dialog Sample values was opened with: what differs was typed
    DATA mt_sample_base TYPE ty_t_value.
    "! what waits for the user's yes: NEW or SAMPLE_OPEN
    DATA mv_confirm     TYPE string.
    "! the column of the selected table the dialog of its barcode is open for
    DATA mv_column      TYPE i.
    "! the copied elements: they stay when another form is opened
    DATA mt_clip        TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    "! the form the dialog Samples has selected
    DATA mv_sample      TYPE string.
    TYPES ty_t_index TYPE STANDARD TABLE OF i WITH DEFAULT KEY.
    "! a dialog is open, and the keys are bound: Ctrl+Z, Ctrl+Y, Ctrl+D
    DATA mv_popup       TYPE abap_bool.
    DATA mv_keys        TYPE abap_bool.
    " where the draft is kept: the storage of this browser, for good
    CONSTANTS:
      BEGIN OF cs_draft,
        type   TYPE string VALUE `local`,
        prefix TYPE string VALUE `z2ui5_pdf_editor`,
        key    TYPE string VALUE `form`,
      END OF cs_draft.

    METHODS view_display.
    METHODS view_elements
      IMPORTING
        parent TYPE REF TO /z2ui5/cl_ui5_view_builder.
    METHODS view_properties
      IMPORTING
        parent TYPE REF TO /z2ui5/cl_ui5_view_builder.
    METHODS view_form_properties
      IMPORTING
        parent TYPE REF TO /z2ui5/cl_ui5_view_builder.
    "! The group Table of the properties: sums, stripes, lines and columns
    METHODS view_table
      IMPORTING
        parent TYPE REF TO /z2ui5/cl_ui5_view_builder.
    "! A colour to pick, next to the field it goes into
    "! @parameter field | COLOR, FILL, ZEBRA or HEADER_FILL
    METHODS popover_color
      IMPORTING
        field TYPE string.
    METHODS view_columns
      IMPORTING
        parent TYPE REF TO /z2ui5/cl_ui5_view_builder.
    METHODS view_class
      IMPORTING
        parent TYPE REF TO /z2ui5/cl_ui5_view_builder.
    METHODS view_fields
      IMPORTING
        parent TYPE REF TO /z2ui5/cl_ui5_view_builder.
    METHODS popup_code.
    METHODS popup_paste.

    METHODS on_event.
    METHODS on_event_element.
    METHODS on_event_form.

    "! The element list, the properties of the selected element and the printout
    METHODS refresh.
    METHODS preview
      IMPORTING
        data TYPE REF TO data.
    "! What was typed into the properties, into the selected element
    METHODS edit_store.
    "! The elements as the rows of the canvas
    METHODS design_load.
    "! What was drawn on the canvas, into the elements
    "! @parameter result | the canvas had news
    METHODS design_store
      RETURNING
        VALUE(result) TYPE abap_bool.
    METHODS design_columns
      IMPORTING
        val           TYPE string
        old           TYPE zabaputil_cl_util_pdf_form=>ty_t_column OPTIONAL
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    "! The selected element into the properties on screen
    METHODS edit_load.

    METHODS element_add
      IMPORTING
        type TYPE string.
    METHODS element_move
      IMPORTING
        offset TYPE i.
    "! The element of a row, or the selected one
    "! @parameter arg | the position in the list, counted from 0 - empty for the selection
    METHODS element_of
      IMPORTING
        arg           TYPE string
      RETURNING
        VALUE(result) TYPE i.
    METHODS element_delete
      IMPORTING
        index TYPE i.
    "! A copy of an element behind it, selected
    METHODS element_copy
      IMPORTING
        index TYPE i.
    "! An element dragged onto another row of the list
    "! @parameter from     | the dragged row
    "! @parameter to       | the row it was dropped on
    "! @parameter position | Before or After that row
    METHODS element_drop
      IMPORTING
        from     TYPE i
        to       TYPE i
        position TYPE string.
    "! A colour as the form writes it, RRGGBB - of #RRGGBB, #RGB or
    "! rgb(r, g, b); empty for what is none
    METHODS color_hex
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string.
    "! The picked colour into the selected element
    METHODS color_set
      IMPORTING
        field TYPE string
        val   TYPE string.

    "! The ticked rows of the list, or the selected one when none is
    METHODS marked
      RETURNING
        VALUE(result) TYPE ty_t_index.
    "! The copied elements behind the selected one
    METHODS element_paste.
    "! A font of the standard ones by its parts, and the parts of a font
    METHODS font_of
      IMPORTING
        family        TYPE string
        bold          TYPE abap_bool
        italic        TYPE abap_bool
      RETURNING
        VALUE(result) TYPE string.
    METHODS font_parts
      IMPORTING
        val    TYPE string
      EXPORTING
        family TYPE string
        bold   TYPE abap_bool
        italic TYPE abap_bool.
    "! The fields a text of the selected element can name
    METHODS insert_list.
    "! An attribute of the class for every placeholder of the selected
    "! element it does not declare
    METHODS declare.
    "! The names declare( ) would add
    METHODS declare_names
      RETURNING
        VALUE(result) TYPE string_table.
    "! The data of the preview: sample values for what the definition
    "! declares, and what the user has set of them
    METHODS sample
      RETURNING
        VALUE(result) TYPE REF TO data.
    METHODS popup_sample.
    "! The values of the dialog that differ from what they were become the user's
    METHODS sample_take.
    "! A field as a text names it, in the format that is chosen
    "! @parameter plain | without a format - the content of a barcode
    METHODS placeholder
      IMPORTING
        path          TYPE string
        plain         TYPE abap_bool DEFAULT abap_false
      RETURNING
        VALUE(result) TYPE string.
    "! The list of Check
    METHODS problems.
    "! One value of a JSON text into a field, a structure or a table: an
    "! object by the names of its members, an array row by row. What the
    "! target has no place for is read past
    "! @parameter json   | the text
    "! @parameter target | where the value goes; unbound to read past it
    "! @parameter pos    | where the value begins, and after the call where it ended
    "! @parameter ok     | false once the text is no JSON
    METHODS json_value
      IMPORTING
        json   TYPE string
        target TYPE REF TO data
      CHANGING
        pos    TYPE i
        ok     TYPE abap_bool.
    METHODS json_blank
      IMPORTING
        json TYPE string
      CHANGING
        pos  TYPE i.
    "! A string of a JSON text, from its quotation mark on
    METHODS json_string
      IMPORTING
        json   TYPE string
      EXPORTING
        result TYPE string
      CHANGING
        pos    TYPE i
        ok     TYPE abap_bool.
    "! The values and the tables of the class, as the dialog lists them
    METHODS sample_list.
    "! Asks before a form with changes is replaced
    "! @parameter event | what is done on yes: NEW or SAMPLE_OPEN
    METHODS popup_confirm
      IMPORTING
        event TYPE string.
    METHODS form_new.
    "! The font, size, colour and alignment of the selected element for
    "! every ticked one that has them
    METHODS look_copy.
    "! What a group of the properties is for, next to its title
    METHODS popover_help
      IMPORTING
        group TYPE string.
    "! A group of the properties: a panel with its title and its help
    METHODS view_group
      IMPORTING
        parent        TYPE REF TO /z2ui5/cl_ui5_view_builder
        group         TYPE string
        title         TYPE string
        visible       TYPE string
        expanded      TYPE string DEFAULT `true`
      RETURNING
        VALUE(result) TYPE REF TO /z2ui5/cl_ui5_view_builder.
    "! The colours the elements of the form have, as a palette takes them
    METHODS colors_used
      RETURNING
        VALUE(result) TYPE string.
    METHODS popup_check.
    "! The barcode of a column of the selected table
    METHODS popup_column
      IMPORTING
        index TYPE i.
    "! A column of the selected table dragged to another place
    METHODS column_drop
      IMPORTING
        from     TYPE i
        to       TYPE i
        position TYPE string.
    "! The dialog Samples, and the printout of one of its forms
    METHODS popup_samples.
    METHODS gallery_pick
      IMPORTING
        id TYPE string.

    "! The history starts here: another form is on screen
    METHODS undo_reset.
    "! The form differs from that of the last roundtrip: a step to take back
    METHODS undo_commit.
    "! One step back, or one forward again
    METHODS undo_step
      IMPORTING
        redo TYPE abap_bool.
    "! The form as the history compares and keeps it
    METHODS undo_form
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    "! The images and files a form carries, in bytes
    METHODS undo_bytes
      IMPORTING
        val           TYPE zabaputil_cl_util_pdf_form=>ty_s_form
      RETURNING
        VALUE(result) TYPE i.
    "! Binds the keys while the elements are on screen, and frees them for
    "! the code editor and the text of a dialog
    METHODS shortcuts.
    "! The middle pane: ELEMENT or FORM
    METHODS pane_set
      IMPORTING
        val TYPE string.
    "! The file the user picked, as the image of the selected element
    METHODS image_upload.
    "! The file the user picked as a file of the form: the fallback font
    "! (FONT), the background of every page (BACKGROUND) or of the first one
    "! (BACKGROUND_FIRST)
    METHODS form_upload
      IMPORTING
        kind TYPE string.
    "! What the row of an HTML element says of it: the first line of its
    "! text, without the tags
    METHODS html_info
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string.
    "! A list of names - T_SUM of a table - as one text and back
    METHODS names_text
      IMPORTING
        val           TYPE string_table
      RETURNING
        VALUE(result) TYPE string.
    METHODS text_names
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string_table.
    "! The other layout: the elements of the flow where the flow puts them,
    "! or the drawn ones in the order they stand on the page
    METHODS layout_switch.
    "! What of an element the class does not declare, as check( ) of the
    "! form found it: a placeholder, a table or a column, the component of an
    "! image, a condition, a block no REPEAT element has - and a table
    "! element without a table
    "! @parameter index | the element in mt_element; 0 for the header and the footer
    METHODS unknown_of
      IMPORTING
        index         TYPE i
      RETURNING
        VALUE(result) TYPE string_table.
    "! The class as it is now into the storage of the browser
    METHODS draft_store.
    "! The class of the last session, from the storage of the browser
    METHODS draft_restore
      IMPORTING
        val TYPE string.

    "! A click on a field of the data class: a value goes into the selected
    "! text, a table becomes the source of a table element, a column is added
    METHODS field_use
      IMPORTING
        val TYPE i.
    "! The fields the definition declares, and what the canvas shows for them
    "! @parameter data | a structure with sample values; unbound without one
    METHODS field_list
      IMPORTING
        data TYPE REF TO data.

    METHODS form_set
      IMPORTING
        val TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    "! A form into the attributes of the editor - nothing selected, nothing drawn
    METHODS form_take
      IMPORTING
        val TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    "! The class and the form of what is in the Import dialog
    METHODS form_paste.
    "! The class and the form of a source
    "! @parameter val    | the source of a class, or of its method get( )
    "! @parameter result | false when the text is no form
    METHODS form_source
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE abap_bool.
    "! One of the forms of z2ui5_cl_pdf_samples, with its class
    METHODS sample_set
      IMPORTING
        id TYPE clike.

    METHODS model_init.

  PRIVATE SECTION.
ENDCLASS.


CLASS /z2ui5/cl_pdf_editor IMPLEMENTATION.

  METHOD /z2ui5/if_app~main.

    me->client = client.
    IF client->check_on_init( ) IS NOT INITIAL.
      model_init( ).
      view_display( ).
      shortcuts( ).
    ELSEIF client->check_on_navigated( ) IS NOT INITIAL.
      view_display( ).
    ELSEIF client->check_on_event( ) IS NOT INITIAL.
      on_event( ).
    ENDIF.

  ENDMETHOD.

  METHOD view_display.

    DATA view TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_canvas TYPE abap_bool.
    DATA page TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA bar TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_view_tip TYPE string.
    DATA splitter TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA left TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA content TYPE REF TO /z2ui5/cl_ui5_view_builder.
    view = /z2ui5/cl_ui5_view_builder=>factory(
        )->ele( n = `View` ns = `mvc`
            )->a( n = `xmlns`        v = `sap.m`
            )->a( n = `xmlns:mvc`    v = `sap.ui.core.mvc`
            )->a( n = `xmlns:core`   v = `sap.ui.core`
            )->a( n = `xmlns:l`      v = `sap.ui.layout`
            )->a( n = `xmlns:f`      v = `sap.ui.layout.form`
            )->a( n = `xmlns:code`   v = `sap.ui.codeeditor`
            )->a( n = `xmlns:dnd`    v = `sap.ui.core.dnd`
            )->a( n = `xmlns:z2ui5`  v = `z2ui5.cc`
            )->a( n = `displayBlock` v = `true`
            )->a( n = `height`       v = `100%` ).

    " the canvas of an absolute form, unless its printout is asked for
    DATA temp1 TYPE xsdboolean.
    temp1 = boolc( ms_head-absolute = abap_true AND mv_show_pdf = abap_false ).
    lv_canvas = temp1.
    " the namespace of the controls of custom-controls: the canvas, and the
    " Delete key of the list. The framework that serves them is the one the
    " editor needs anyway - the keys it binds are of the same release
    /z2ui5/cl_cci=>xmlns( view ).

    page = view->ele( `Page`
        )->a( n = `title`           v = client->_bind( mv_title )
        )->a( n = `enableScrolling` v = `false`
        )->a( n = `showNavButton`   b = client->check_app_prev_stack( )
        )->a( n = `navButtonPress`  v = client->_event_nav_app_leave( ) ).

    bar = page->ele( `subHeader`
        )->ele( `OverflowToolbar` ).

    " the forms to start from: a dialog that shows what each one prints
    bar->tag( `Button`
        )->a( n = `text`    v = `Samples`
        )->a( n = `icon`    v = `sap-icon://example`
        )->a( n = `tooltip` v = `A form to start from, with its printout`
        )->a( n = `press`   v = client->_event( `SAMPLES` ) ).

    " the switch shows what the right pane has; a form of the flow has no
    " canvas to switch to
    IF lv_canvas = abap_true.
      mv_view = `CANVAS`.
    ELSE.
      mv_view = `PDF`.
    ENDIF.
    IF ms_head-absolute = abap_true.
      lv_view_tip = `Placed on a canvas: drag the elements there, or see the printout`.
    ELSE.
      lv_view_tip = `A form of the flow has no canvas - the Layout of the form switches it over`.
    ENDIF.
    bar->tag( `Button`
        )->a( n = `text`    v = `New`
        )->a( n = `icon`    v = `sap-icon://document`
        )->a( n = `tooltip` v = `An empty form for the class on the left`
        )->a( n = `press`   v = client->_event( `NEW` )
        )->tag( `Button`
            )->a( n = `text`    v = `Import`
            )->a( n = `icon`    v = `sap-icon://upload`
            )->a( n = `tooltip` v = `Paste the source of a class: its definition and its form`
            )->a( n = `press`   v = client->_event( `PASTE` )
        )->tag( `Button`
            )->a( n = `text`    v = client->_bind( mv_problem_text )
            )->a( n = `icon`    v = `sap-icon://quality-issue`
            )->a( n = `tooltip` v = `What the form names that the class does not have, and what is hidden`
            )->a( n = `press`   v = client->_event( `CHECK` )
        )->tag( `ToolbarSpacer` ).
    " canvas or printout: always there, at the same place - only the canvas
    " is off for a form of the flow
    bar->ele( `SegmentedButton`
        )->a( n = `selectedKey`     v = client->_bind( mv_view )
        )->a( n = `selectionChange` v = client->_event( `VIEW` )
        )->a( n = `tooltip`         t = lv_view_tip
        )->ele( `items`
            )->tag( `SegmentedButtonItem`
                )->a( n = `key`     v = `CANVAS`
                )->a( n = `text`    v = `Canvas`
                )->a( n = `icon`    v = `sap-icon://edit`
                )->a( n = `enabled` b = ms_head-absolute
            )->tag( `SegmentedButtonItem`
                )->a( n = `key`  v = `PDF`
                )->a( n = `text` v = `Printout`
                )->a( n = `icon` v = `sap-icon://pdf-attachment` ).
    bar->tag( `Button`
        )->a( n = `text`    v = `Export`
        )->a( n = `icon`    v = `sap-icon://syntax`
        )->a( n = `type`    v = `Emphasized`
        )->a( n = `tooltip` v = `The whole class with the form, and how to print it`
        )->a( n = `press`   v = client->_event( `CODE` )
        )->tag( `Button`
            )->a( n = `text`  v = `Download PDF`
            )->a( n = `icon`  v = `sap-icon://download`
            )->a( n = `press` v = client->_event( `DOWNLOAD` )
        )->tag( `ToolbarSeparator`
        " the engine that prints the form is a repository of its own
        )->tag( `Link`
            )->a( n = `text`    v = `abap-pdf`
            )->a( n = `href`    v = `https://github.com/abap-util/abap-pdf`
            )->a( n = `target`  v = `_blank`
            )->a( n = `tooltip` v = `The PDF engine of the editor on GitHub` ).

    " the draft of the last session: read when the first view is drawn, and
    " handed over as the argument of the event. Only then - a view drawn
    " again would read the draft before the one the event just stored has
    " arrived, and put the form of the last event back
    IF mv_draft_read = abap_false.
      mv_draft_read = abap_true.
      page->tag( n = `Storage` ns = `z2ui5`
          )->a( n = `type`     v = cs_draft-type
          )->a( n = `prefix`   v = cs_draft-prefix
          )->a( n = `key`      v = cs_draft-key
          )->a( n = `value`    v = client->_bind( ms_draft-value )
          )->a( n = `finished` v = client->_event( val = `DRAFT`
                                                   arg = `${$parameters>/value}` ) ).
    ENDIF.

    splitter = page->ele( n = `Splitter` ns = `l`
        )->a( n = `height` v = `100%` ).

    " left: the class, the elements of the form or the fields of the class -
    " one at a time, in a page of its own so that each has the whole height
    left = splitter->ele( `Page`
        )->a( n = `showHeader`      v = `false`
        )->a( n = `enableScrolling` v = `false` ).
    left->ele( `layoutData`
        )->tag( n = `SplitterLayoutData` ns = `l`
            )->a( n = `size`    v = `27rem`
            )->a( n = `minSize` v = `260` ).
    left->ele( `subHeader`
        )->ele( `Toolbar`
            )->ele( `SegmentedButton`
                )->a( n = `selectedKey`     v = client->_bind( mv_tab )
                )->a( n = `selectionChange` v = client->_event( `TAB` )
                )->a( n = `width`           v = `100%`
                )->ele( `items`
                    )->tag( `SegmentedButtonItem`
                        )->a( n = `key`  v = `CLASS`
                        )->a( n = `text` v = `Class`
                        )->a( n = `icon` v = `sap-icon://source-code`
                    )->tag( `SegmentedButtonItem`
                        )->a( n = `key`  v = `ELEMENTS`
                        )->a( n = `text` v = `Elements`
                        )->a( n = `icon` v = `sap-icon://list`
                    )->tag( `SegmentedButtonItem`
                        )->a( n = `key`  v = `FIELDS`
                        )->a( n = `text` v = `Fields`
                        )->a( n = `icon` v = `sap-icon://tag` ).
    content = left->ele( `content` ).
    CASE mv_tab.
      WHEN `ELEMENTS`.
        view_elements( content ).
      WHEN `FIELDS`.
        view_fields( content ).
      WHEN OTHERS.
        view_class( content ).
    ENDCASE.

    view_properties( splitter ).

    IF lv_canvas = abap_true.
      " the canvas draws mt_design and writes what the user made of it back
      " into it before it raises its event
      DATA temp589 TYPE /z2ui5/if_client=>ty_s_event_control.
      CLEAR temp589.
      temp589-check_no_busy = abap_true.
      /z2ui5/cl_cci_pdf_designer=>render( view     = splitter
                                         page     = client->_bind( ms_head )
                                         elements = client->_bind( mt_design )
                                         values   = client->_bind( mt_value )
                                         change   = client->_event( `DESIGN` )
                                         selected = client->_bind( mv_canvas_row )
                                         select   = client->_event( val    = `CANVAS_SELECT`
                                                                    arg    = `${$parameters>/index}`
                                                                    s_ctrl = temp589 ) ).
    ELSE.
      " the browser's own PDF viewer in an iframe. Not sap.m.PDFViewer: from
      " UI5 1.154 on at the latest it takes no data URI (its URL check refuses
      " the scheme and the iframe stays empty)
      splitter->tag( n = `HTML` ns = `core`
          )->a( n = `content` v = client->_bind( mv_preview ) ).
    ENDIF.

    client->view_display( view->stringify( ) ).

  ENDMETHOD.

  METHOD view_class.

    DATA lv_type TYPE string.
    DATA lv_text TYPE string.

    " what the check of the definition found, above the code: the most
    " severe kind of it, and every message
    DATA box TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA ls_check LIKE LINE OF mt_check.
    box = parent->ele( `FlexBox`
        )->a( n = `direction`  v = `Column`
        )->a( n = `height`     v = `100%`
        )->a( n = `renderType` v = `Bare` ).
    mv_check_count = lines( mt_check ).
    IF mt_check IS NOT INITIAL.
      lv_type = `Information`.
      LOOP AT mt_check INTO ls_check.
        IF ls_check-type = `Error`.
          lv_type = `Error`.
        ELSEIF ls_check-type = `Warning` AND lv_type <> `Error`.
          lv_type = `Warning`.
        ENDIF.
        IF lv_text IS NOT INITIAL.
          lv_text = lv_text && ` `.
        ENDIF.
        lv_text = lv_text && ls_check-text.
      ENDLOOP.
      box->ele( `MessageStrip`
          )->a( n = `text`     t = lv_text
          )->a( n = `type`     v = lv_type
          )->a( n = `showIcon` v = `true`
          )->a( n = `class`    v = `sapUiTinyMargin`
          )->ele( `layoutData`
              )->tag( `FlexItemData`
                  )->a( n = `shrinkFactor` v = `0` ).
    ENDIF.

    " the definition part of the class, as source: what is declared here is
    " what the form can print. Taken over when the editor is left
    box->ele( n = `CodeEditor` ns = `code`
        )->a( n = `type`   v = `abap`
        )->a( n = `value`  v = client->_bind( mv_definition )
        )->a( n = `height` v = `100%`
        )->a( n = `change` v = client->_event( `MODEL` )
        )->ele( n = `layoutData` ns = `code`
            )->tag( `FlexItemData`
                )->a( n = `growFactor` v = `1`
                )->a( n = `baseSize`   v = `0` ).

  ENDMETHOD.

  METHOD view_elements.

    DATA area TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA bar TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA menu TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA list TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA item TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA row TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_row TYPE string.
    area = parent->ele( `ScrollContainer`
        )->a( n = `height`     v = `100%`
        )->a( n = `vertical`   v = `true`
        )->a( n = `horizontal` v = `false` ).

    " one bar: what to add, the history, and the place of the selected
    " element. What belongs to one element is on its row
    bar = area->ele( `OverflowToolbar` ).
    menu = bar->ele( `MenuButton`
        )->a( n = `text`    v = `Add`
        )->a( n = `icon`    v = `sap-icon://add`
        )->a( n = `tooltip` v = `A new element behind the selected one`
        )->ele( `menu`
            )->ele( `Menu` ).
    menu->tag( `MenuItem`
        )->a( n = `text`  v = `Text`
        )->a( n = `icon`  v = `sap-icon://text`
        )->a( n = `press` v = client->_event( `ADD_TEXT` )
        )->tag( `MenuItem`
            )->a( n = `text`  v = `Table`
            )->a( n = `icon`  v = `sap-icon://table-view`
            )->a( n = `press` v = client->_event( `ADD_TABLE` )
        )->tag( `MenuItem`
            )->a( n = `text`  v = `Image`
            )->a( n = `icon`  v = `sap-icon://picture`
            )->a( n = `press` v = client->_event( `ADD_IMAGE` )
        )->tag( `MenuItem`
            )->a( n = `text`  v = `Barcode`
            )->a( n = `icon`  v = `sap-icon://bar-code`
            )->a( n = `press` v = client->_event( `ADD_BARCODE` )
        )->tag( `MenuItem`
            )->a( n = `text`  v = `HTML`
            )->a( n = `icon`  v = `sap-icon://source-code`
            )->a( n = `press` v = client->_event( `ADD_HTML` )
        )->tag( `MenuItem`
            )->a( n = `text`          v = `Line`
            )->a( n = `icon`          v = `sap-icon://less`
            )->a( n = `startsSection` v = `true`
            )->a( n = `press`         v = client->_event( `ADD_LINE` )
        )->tag( `MenuItem`
            )->a( n = `text`  v = `Box`
            )->a( n = `icon`  v = `sap-icon://border`
            )->a( n = `press` v = client->_event( `ADD_RECT` )
        )->tag( `MenuItem`
            )->a( n = `text`          v = `Block - once per row of a table`
            )->a( n = `icon`          v = `sap-icon://list`
            )->a( n = `startsSection` v = `true`
            )->a( n = `press`         v = client->_event( `ADD_REPEAT` ) ).
    " what only the flow has: on a canvas the place of an element says both
    IF ms_head-absolute = abap_false.
      menu->tag( `MenuItem`
          )->a( n = `text`  v = `Space`
          )->a( n = `icon`  v = `sap-icon://resize-vertical`
          )->a( n = `press` v = client->_event( `ADD_SPACE` )
          )->tag( `MenuItem`
              )->a( n = `text`  v = `Page break`
              )->a( n = `icon`  v = `sap-icon://paging`
              )->a( n = `press` v = client->_event( `ADD_PAGE_BREAK` ) ).
    ENDIF.

    menu->tag( `MenuItem`
        )->a( n = `text`          v = client->_bind( mv_paste_text )
        )->a( n = `icon`          v = `sap-icon://paste`
        )->a( n = `startsSection` v = `true`
        )->a( n = `visible`       v = client->_bind( mv_can_paste )
        )->a( n = `press`         v = client->_event( `PASTE_ELEMENTS` ) ).

    bar->tag( `ToolbarSpacer`
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://undo`
            )->a( n = `tooltip` v = `Undo (Ctrl+Z)`
            )->a( n = `enabled` v = client->_bind( mv_can_undo )
            )->a( n = `press`   v = client->_event( `UNDO` )
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://redo`
            )->a( n = `tooltip` v = `Redo (Ctrl+Y)`
            )->a( n = `enabled` v = client->_bind( mv_can_redo )
            )->a( n = `press`   v = client->_event( `REDO` )
        )->tag( `ToolbarSeparator` ).

    IF mv_multi = abap_true.
      " what is done to all the ticked rows at once
      bar->tag( `Button`
          )->a( n = `icon`    v = `sap-icon://copy`
          )->a( n = `tooltip` v = `Copy the ticked elements - Add pastes them, into another form too`
          )->a( n = `press`   v = client->_event( `COPY` )
          )->tag( `Button`
              )->a( n = `icon`    v = `sap-icon://duplicate`
              )->a( n = `tooltip` v = `Duplicate the ticked elements`
              )->a( n = `press`   v = client->_event( `MULTI_DUPLICATE` )
          )->tag( `Button`
              )->a( n = `icon`    v = `sap-icon://delete`
              )->a( n = `tooltip` v = `Delete the ticked elements`
              )->a( n = `press`   v = client->_event( `MULTI_DELETE` )
          )->tag( `Button`
              )->a( n = `icon`    v = `sap-icon://palette`
              )->a( n = `tooltip` v = `Give the ticked elements the font, size, colour and alignment of the selected one`
              )->a( n = `enabled` v = client->_bind( ms_show-element )
              )->a( n = `press`   v = client->_event( `MULTI_LOOK` ) ).
    ELSE.
      bar->tag( `Button`
          )->a( n = `icon`    v = `sap-icon://navigation-up-arrow`
          )->a( n = `tooltip` v = `Move the selected element up - or drag its row`
          )->a( n = `enabled` v = client->_bind( ms_show-element )
          )->a( n = `press`   v = client->_event( `UP` )
          )->tag( `Button`
              )->a( n = `icon`    v = `sap-icon://navigation-down-arrow`
              )->a( n = `tooltip` v = `Move the selected element down - or drag its row`
              )->a( n = `enabled` v = client->_bind( ms_show-element )
              )->a( n = `press`   v = client->_event( `DOWN` )
          )->tag( `Button`
              )->a( n = `icon`    v = `sap-icon://copy`
              )->a( n = `tooltip` v = `Copy the selected element - Add pastes it, into another form too`
              )->a( n = `enabled` v = client->_bind( ms_show-element )
              )->a( n = `press`   v = client->_event( `COPY` ) ).
    ENDIF.
    bar->tag( `ToggleButton`
        )->a( n = `icon`    v = `sap-icon://multi-select`
        )->a( n = `tooltip` v = `Tick several elements: copy, duplicate or delete them together`
        )->a( n = `pressed` v = client->_bind( mv_multi )
        )->a( n = `press`   v = client->_event( `MULTI` ) ).

    " the row an event belongs to: its position in the list, counted from 0
    lv_row = `$event.getSource().getBindingContext().getPath().split('/').pop()`.

    " the header and the footer are no elements, and still what a form
    " starts with: a row that leads to where they are set
    area->ele( `List`
        )->tag( `StandardListItem`
            )->a( n = `title`       v = `Header and footer`
            )->a( n = `description` v = client->_bind( mv_head_info )
            )->a( n = `icon`        v = `sap-icon://header`
            )->a( n = `tooltip`     v = `The page, the header and the footer are properties of the form`
            )->a( n = `type`        v = `Navigation`
            )->a( n = `press`       v = client->_event( `PANE_FORM` ) ).

    " Delete while the focus is in the list - not bound for the page, where
    " it would be taken from every input field
    /z2ui5/cl_cci_key_press=>render( view   = area
                                    keys   = `Delete`
                                    within = `elements`
                                    press  = client->_event( `DELETE_KEY` ) ).

    list = area->ele( `List`
        )->a( n = `id`         v = `elements`
        )->a( n = `items`      v = client->_bind( mt_list )
        )->a( n = `noDataText` v = `The form is empty - Add puts the first element into it` ).
    IF mv_multi = abap_true.
      list->a( n = `mode` v = `MultiSelect` ).
    ELSE.
      list->a( n = `mode` v = `SingleSelectMaster`
          )->a( n = `selectionChange` v = client->_event(
                                            val = `SELECT`
                                            arg = `$event.getParameter('listItem').getBindingContext().getPath().split('/').pop()` ) ).
    ENDIF.

    " a row is dragged to its place - or onto a block, to be one of its elements
    DATA temp590 TYPE string_table.
    CLEAR temp590.
    INSERT `$event.getParameter('draggedControl').getBindingContext().getPath().split('/').pop()` INTO TABLE temp590.
    INSERT `$event.getParameter('droppedControl').getBindingContext().getPath().split('/').pop()` INTO TABLE temp590.
    INSERT `$event.getParameter('dropPosition')` INTO TABLE temp590.
    list->ele( `dragDropConfig`
        )->tag( n = `DragDropInfo` ns = `dnd`
            )->a( n = `sourceAggregation` v = `items`
            )->a( n = `targetAggregation` v = `items`
            )->a( n = `dropPosition`      v = `OnOrBetween`
            )->a( n = `drop`              v = client->_event(
                                                val   = `MOVE`
                                                t_arg = temp590 ) ).

    " ticked rows are the list's selection then, and a click on a row still
    " shows the properties of its element
    item = list->ele( `items`
        )->ele( `CustomListItem`
            )->a( n = `highlight` v = `{HIGHLIGHT}` ).
    IF mv_multi = abap_true.
      item->a( n = `selected` v = `{MARK}`
          )->a( n = `type`  v = `Active`
          )->a( n = `press` v = client->_event( val = `SELECT`
                                                arg = lv_row ) ).
    ELSE.
      item->a( n = `selected` v = `{SELECTED}` ).
    ENDIF.
    row = item->ele( `HBox`
        )->a( n = `alignItems` v = `Center`
        )->a( n = `class`      v = `sapUiTinyMarginBeginEnd` ).

    " an element of a block stands below it, moved in
    row->tag( `Text`
        )->a( n = `text`    v = ``
        )->a( n = `width`   v = `1.25rem`
        )->a( n = `visible` v = `{INDENT}` ).

    row->tag( n = `Icon` ns = `core`
        )->a( n = `src`   v = `{ICON}`
        )->a( n = `class` v = `sapUiSmallMarginBeginEnd` ).

    " what the element is, and what it names that the class does not have
    row->ele( `VBox`
        )->a( n = `class` v = `sapUiTinyMarginTopBottom`
        )->ele( `layoutData`
            )->tag( `FlexItemData`
                )->a( n = `growFactor` v = `1`
                )->a( n = `minWidth`   v = `0`
        )->end(
        )->tag( `Label`
            )->a( n = `text`   v = `{TITLE}`
            )->a( n = `design` v = `Bold`
        )->tag( `Text`
            )->a( n = `text`     v = `{INFO}`
            )->a( n = `wrapping` v = `false`
        )->tag( `ObjectStatus`
            )->a( n = `text`    v = `{STATUS}`
            )->a( n = `state`   v = `{STATE}`
            )->a( n = `visible` v = `{WARN}` ).

    row->tag( `Button`
        )->a( n = `icon`    v = `{EYE}`
        )->a( n = `type`    v = `Transparent`
        )->a( n = `tooltip` v = `{EYE_TIP}`
        )->a( n = `press`   v = client->_event( val = `HIDE`
                                                arg = lv_row ) ).
    row->tag( `Button`
        )->a( n = `icon`    v = `sap-icon://duplicate`
        )->a( n = `type`    v = `Transparent`
        )->a( n = `tooltip` v = `Duplicate`
        )->a( n = `press`   v = client->_event( val = `DUPLICATE`
                                                arg = lv_row )
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://delete`
            )->a( n = `type`    v = `Transparent`
            )->a( n = `tooltip` v = `Delete`
            )->a( n = `press`   v = client->_event( val = `DELETE`
                                                    arg = lv_row ) ).

  ENDMETHOD.

  METHOD view_fields.

    " what the class declares: a click puts a value into the selected text,
    " makes a table the source of the selected table or adds a column
    DATA area TYPE REF TO /z2ui5/cl_ui5_view_builder.
    area = parent->ele( `ScrollContainer`
        )->a( n = `height`     v = `100%`
        )->a( n = `vertical`   v = `true`
        )->a( n = `horizontal` v = `false` ).

    " the format a value is printed in, for the user who prints
    area->ele( `Toolbar`
        )->tag( `Label`
            )->a( n = `text` v = `Insert as`
        )->ele( `Select`
            )->a( n = `selectedKey` v = client->_bind( mv_field_format )
            )->a( n = `tooltip`     v = `\{NAME:amount:WAERS\} and \{NAME:quantity:MEINS\} are typed`

            )->tag( n = `Item` ns = `core`
                )->a( n = `key`  v = ``
                )->a( n = `text` v = `the value`
            )->tag( n = `Item` ns = `core`
                )->a( n = `key`  v = `date`
                )->a( n = `text` v = `a date`
            )->tag( n = `Item` ns = `core`
                )->a( n = `key`  v = `time`
                )->a( n = `text` v = `a time`
            )->tag( n = `Item` ns = `core`
                )->a( n = `key`  v = `number`
                )->a( n = `text` v = `a number`
            )->tag( n = `Item` ns = `core`
                )->a( n = `key`  v = `number:2`
                )->a( n = `text` v = `a number, 2 decimals` ).

    area->ele( `Toolbar`
        )->tag( `Button`
            )->a( n = `text`    v = `Sample values`
            )->a( n = `icon`    v = `sap-icon://edit`
            )->a( n = `tooltip` v = `What the printout shows for the fields: type a long name, a large amount`
            )->a( n = `press`   v = client->_event( `SAMPLE_EDIT` ) ).

    area->ele( `List`
        )->a( n = `items`      v = client->_bind( mt_field )
        )->a( n = `noDataText` v = `The class declares no public attribute`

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

    DATA pane TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA body TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA area TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA group TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA content TYPE REF TO /z2ui5/cl_ui5_view_builder.

    " the middle pane: the properties of the selected element or those of
    " the form - one at a time, and both in the view, so that the switch
    " needs no new view and what was typed into either is in the model
    pane = parent->ele( `Page`
        )->a( n = `showHeader` v = `false` ).
    pane->ele( `layoutData`
        )->tag( n = `SplitterLayoutData` ns = `l`
            )->a( n = `size`    v = `24rem`
            )->a( n = `minSize` v = `240` ).
    pane->ele( `subHeader`
        )->ele( `Toolbar`
            )->ele( `SegmentedButton`
                )->a( n = `selectedKey`     v = client->_bind( mv_pane )
                )->a( n = `selectionChange` v = client->_event( `PANE` )
                )->a( n = `width`           v = `100%`
                )->ele( `items`
                    )->tag( `SegmentedButtonItem`
                        )->a( n = `key`     v = `ELEMENT`
                        )->a( n = `text`    v = `Element`
                        )->a( n = `icon`    v = `sap-icon://edit`
                        )->a( n = `tooltip` v = `The properties of the selected element`
                    )->tag( `SegmentedButtonItem`
                        )->a( n = `key`     v = `FORM`
                        )->a( n = `text`    v = `Form`
                        )->a( n = `icon`    v = `sap-icon://document`
                        )->a( n = `tooltip` v = `The page, the header and the footer, the files of the form` ).

    body = pane->ele( `content` ).
    area = body->ele( `VBox`
        )->a( n = `visible` v = client->_bind( ms_pane-element ) ).

    area->tag( `MessageStrip`
        )->a( n = `text`     v = `No element is selected. Click one in the list on the left, or put a new one into the form with Add.`
        )->a( n = `type`     v = `Information`
        )->a( n = `showIcon` v = `true`
        )->a( n = `visible`  v = client->_bind( ms_show-empty )
        )->a( n = `class`    v = `sapUiSmallMargin` ).
    " the three most forms start with, one click each
    area->ele( `HBox`
        )->a( n = `visible` v = client->_bind( ms_show-empty )
        )->a( n = `class`   v = `sapUiSmallMarginBeginEnd`
        )->tag( `Button`
            )->a( n = `text`  v = `Text`
            )->a( n = `icon`  v = `sap-icon://text`
            )->a( n = `class` v = `sapUiTinyMarginEnd`
            )->a( n = `press` v = client->_event( `ADD_TEXT` )
        )->tag( `Button`
            )->a( n = `text`  v = `Table`
            )->a( n = `icon`  v = `sap-icon://table-view`
            )->a( n = `class` v = `sapUiTinyMarginEnd`
            )->a( n = `press` v = client->_event( `ADD_TABLE` )
        )->tag( `Button`
            )->a( n = `text`  v = `Image`
            )->a( n = `icon`  v = `sap-icon://picture`
            )->a( n = `press` v = client->_event( `ADD_IMAGE` ) ).

    " what the element is
    group = view_group( parent   = area
                        group    = `CONTENT`
                        title    = `Content`
                        visible  = client->_bind( ms_show-element )
                        expanded = `true` ).
    content = group->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable`    v = `true`
        )->a( n = `layout`      v = `ResponsiveGridLayout`
        )->a( n = `labelSpanXL` v = `4`
        )->a( n = `labelSpanL`  v = `4`
        )->a( n = `labelSpanM`  v = `4`
        )->a( n = `labelSpanS`  v = `4`
        )->a( n = `columnsXL`   v = `1`
        )->a( n = `columnsL`    v = `1`
        )->a( n = `columnsM`    v = `1`

        )->ele( n = `content` ns = `f` ).

    content->tag( `Label`
        )->a( n = `text` v = `Name`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-name )
            )->a( n = `placeholder` v = `What the list calls it`
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Text`
            )->a( n = `visible` v = client->_bind( ms_show-text )
        )->tag( `TextArea`
            )->a( n = `value`   v = client->_bind( ms_edit-text )
            )->a( n = `rows`    v = `4`
            )->a( n = `tooltip` v = `A field of the class in braces is its value: the tab Fields puts one in`
            )->a( n = `visible` v = client->_bind( ms_show-text )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `HTML`
            )->a( n = `visible` v = client->_bind( ms_show-html )
        )->tag( `TextArea`
            )->a( n = `value`   v = client->_bind( ms_edit-text )
            )->a( n = `rows`    v = `12`
            )->a( n = `tooltip` v = `Headings, paragraphs, lists, tables, bold and italic - no style sheets. A field in braces is its value`
            )->a( n = `visible` v = client->_bind( ms_show-html )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Data`
            )->a( n = `visible` v = client->_bind( ms_show-barcode )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-text )
            )->a( n = `placeholder` v = `\{SSCC\}, or GS1 data: (00)\{SSCC\}`
            )->a( n = `tooltip`     v = `The content; for Code 128 (AI)value(AI)value is GS1-128`
            )->a( n = `visible`     v = client->_bind( ms_show-barcode )
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Symbology`
            )->a( n = `visible` v = client->_bind( ms_show-barcode ) ).

    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( ms_edit-symbology )
        )->a( n = `visible`     v = client->_bind( ms_show-barcode )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `CODE128`
            )->a( n = `text` v = `Code 128 / GS1-128`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `EAN13`
            )->a( n = `text` v = `EAN-13`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `QR`
            )->a( n = `text` v = `QR code`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `DATAMATRIX`
            )->a( n = `text` v = `Data Matrix` ).

    " a field of the class goes into the text where it is written - no
    " other tab to open for it
    content->tag( `Label`
        )->a( n = `visible` v = client->_bind( ms_show-insert ) ).
    content->ele( `MenuButton`
        )->a( n = `text`    v = `Insert a field`
        )->a( n = `icon`    v = `sap-icon://tag`
        )->a( n = `tooltip` v = `A value of the class, at the end of the text`
        )->a( n = `visible` v = client->_bind( ms_show-insert )
        )->ele( `menu`
            )->ele( `Menu`
                )->a( n = `items` v = client->_bind( mt_insert )
                )->tag( `MenuItem`
                    )->a( n = `text`  v = `{PATH}`
                    )->a( n = `press` v = client->_event(
                                            val = `FIELD_INSERT`
                                            arg = `$event.getSource().getBindingContext().getPath().split('/').pop()` ) ).

    " how the inserted field is printed: as it is, or in the user's format
    content->tag( `Label`
        )->a( n = `text`    v = `Inserted as`
        )->a( n = `visible` v = client->_bind( ms_show-insert ) ).
    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( mv_field_format )
        )->a( n = `visible`     v = client->_bind( ms_show-insert )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = ``
            )->a( n = `text` v = `the value`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `date`
            )->a( n = `text` v = `a date`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `time`
            )->a( n = `text` v = `a time`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `number`
            )->a( n = `text` v = `a number`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `number:2`
            )->a( n = `text` v = `a number, 2 decimals`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `amount`
            )->a( n = `text` v = `an amount, with its currency`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `quantity`
            )->a( n = `text` v = `a quantity, with its unit` ).
    content->tag( `Label`
        )->a( n = `text`    v = `Currency / unit`
        )->a( n = `visible` v = client->_bind( ms_show-ref ) ).
    content->ele( `ComboBox`
        )->a( n = `value`       v = client->_bind( mv_field_ref )
        )->a( n = `placeholder` v = `the field that holds it: WAERS, MEINS`
        )->a( n = `visible`     v = client->_bind( ms_show-ref )
        )->a( n = `items`       v = client->_bind( mt_insert )
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `{PATH}`
            )->a( n = `text` v = `{PATH}` ).

    content->tag( `Label`
        )->a( n = `visible` v = client->_bind( ms_show-unknown )
        )->tag( `MessageStrip`
            )->a( n = `text`     v = client->_bind( mv_unknown )
            )->a( n = `type`     v = `Warning`
            )->a( n = `showIcon` v = `true`
            )->a( n = `visible`  v = client->_bind( ms_show-unknown )
        )->tag( `Label`
            )->a( n = `visible` v = client->_bind( ms_show-declare )
        )->tag( `Button`
            )->a( n = `text`    v = `Declare in the class`
            )->a( n = `icon`    v = `sap-icon://add-document`
            )->a( n = `tooltip` v = `Adds an attribute of type string for every placeholder the class does not have`
            )->a( n = `visible` v = client->_bind( ms_show-declare )
            )->a( n = `press`   v = client->_event( `DECLARE` )
        )->tag( `Label`
            )->a( n = `text`    v = `Image`
            )->a( n = `visible` v = client->_bind( ms_show-image )
        )->tag( n = `FileUploader` ns = `z2ui5`
            )->a( n = `value`             v = client->_bind( mv_upload )
            )->a( n = `path`              v = client->_bind( mv_upload_name )
            )->a( n = `buttonText`        v = `PNG or JPEG`
            )->a( n = `fileType`          v = `png,jpg,jpeg`
            )->a( n = `checkDirectUpload` v = `true`
            )->a( n = `visible`           v = client->_bind( ms_show-image )
            )->a( n = `upload`            v = client->_event( `IMAGE_UPLOAD` )
        )->tag( `Label`
            )->a( n = `visible` v = client->_bind( ms_show-image )
        )->tag( `Text`
            )->a( n = `text`    v = client->_bind( ms_edit-image_info )
            )->a( n = `visible` v = client->_bind( ms_show-image )
        )->tag( `Button`
            )->a( n = `text`    v = `Remove the image`
            )->a( n = `icon`    v = `sap-icon://delete`
            )->a( n = `type`    v = `Transparent`
            )->a( n = `visible` v = client->_bind( ms_show-bytes )
            )->a( n = `press`   v = client->_event( `IMAGE_CLEAR` )
        )->tag( `Label`
            )->a( n = `text`    v = `Or the bytes of`
            )->a( n = `visible` v = client->_bind( ms_show-image )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-source )
            )->a( n = `placeholder` v = `a field of type xstring: LOGO`
            )->a( n = `visible`     v = client->_bind( ms_show-image )
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Rows from`
            )->a( n = `visible` v = client->_bind( ms_show-rows )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-source )
            )->a( n = `placeholder` v = `the table component of the data`
            )->a( n = `visible`     v = client->_bind( ms_show-rows )
            )->a( n = `change`      v = client->_event( `APPLY` ) ).

    " how it looks
    group = view_group( parent   = area
                        group    = `LOOK`
                        title    = `Appearance`
                        visible  = client->_bind( ms_show-look )
                        expanded = `true` ).
    content = group->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable`    v = `true`
        )->a( n = `layout`      v = `ResponsiveGridLayout`
        )->a( n = `labelSpanXL` v = `4`
        )->a( n = `labelSpanL`  v = `4`
        )->a( n = `labelSpanM`  v = `4`
        )->a( n = `labelSpanS`  v = `4`
        )->a( n = `columnsXL`   v = `1`
        )->a( n = `columnsL`    v = `1`
        )->a( n = `columnsM`    v = `1`

        )->ele( n = `content` ns = `f` ).

    content->tag( `Label`
        )->a( n = `text`    v = `Font`
        )->a( n = `visible` v = client->_bind( ms_show-font ) ).

    " the family and, as every editor of a text has them, bold and italic
    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( ms_edit-family )
        )->a( n = `visible`     v = client->_bind( ms_show-font )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Helvetica`
            )->a( n = `text` v = `Helvetica`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Times`
            )->a( n = `text` v = `Times`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `Courier`
            )->a( n = `text` v = `Courier` ).
    content->ele( `ToggleButton`
        )->a( n = `icon`    v = `sap-icon://bold-text`
        )->a( n = `tooltip` v = `Bold`
        )->a( n = `pressed` v = client->_bind( ms_edit-bold )
        )->a( n = `visible` v = client->_bind( ms_show-font )
        )->a( n = `press`   v = client->_event( `APPLY` )
        )->ele( `layoutData`
            )->tag( n = `GridData` ns = `l`
                )->a( n = `span` v = `XL2 L2 M2 S2` ).
    content->ele( `ToggleButton`
        )->a( n = `icon`    v = `sap-icon://italic-text`
        )->a( n = `tooltip` v = `Italic`
        )->a( n = `pressed` v = client->_bind( ms_edit-italic )
        )->a( n = `visible` v = client->_bind( ms_show-font )
        )->a( n = `press`   v = client->_event( `APPLY` )
        )->ele( `layoutData`
            )->tag( n = `GridData` ns = `l`
                )->a( n = `span` v = `XL2 L2 M2 S2` ).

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
            )->a( n = `text`    v = `Align`
            )->a( n = `visible` v = client->_bind( ms_show-align ) ).

    " the four buttons every editor of a text has
    content->ele( `SegmentedButton`
        )->a( n = `selectedKey`     v = client->_bind( ms_edit-align )
        )->a( n = `visible`         v = client->_bind( ms_show-align )
        )->a( n = `selectionChange` v = client->_event( `APPLY` )
        )->ele( `items`
            )->tag( `SegmentedButtonItem`
                )->a( n = `key`     v = `L`
                )->a( n = `icon`    v = `sap-icon://text-align-left`
                )->a( n = `tooltip` v = `Left`
            )->tag( `SegmentedButtonItem`
                )->a( n = `key`     v = `C`
                )->a( n = `icon`    v = `sap-icon://text-align-center`
                )->a( n = `tooltip` v = `Centre`
            )->tag( `SegmentedButtonItem`
                )->a( n = `key`     v = `R`
                )->a( n = `icon`    v = `sap-icon://text-align-right`
                )->a( n = `tooltip` v = `Right`
            )->tag( `SegmentedButtonItem`
                )->a( n = `key`     v = `J`
                )->a( n = `icon`    v = `sap-icon://text-align-justified`
                )->a( n = `tooltip` v = `Justified` ).

    " a colour is typed or picked: the button opens the palette
    content->tag( `Label`
        )->a( n = `text`    v = `Colour`
        )->a( n = `visible` v = client->_bind( ms_show-color )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-color )
            )->a( n = `placeholder` v = `RRGGBB - black without one`
            )->a( n = `maxLength`   v = `7`
            )->a( n = `visible`     v = client->_bind( ms_show-color )
            )->a( n = `change`      v = client->_event( `APPLY` ) ).
    content->ele( `Button`
        )->a( n = `id`      v = `color_color`
        )->a( n = `icon`    v = `sap-icon://palette`
        )->a( n = `tooltip` v = `Pick a colour`
        )->a( n = `visible` v = client->_bind( ms_show-color )
        )->a( n = `press`   v = client->_event( val = `COLOR_PICK`
                                                arg = `COLOR` )
        )->ele( `layoutData`
            )->tag( n = `GridData` ns = `l`
                )->a( n = `span` v = `XL2 L2 M2 S2` ).

    content->tag( `Label`
        )->a( n = `text`    v = `Fill colour`
        )->a( n = `visible` v = client->_bind( ms_show-fill )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-fill )
            )->a( n = `placeholder` v = `RRGGBB - none without one`
            )->a( n = `maxLength`   v = `7`
            )->a( n = `visible`     v = client->_bind( ms_show-fill )
            )->a( n = `change`      v = client->_event( `APPLY` ) ).
    content->ele( `Button`
        )->a( n = `id`      v = `color_fill`
        )->a( n = `icon`    v = `sap-icon://palette`
        )->a( n = `tooltip` v = `Pick a colour`
        )->a( n = `visible` v = client->_bind( ms_show-fill )
        )->a( n = `press`   v = client->_event( val = `COLOR_PICK`
                                                arg = `FILL` )
        )->ele( `layoutData`
            )->tag( n = `GridData` ns = `l`
                )->a( n = `span` v = `XL2 L2 M2 S2` ).

    content->tag( `Label`
        )->a( n = `text`    v = `Markup`
        )->a( n = `visible` v = client->_bind( ms_show-markup )
        )->tag( `CheckBox`
            )->a( n = `text`     v = `<b>, <i>, <u>, <color=RRGGBB> in the text`
            )->a( n = `selected` v = client->_bind( ms_edit-markup )
            )->a( n = `visible`  v = client->_bind( ms_show-markup )
            )->a( n = `select`   v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Direction`
            )->a( n = `visible` v = client->_bind( ms_show-rtl )
        )->tag( `CheckBox`
            )->a( n = `text`     v = `Right to left`
            )->a( n = `tooltip`  v = `A table has its first column at the right, an HTML text starts at the right`
            )->a( n = `selected` v = client->_bind( ms_edit-rtl )
            )->a( n = `visible`  v = client->_bind( ms_show-rtl )
            )->a( n = `select`   v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Corner radius (mm)`
            )->a( n = `visible` v = client->_bind( ms_show-radius )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-radius )
            )->a( n = `min`     v = `0`
            )->a( n = `visible` v = client->_bind( ms_show-radius )
            )->a( n = `change`  v = client->_event( `APPLY` ) ).

    " where it stands
    group = view_group( parent   = area
                        group    = `PLACE`
                        title    = `Position and size`
                        visible  = client->_bind( ms_show-place )
                        expanded = `true` ).
    content = group->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable`    v = `true`
        )->a( n = `layout`      v = `ResponsiveGridLayout`
        )->a( n = `labelSpanXL` v = `4`
        )->a( n = `labelSpanL`  v = `4`
        )->a( n = `labelSpanM`  v = `4`
        )->a( n = `labelSpanS`  v = `4`
        )->a( n = `columnsXL`   v = `1`
        )->a( n = `columnsL`    v = `1`
        )->a( n = `columnsM`    v = `1`

        )->ele( n = `content` ns = `f` ).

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
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Angle (degrees)`
            )->a( n = `visible` v = client->_bind( ms_show-rotate )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-angle )
            )->a( n = `min`     v = `-360`
            )->a( n = `max`     v = `360`
            )->a( n = `step`    v = `15`
            )->a( n = `visible` v = client->_bind( ms_show-rotate )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Opacity`
            )->a( n = `visible` v = client->_bind( ms_show-rotate )
        )->tag( `StepInput`
            )->a( n = `value`        v = client->_bind( ms_edit-opacity )
            )->a( n = `min`          v = `0`
            )->a( n = `max`          v = `1`
            )->a( n = `step`         v = `0.1`
            )->a( n = `displayValuePrecision` v = `2`
            )->a( n = `tooltip`      v = `Between 0 and 1 - 0 for opaque`
            )->a( n = `visible`      v = client->_bind( ms_show-rotate )
            )->a( n = `change`       v = client->_event( `APPLY` ) ).

    view_table( area ).

    " what only some forms need: closed until somebody asks for it
    group = view_group( parent   = area
                        group    = `MORE`
                        title    = `Conditions and outline`
                        visible  = client->_bind( ms_show-more )
                        expanded = client->_bind( mv_more ) ).
    content = group->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable`    v = `true`
        )->a( n = `layout`      v = `ResponsiveGridLayout`
        )->a( n = `labelSpanXL` v = `4`
        )->a( n = `labelSpanL`  v = `4`
        )->a( n = `labelSpanM`  v = `4`
        )->a( n = `labelSpanS`  v = `4`
        )->a( n = `columnsXL`   v = `1`
        )->a( n = `columnsL`    v = `1`
        )->a( n = `columnsM`    v = `1`

        )->ele( n = `content` ns = `f` ).

    content->tag( `Label`
        )->a( n = `text`    v = `Printed if`
        )->a( n = `visible` v = client->_bind( ms_show-condition ) ).
    " a field of the class, picked or typed - !FIELD is typed
    content->ele( `ComboBox`
        )->a( n = `value`       v = client->_bind( ms_edit-condition )
        )->a( n = `placeholder` v = `a field: printed when it is filled, !FIELD when empty`
        )->a( n = `visible`     v = client->_bind( ms_show-condition )
        )->a( n = `change`      v = client->_event( `APPLY` )
        )->a( n = `items`       v = client->_bind( mt_choice_cond )
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `{PATH}`
            )->a( n = `text` v = `{PATH}` ).
    content->tag( `Label`
        )->a( n = `text`    v = `In block`
        )->a( n = `visible` v = client->_bind( ms_show-block ) ).
    " one of the blocks of the form - or drag the row onto the block
    content->ele( `ComboBox`
        )->a( n = `value`       v = client->_bind( ms_edit-block )
        )->a( n = `placeholder` v = `the name of a Block element: once per row`
        )->a( n = `visible`     v = client->_bind( ms_show-block )
        )->a( n = `change`      v = client->_event( `APPLY` )
        )->a( n = `items`       v = client->_bind( mt_choice_block )
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `{PATH}`
            )->a( n = `text` v = `{PATH}` ).
    content->tag( `Label`
        )->a( n = `text`    v = `Bookmark level`
        )->a( n = `visible` v = client->_bind( ms_show-bookmark )
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_edit-bookmark )
            )->a( n = `min`     v = `0`
            )->a( n = `max`     v = `6`
            )->a( n = `tooltip` v = `An entry of the outline at this level - 0 for none`
            )->a( n = `visible` v = client->_bind( ms_show-bookmark )
            )->a( n = `change`  v = client->_event( `APPLY` ) ).

    view_form_properties( body ).

  ENDMETHOD.

  METHOD view_table.

    DATA group TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA content TYPE REF TO /z2ui5/cl_ui5_view_builder.
    group = view_group( parent   = parent
                        group    = `TABLE`
                        title    = `Table`
                        visible  = client->_bind( ms_show-table )
                        expanded = `true` ).

    view_columns( group ).

    content = group->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable`    v = `true`
        )->a( n = `layout`      v = `ResponsiveGridLayout`
        )->a( n = `labelSpanXL` v = `4`
        )->a( n = `labelSpanL`  v = `4`
        )->a( n = `labelSpanM`  v = `4`
        )->a( n = `labelSpanS`  v = `4`
        )->a( n = `columnsXL`   v = `1`
        )->a( n = `columnsL`    v = `1`
        )->a( n = `columnsM`    v = `1`

        )->ele( n = `content` ns = `f` ).

    content->tag( `Label`
        )->a( n = `text` v = `Sums of`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-sum )
            )->a( n = `placeholder` v = `columns added up: NETWR, MENGE`
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Total row`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-total_text )
            )->a( n = `placeholder` v = `Total`
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Subtotal per`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-group )
            )->a( n = `placeholder` v = `a column: a subtotal when it changes`
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Page break`
        )->tag( `CheckBox`
            )->a( n = `text`     v = `carried forward, brought forward`
            )->a( n = `selected` v = client->_bind( ms_edit-carry )
            )->a( n = `select`   v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Lines` ).

    content->ele( `Select`
        )->a( n = `selectedKey` v = client->_bind( ms_edit-border )
        )->a( n = `change`      v = client->_event( `APPLY` )

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `GRID`
            )->a( n = `text` v = `Grid`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `ROWS`
            )->a( n = `text` v = `Between rows`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = `NONE`
            )->a( n = `text` v = `None` ).

    content->tag( `Label`
        )->a( n = `text` v = `Stripes`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-zebra )
            )->a( n = `placeholder` v = `RRGGBB, every second row`
            )->a( n = `maxLength`   v = `7`
            )->a( n = `change`      v = client->_event( `APPLY` ) ).
    content->ele( `Button`
        )->a( n = `id`      v = `color_zebra`
        )->a( n = `icon`    v = `sap-icon://palette`
        )->a( n = `tooltip` v = `Pick a colour`
        )->a( n = `press`   v = client->_event( val = `COLOR_PICK`
                                                arg = `ZEBRA` )
        )->ele( `layoutData`
            )->tag( n = `GridData` ns = `l`
                )->a( n = `span` v = `XL2 L2 M2 S2` ).

    content->tag( `Label`
        )->a( n = `text` v = `Header fill`
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_edit-header_fill )
            )->a( n = `placeholder` v = `RRGGBB, E8E8E8`
            )->a( n = `maxLength`   v = `7`
            )->a( n = `change`      v = client->_event( `APPLY` ) ).
    content->ele( `Button`
        )->a( n = `id`      v = `color_header_fill`
        )->a( n = `icon`    v = `sap-icon://palette`
        )->a( n = `tooltip` v = `Pick a colour`
        )->a( n = `press`   v = client->_event( val = `COLOR_PICK`
                                                arg = `HEADER_FILL` )
        )->ele( `layoutData`
            )->tag( n = `GridData` ns = `l`
                )->a( n = `span` v = `XL2 L2 M2 S2` ).

  ENDMETHOD.

  METHOD view_columns.

    DATA table TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA cells TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_row TYPE string.

    parent->ele( `OverflowToolbar`
        )->tag( `Title`
            )->a( n = `text` v = `Columns`
        )->tag( `ToolbarSpacer`
        )->tag( `Button`
            )->a( n = `text`    v = `Add`
            )->a( n = `icon`    v = `sap-icon://add`
            )->a( n = `tooltip` v = `Add a column - or click a field of the table on the tab Fields`
            )->a( n = `press`   v = client->_event( `COLUMN_ADD` ) ).

    " what every column has, in the width of the pane; the barcode of a
    " column, which few have, is a dialog behind its button
    table = parent->ele( `Table`
        )->a( n = `items` v = client->_bind( mt_column ) ).

    " a column is dragged to its place
    DATA temp592 TYPE string_table.
    CLEAR temp592.
    INSERT `$event.getParameter('draggedControl').getBindingContext().getPath().split('/').pop()` INTO TABLE temp592.
    INSERT `$event.getParameter('droppedControl').getBindingContext().getPath().split('/').pop()` INTO TABLE temp592.
    INSERT `$event.getParameter('dropPosition')` INTO TABLE temp592.
    table->ele( `dragDropConfig`
        )->tag( n = `DragDropInfo` ns = `dnd`
            )->a( n = `sourceAggregation` v = `items`
            )->a( n = `targetAggregation` v = `items`
            )->a( n = `dropPosition`      v = `Between`
            )->a( n = `drop`              v = client->_event(
                                                val   = `COLUMN_MOVE`
                                                t_arg = temp592 ) ).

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
            )->a( n = `width` v = `3.75rem`
            )->tag( `Text`
                )->a( n = `text`    v = `mm`
                )->a( n = `tooltip` v = `The width - 0 shares what the others leave`
        )->end(
        )->ele( `Column`
            )->a( n = `width` v = `3.75rem`
            )->tag( `Text`
                )->a( n = `text` v = `Align`
        )->end(
        )->ele( `Column`
            )->a( n = `width` v = `5rem` ).

    cells = table->ele( `items`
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

    " the values of a column as barcodes, and the column itself
    lv_row = `$event.getSource().getBindingContext().getPath().split('/').pop()`.
    cells->ele( `HBox`
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://bar-code`
            )->a( n = `type`    v = `{= ${SYMBOLOGY} ? 'Emphasized' : 'Transparent' }`
            )->a( n = `tooltip` v = `Print the values of the column as barcodes`
            )->a( n = `press`   v = client->_event( val = `COLUMN_MORE`
                                                    arg = lv_row )
        )->tag( `Button`
            )->a( n = `icon`    v = `sap-icon://delete`
            )->a( n = `type`    v = `Transparent`
            )->a( n = `tooltip` v = `Delete the column`
            )->a( n = `press`   v = client->_event( val = `COLUMN_DELETE`
                                                    arg = lv_row ) ).

  ENDMETHOD.

  METHOD view_form_properties.

    DATA content TYPE REF TO /z2ui5/cl_ui5_view_builder.
    content = parent->ele( `VBox`
        )->a( n = `visible` v = client->_bind( ms_pane-form )
        )->ele( n = `SimpleForm` ns = `f`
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
        )->a( n = `text` v = `Page`
        )->tag( `Label`
            )->a( n = `text` v = `Title`
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-title )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Layout`
        )->tag( `CheckBox`
            )->a( n = `text`     v = `Absolute: drawn on a canvas`
            )->a( n = `tooltip`  v = `Switches the form over: the flow onto a canvas, or back into a flow`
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
        )->tag( n = `Title` ns = `core`
            )->a( n = `text` v = `Header and footer`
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
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Header left / centre / right`
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-header_left )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-header_center )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-header_right )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Footer left / centre / right`
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-footer_left )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`  v = client->_bind( ms_head-footer_center )
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`       v = client->_bind( ms_head-footer_right )
            )->a( n = `placeholder` v = `\{page\} / \{pages\}`
            )->a( n = `change`      v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `First page`
        )->tag( `CheckBox`
            )->a( n = `text`     v = `a header and a footer of its own`
            )->a( n = `selected` v = client->_bind( ms_head-first_page )
            )->a( n = `select`   v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Its header`
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
        )->tag( `Input`
            )->a( n = `value`   v = client->_bind( ms_head-first_header_left )
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`   v = client->_bind( ms_head-first_header_center )
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`   v = client->_bind( ms_head-first_header_right )
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text`    v = `Its footer`
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
        )->tag( `Input`
            )->a( n = `value`   v = client->_bind( ms_head-first_footer_left )
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`   v = client->_bind( ms_head-first_footer_center )
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( `Input`
            )->a( n = `value`   v = client->_bind( ms_head-first_footer_right )
            )->a( n = `visible` v = client->_bind( ms_head-first_page )
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( n = `Title` ns = `core`
            )->a( n = `text` v = `Text flow`
        )->tag( `Label`
            )->a( n = `text` v = `Paragraph before / after (mm)`
        )->tag( `StepInput`
            )->a( n = `value`  v = client->_bind( ms_head-space_before )
            )->a( n = `min`    v = `0`
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `StepInput`
            )->a( n = `value`  v = client->_bind( ms_head-space_after )
            )->a( n = `min`    v = `0`
            )->a( n = `change` v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Keep lines together`
        )->tag( `StepInput`
            )->a( n = `value`   v = client->_bind( ms_head-keep_lines )
            )->a( n = `min`     v = `0`
            )->a( n = `max`     v = `10`
            )->a( n = `tooltip` v = `At least this many lines of a paragraph on a page - 0 for any`
            )->a( n = `change`  v = client->_event( `APPLY` )
        )->tag( n = `Title` ns = `core`
            )->a( n = `text` v = `Files`
        )->tag( `Label`
            )->a( n = `text` v = `Font`
        )->tag( `Text`
            )->a( n = `text` v = client->_bind( ms_head-font_info )
        )->tag( `Label`
        )->tag( n = `FileUploader` ns = `z2ui5`
            )->a( n = `value`             v = client->_bind( mv_upload )
            )->a( n = `path`              v = client->_bind( mv_upload_name )
            )->a( n = `buttonText`        v = `TrueType or OpenType`
            )->a( n = `tooltip`           v = `Embedded, for every character the standard fonts do not have - and for PDF/A`
            )->a( n = `fileType`          v = `ttf,otf,ttc`
            )->a( n = `checkDirectUpload` v = `true`
            )->a( n = `upload`            v = client->_event( `FONT_UPLOAD` )
        )->tag( `Button`
            )->a( n = `text`    v = `Remove the font`
            )->a( n = `icon`    v = `sap-icon://delete`
            )->a( n = `type`    v = `Transparent`
            )->a( n = `visible` v = client->_bind( ms_head-has_font )
            )->a( n = `press`   v = client->_event( `FONT_CLEAR` )
        )->tag( `Label`
            )->a( n = `text` v = `Background`
        )->tag( `Text`
            )->a( n = `text` v = client->_bind( ms_head-background_info )
        )->tag( `Label`
        )->tag( n = `FileUploader` ns = `z2ui5`
            )->a( n = `value`             v = client->_bind( mv_upload )
            )->a( n = `path`              v = client->_bind( mv_upload_name )
            )->a( n = `buttonText`        v = `PDF, every page`
            )->a( n = `tooltip`           v = `The first page of the file under every page - a letterhead`
            )->a( n = `fileType`          v = `pdf`
            )->a( n = `checkDirectUpload` v = `true`
            )->a( n = `upload`            v = client->_event( `BACKGROUND_UPLOAD` )
        )->tag( n = `FileUploader` ns = `z2ui5`
            )->a( n = `value`             v = client->_bind( mv_upload )
            )->a( n = `path`              v = client->_bind( mv_upload_name )
            )->a( n = `buttonText`        v = `PDF, first page`
            )->a( n = `fileType`          v = `pdf`
            )->a( n = `checkDirectUpload` v = `true`
            )->a( n = `upload`            v = client->_event( `BACKGROUND_FIRST_UPLOAD` )
        )->tag( `Button`
            )->a( n = `text`    v = `Remove the background`
            )->a( n = `icon`    v = `sap-icon://delete`
            )->a( n = `type`    v = `Transparent`
            )->a( n = `visible` v = client->_bind( ms_head-has_background )
            )->a( n = `press`   v = client->_event( `BACKGROUND_CLEAR` )
        )->tag( `Label`
            )->a( n = `text` v = `Archive`
        )->tag( `CheckBox`
            )->a( n = `text`     v = `PDF/A-3b - needs the font above`
            )->a( n = `selected` v = client->_bind( ms_head-pdfa )
            )->a( n = `select`   v = client->_event( `APPLY` )
        )->tag( `Label`
            )->a( n = `text` v = `Direction`
        )->tag( `CheckBox`
            )->a( n = `text`     v = `Right to left - tables mirrored, texts at the right`
            )->a( n = `tooltip`  v = `For Arabic and Hebrew - they need the font above`
            )->a( n = `selected` v = client->_bind( ms_head-rtl )
            )->a( n = `select`   v = client->_event( `APPLY` ) ).

  ENDMETHOD.

  METHOD popup_code.

    " what is on screen, and the one thing that would keep it from compiling
    DATA lv_hint TYPE string.
    DATA lv_type TYPE string.
    DATA li_data TYPE REF TO zabaputil_if_util_pdf_data.
    DATA popup TYPE REF TO /z2ui5/cl_ui5_view_builder.
    lv_hint = `The whole class: the definition as it is in the editor, and its implementation with the form in get( ). Create the class with it, or replace its source.`.
    lv_type = `Information`.
    IF zabaputil_cl_util_pdf_source=>class_name( mv_definition ) IS INITIAL.
      lv_hint = `There is no class in the editor, so this one is made for the form: its attributes are the fields the form names.`.
    ELSEIF zabaputil_cl_util_pdf_source=>has_interface( mv_definition ) = abap_false.
      lv_hint = |The definition does not name the interface of a form. Add INTERFACES { to_lower(
                    zabaputil_cl_util_pdf_context=>rtti_get_ref_type_name( li_data ) ) }. to its public section, or the class does not compile.|.
      lv_type = `Warning`.
    ENDIF.

    DATA temp2 TYPE xsdboolean.
    temp2 = boolc( mv_unknown_all IS NOT INITIAL ).
    popup = /z2ui5/cl_ui5_view_builder=>factory(
        )->ele( n = `FragmentDefinition` ns = `core`
            )->a( n = `xmlns`      v = `sap.m`
            )->a( n = `xmlns:core` v = `sap.ui.core`
            )->a( n = `xmlns:code` v = `sap.ui.codeeditor`

            )->ele( `Dialog`
                )->a( n = `afterClose`    v = client->_event( `POPUP_CLOSED` )
                )->a( n = `title`         v = `Export: the form as an ABAP class`
                )->a( n = `contentWidth`  v = `70rem`
                )->a( n = `contentHeight` v = `38rem`

                )->tag( `MessageStrip`
                    )->a( n = `text`     t = lv_hint
                    )->a( n = `type`     v = lv_type
                    )->a( n = `showIcon` v = `true`
                    )->a( n = `class`    v = `sapUiTinyMargin`

                )->tag( `MessageStrip`
                    )->a( n = `text`     v = client->_bind( mv_unknown_all )
                    )->a( n = `type`     v = `Warning`
                    )->a( n = `showIcon` v = `true`
                    )->a( n = `visible`  b = temp2
                    )->a( n = `class`    v = `sapUiTinyMargin`

                )->ele( `IconTabBar`
                    )->a( n = `expandable`          v = `false`
                    )->a( n = `applyContentPadding` v = `false`

                    )->ele( `items`

                        )->ele( `IconTabFilter`
                            )->a( n = `key`  v = `CLASS`
                            )->a( n = `text` v = `Class`
                            )->tag( n = `CodeEditor` ns = `code`
                                )->a( n = `type`     v = `abap`
                                )->a( n = `value`    v = client->_bind( mv_code )
                                )->a( n = `editable` v = `false`
                                )->a( n = `height`   v = `28rem`
                        )->end(

                        )->ele( `IconTabFilter`
                            )->a( n = `key`  v = `CALL`
                            )->a( n = `text` v = `Print it`
                            )->tag( n = `CodeEditor` ns = `code`
                                )->a( n = `type`     v = `abap`
                                )->a( n = `value`    v = client->_bind( mv_call )
                                )->a( n = `editable` v = `false`
                                )->a( n = `height`   v = `28rem`
                        )->end(

                        )->ele( `IconTabFilter`
                            )->a( n = `key`  v = `CALL_702`
                            )->a( n = `text` v = `Print it, 7.02`
                            )->tag( n = `CodeEditor` ns = `code`
                                )->a( n = `type`     v = `abap`
                                )->a( n = `value`    v = client->_bind( mv_call_classic )
                                )->a( n = `editable` v = `false`
                                )->a( n = `height`   v = `28rem`
                        )->end(

                    )->end(
                )->end(

                )->ele( `buttons`
                    )->tag( `Button`
                        )->a( n = `text`  v = `Copy class`
                        )->a( n = `icon`  v = `sap-icon://copy`
                        )->a( n = `type`  v = `Emphasized`
                        )->a( n = `press` v = client->_event( `CODE_COPY` )
                    )->tag( `Button`
                        )->a( n = `text`  v = `Copy call`
                        )->a( n = `icon`  v = `sap-icon://copy`
                        )->a( n = `press` v = client->_event( `CALL_COPY` )
                    )->tag( `Button`
                        )->a( n = `text`    v = `Copy 7.02 call`
                        )->a( n = `icon`    v = `sap-icon://copy`
                        )->a( n = `tooltip` v = `For a release before 7.40: no NEW, no VALUE, no inline declarations`
                        )->a( n = `press`   v = client->_event( `CALL_COPY_CLASSIC` )
                    )->tag( `Button`
                        )->a( n = `text`    v = `Download`
                        )->a( n = `icon`    v = `sap-icon://download`
                        )->a( n = `tooltip` v = `The class as a file - Import reads it again`
                        )->a( n = `press`   v = client->_event( `CODE_DOWNLOAD` )
                    )->tag( `Button`
                        )->a( n = `text`  v = `Close`
                        )->a( n = `press` v = client->follow_up_action( /z2ui5/if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD popup_paste.

    DATA popup TYPE REF TO /z2ui5/cl_ui5_view_builder.
    popup = /z2ui5/cl_ui5_view_builder=>factory(
        )->ele( n = `FragmentDefinition` ns = `core`
            )->a( n = `xmlns`       v = `sap.m`
            )->a( n = `xmlns:core`  v = `sap.ui.core`
            )->a( n = `xmlns:z2ui5` v = `z2ui5.cc`

            )->ele( `Dialog`
                )->a( n = `afterClose`   v = client->_event( `POPUP_CLOSED` )
                )->a( n = `title`        v = `Import: the source of a class`
                )->a( n = `contentWidth` v = `64rem`

                )->tag( `TextArea`
                    )->a( n = `value`       v = client->_bind( mv_paste )
                    )->a( n = `placeholder` v = `The source of a class - with its implementation, or the definition alone`
                    )->a( n = `rows`        v = `22`
                    )->a( n = `width`       v = `100%`
                    )->a( n = `wrapping`    v = `Off`
                )->tag( n = `FileUploader` ns = `z2ui5`
                    )->a( n = `value`             v = client->_bind( mv_upload )
                    )->a( n = `path`              v = client->_bind( mv_upload_name )
                    )->a( n = `buttonText`        v = `Or a file`
                    )->a( n = `tooltip`           v = `The file Export has downloaded, or any source of a class`
                    )->a( n = `fileType`          v = `abap,txt`
                    )->a( n = `checkDirectUpload` v = `true`
                    )->a( n = `upload`            v = client->_event( `PASTE_FILE` )

                )->ele( `beginButton`
                    )->tag( `Button`
                        )->a( n = `text`  v = `Import`
                        )->a( n = `type`  v = `Emphasized`
                        )->a( n = `press` v = client->_event( `PASTE_OPEN` )
                )->end(

                )->ele( `endButton`
                    )->tag( `Button`
                        )->a( n = `text`  v = `Cancel`
                        )->a( n = `press` v = client->follow_up_action( /z2ui5/if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD on_event.
    DATA event TYPE string.
    DATA lv_drawn TYPE abap_bool.

    " what the user drew and typed is in the bound attributes: take it over
    " first, whatever the event is. The canvas before the properties - it may
    " have removed the element they belong to
    mv_refreshed = abap_false.
    lv_drawn = design_store( ).
    edit_store( ).

    event = client->get_event( ).
    CASE event.
      WHEN `UNDO` OR `REDO` OR `UNDO_KEY` OR `REDO_KEY`.
        " what was typed or drawn since the last roundtrip is a step too
        undo_commit( ).
        IF lv_drawn = abap_true AND ( event = `UNDO_KEY` OR event = `REDO_KEY` ).
          " the key was pressed on the canvas, which has taken its own step
          " back already: that is the news, and it is not undone again
          refresh( ).
        ELSE.
          DATA temp3 TYPE xsdboolean.
          temp3 = boolc( event = `REDO` OR event = `REDO_KEY` ).
          undo_step( temp3 ).
        ENDIF.
      WHEN `SELECT` OR `ADD_TEXT` OR `ADD_TABLE` OR `ADD_LINE` OR `ADD_RECT` OR `ADD_SPACE` OR `ADD_PAGE_BREAK`
          OR `ADD_IMAGE` OR `ADD_BARCODE` OR `ADD_REPEAT` OR `ADD_HTML` OR `IMAGE_UPLOAD` OR `IMAGE_CLEAR`
          OR `FONT_UPLOAD` OR `BACKGROUND_UPLOAD` OR `BACKGROUND_FIRST_UPLOAD` OR `FONT_CLEAR` OR `BACKGROUND_CLEAR`
          OR `DELETE` OR `UP` OR `DOWN` OR `COLUMN_ADD` OR `COLUMN_DELETE` OR `FIELD` OR `APPLY` OR `DESIGN`
          OR `MODEL` OR `DUPLICATE` OR `DUPLICATE_KEY` OR `MOVE` OR `COLOR_SET` OR `FIELD_INSERT` OR `DECLARE`
          OR `COPY` OR `PASTE_ELEMENTS` OR `MULTI_DELETE` OR `MULTI_DUPLICATE` OR `CANVAS_SELECT`
          OR `HIDE` OR `DELETE_KEY` OR `COLUMN_MOVE` OR `COLUMN_OK` OR `SAMPLE_APPLY` OR `SAMPLE_RESET` OR `MULTI_LOOK`.
        on_event_element( ).
        refresh( ).
        " the strip above the code is drawn with the view: a new message
        " draws it again
        IF event = `MODEL` AND mv_tab = `CLASS` AND lines( mt_check ) <> mv_check_count.
          view_display( ).
        ENDIF.
      WHEN OTHERS.
        on_event_form( ).
    ENDCASE.

    " what was typed and came with an event that draws nothing anew - a
    " tab, a dialog - is in the form all the same: the list and the printout
    " follow it
    IF mv_refreshed = abap_false AND undo_form( ) <> ms_undo_now-form.
      refresh( ).
    ENDIF.

    " a step of the history, when the form is another one now
    undo_commit( ).
    shortcuts( ).

    " what is on screen now is the draft of this browser - unless the
    " event was the draft itself, or nothing changed
    IF event <> `DRAFT` AND event <> `TAB` AND event <> `VIEW` AND event <> `CODE_COPY` AND event <> `CALL_COPY`
        AND event <> `CALL_COPY_CLASSIC` AND event <> `DOWNLOAD` AND event <> `PASTE` AND event <> `PANE`
        AND event <> `COLOR_PICK` AND event <> `POPUP_CLOSED` AND event <> `SAMPLES` AND event <> `SAMPLE_PICK`
        AND event <> `MULTI` AND event <> `COPY` AND event <> `CANVAS_SELECT` AND event <> `CHECK`
        AND event <> `CHECK_GO` AND event <> `SAMPLE_EDIT` AND event <> `COLUMN_MORE` AND event <> `PANE_FORM`
        AND event <> `CODE_DOWNLOAD` AND event <> `SAMPLE_APPLY` AND event <> `SAMPLE_RESET` AND event <> `HELP`.
      draft_store( ).
    ENDIF.

  ENDMETHOD.

  METHOD on_event_element.

    DATA lv_index TYPE i.
    DATA lv_target TYPE i.
    DATA lt_index TYPE ty_t_index.
    DATA lv_ok TYPE abap_bool.
    DATA lr_none TYPE REF TO data.
    FIELD-SYMBOLS <image> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    FIELD-SYMBOLS <element> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.

    CASE client->get_event( ).

      WHEN `SELECT`.
        " the position in the list, counted from 0
        lv_index = client->get_event_arg( ).
        mv_selected = lv_index + 1.
        pane_set( `ELEMENT` ).

      WHEN `CANVAS_SELECT`.
        " a click on the canvas: the position of the row, counted from 0.
        " The rows the canvas had are the elements by now, in their order -
        " all but the hidden ones, which it was not given
        lv_index = client->get_event_arg( ).
        lv_target = -1.
        LOOP AT mt_element ASSIGNING <element> WHERE hidden = abap_false.
          lv_target = lv_target + 1.
          IF lv_target = lv_index.
            mv_selected = sy-tabix.
            pane_set( `ELEMENT` ).
            EXIT.
          ENDIF.
        ENDLOOP.

      WHEN `HIDE`.
        " the eye of a row: the element stays in the form and is not printed
        lv_index = element_of( client->get_event_arg( ) ).
        IF lv_index >= 1 AND lv_index <= lines( mt_element ).
          READ TABLE mt_element INDEX lv_index ASSIGNING <element>.
          DATA temp4 TYPE xsdboolean.
          temp4 = boolc( <element>-hidden = abap_false ).
          <element>-hidden = temp4.
        ENDIF.

      WHEN `ADD_TEXT`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-text ).
      WHEN `ADD_TABLE`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-table ).
      WHEN `ADD_LINE`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-line ).
      WHEN `ADD_RECT`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-rect ).
      WHEN `ADD_SPACE`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-spacer ).
      WHEN `ADD_PAGE_BREAK`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-page_break ).
      WHEN `ADD_IMAGE`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-image ).
      WHEN `ADD_BARCODE`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-barcode ).
      WHEN `ADD_REPEAT`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-repeat ).
      WHEN `ADD_HTML`.
        element_add( zabaputil_cl_util_pdf_form=>cs_type-html ).

      WHEN `IMAGE_UPLOAD`.
        image_upload( ).

      WHEN `FONT_UPLOAD`.
        form_upload( `FONT` ).
      WHEN `BACKGROUND_UPLOAD`.
        form_upload( `BACKGROUND` ).
      WHEN `BACKGROUND_FIRST_UPLOAD`.
        form_upload( `BACKGROUND_FIRST` ).
      WHEN `FONT_CLEAR`.
        CLEAR ms_form_rest-fallback_font.
      WHEN `BACKGROUND_CLEAR`.
        CLEAR ms_form_rest-background.
        CLEAR ms_form_rest-background_first.

      WHEN `IMAGE_CLEAR`.
        IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
          READ TABLE mt_element INDEX mv_selected ASSIGNING <image>.
          CLEAR <image>-image.
        ENDIF.

      WHEN `DELETE`.
        " the bin of a row, or the selected element
        element_delete( element_of( client->get_event_arg( ) ) ).

      WHEN `DUPLICATE` OR `DUPLICATE_KEY`.
        element_copy( element_of( client->get_event_arg( ) ) ).

      WHEN `MULTI_DELETE` OR `DELETE_KEY`.
        " the bin of the bar, or the Delete key in the list: the ticked
        " rows, or the selected element when none is ticked
        " from the last one on, so that the others keep their places
        lt_index = marked( ).
        SORT lt_index DESCENDING.
        LOOP AT lt_index INTO lv_index.
          element_delete( lv_index ).
        ENDLOOP.
        CLEAR mt_list.

      WHEN `MULTI_DUPLICATE`.
        lt_index = marked( ).
        SORT lt_index DESCENDING.
        LOOP AT lt_index INTO lv_index.
          element_copy( lv_index ).
        ENDLOOP.
        CLEAR mt_list.

      WHEN `MULTI_LOOK`.
        look_copy( ).

      WHEN `COPY`.
        " the ticked rows or the selected element: they stay until others
        " are copied, whatever form is opened
        lt_index = marked( ).
        IF lt_index IS NOT INITIAL.
          CLEAR mt_clip.
          LOOP AT lt_index INTO lv_index.
            FIELD-SYMBOLS <temp594> LIKE LINE OF mt_element.
            DATA temp595 LIKE sy-tabix.
            temp595 = sy-tabix.
            READ TABLE mt_element INDEX lv_index ASSIGNING <temp594>.
            sy-tabix = temp595.
            IF sy-subrc <> 0.
              ASSERT 1 = 0.
            ENDIF.
            INSERT <temp594> INTO TABLE mt_clip.
          ENDLOOP.
          client->message_toast_display( |Copied: { lines( mt_clip ) } - Add puts them into this form or another one| ).
        ENDIF.

      WHEN `PASTE_ELEMENTS`.
        element_paste( ).

      WHEN `FIELD_INSERT`.
        " a field out of the menu next to the text, behind what is there
        lv_index = client->get_event_arg( ).
        lv_index = lv_index + 1.
        IF mv_selected >= 1 AND mv_selected <= lines( mt_element ) AND lv_index >= 1 AND lv_index <= lines( mt_insert ).
          READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
          FIELD-SYMBOLS <temp596> LIKE LINE OF mt_insert.
          DATA temp597 LIKE sy-tabix.
          temp597 = sy-tabix.
          READ TABLE mt_insert INDEX lv_index ASSIGNING <temp596>.
          sy-tabix = temp597.
          IF sy-subrc <> 0.
            ASSERT 1 = 0.
          ENDIF.
          DATA temp5 TYPE xsdboolean.
          temp5 = boolc( <element>-type = zabaputil_cl_util_pdf_form=>cs_type-barcode ).
          <element>-text = <element>-text && placeholder(
                               path  = <temp596>-path
                               plain = temp5 ).
        ENDIF.

      WHEN `DECLARE`.
        declare( ).

      WHEN `COLUMN_MOVE`.
        lv_index = client->get_event_arg( ).
        lv_target = client->get_event_arg( 2 ).
        column_drop( from     = lv_index + 1
                     to       = lv_target + 1
                     position = client->get_event_arg( 3 ) ).

      WHEN `COLUMN_OK`.
        " the dialog of a column's barcode: what it holds is taken over already
        client->popup_destroy( ).
        mv_popup = abap_false.

      WHEN `SAMPLE_APPLY`.
        " a text that is no JSON stays in the dialog, and says so
        IF mv_sample_json IS NOT INITIAL.
          lv_index = 0.
          lv_ok = abap_true.
          json_value( EXPORTING json   = mv_sample_json
                                target = lr_none
                      CHANGING  pos    = lv_index
                                ok     = lv_ok ).
          json_blank( EXPORTING json = mv_sample_json
                      CHANGING  pos  = lv_index ).
          IF lv_ok = abap_false OR lv_index < strlen( mv_sample_json ) OR condense( mv_sample_json ) NP `{*`.
            client->message_box_display(
                text = `The data is no JSON object. It is written like { "VBELN": "80004711", "T_ITEMS": [ { "POSNR": 10 } ] } - ` &&
                       `the names are the attributes of the class.`
                type = `error` ).
            RETURN.
          ENDIF.
        ENDIF.
        client->popup_destroy( ).
        mv_popup = abap_false.
        mv_json = mv_sample_json.
        sample_take( ).
        mv_print_force = abap_true.

      WHEN `SAMPLE_RESET`.
        client->popup_destroy( ).
        mv_popup = abap_false.
        CLEAR mt_sample_set.
        CLEAR mv_json.
        mv_print_force = abap_true.

      WHEN `MOVE`.
        " a row dragged onto another one: both counted from 0
        lv_index = client->get_event_arg( ).
        lv_target = client->get_event_arg( 2 ).
        element_drop( from     = lv_index + 1
                      to       = lv_target + 1
                      position = client->get_event_arg( 3 ) ).
        CLEAR mt_list.

      WHEN `COLOR_SET`.
        client->popover_destroy( ).
        color_set( field = client->get_event_arg( )
                   val   = client->get_event_arg( 2 ) ).

      WHEN `FIELD`.
        lv_index = client->get_event_arg( ).
        field_use( lv_index + 1 ).

      WHEN `UP`.
        element_move( -1 ).
        CLEAR mt_list.
      WHEN `DOWN`.
        element_move( 1 ).
        CLEAR mt_list.

      WHEN `COLUMN_ADD`.
        IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
          READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
          DATA temp598 TYPE zabaputil_cl_util_pdf_form=>ty_s_column.
          CLEAR temp598.
          temp598-name = `NAME`.
          temp598-title = `Title`.
          temp598-width = 0.
          temp598-align = `L`.
          INSERT temp598 INTO TABLE <element>-t_column.
        ENDIF.

      WHEN `COLUMN_DELETE`.
        lv_index = client->get_event_arg( ).
        lv_index = lv_index + 1.
        IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
          READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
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
    DATA lv_row TYPE i.
    DATA ls_problem TYPE ty_s_problem.
    DATA lv_file TYPE string.

    CASE client->get_event( ).

      WHEN `NEW`.
        " a form with changes is not replaced without a word
        IF mt_undo IS NOT INITIAL AND mt_element IS NOT INITIAL.
          popup_confirm( `NEW` ).
        ELSE.
          form_new( ).
        ENDIF.

      WHEN `CONFIRM_OK`.
        client->popup_destroy( ).
        mv_popup = abap_false.
        IF mv_confirm = `SAMPLE_OPEN`.
          sample_set( mv_sample ).
          view_display( ).
        ELSE.
          form_new( ).
        ENDIF.
        CLEAR mv_confirm.

      WHEN `HELP`.
        popover_help( client->get_event_arg( ) ).

      WHEN `SAMPLE`.
        sample_set( client->get_event_arg( ) ).
        view_display( ).

      WHEN `TAB`.
        " another content of the left pane; the tab itself is bound
        view_display( ).

      WHEN `MULTI`.
        " the list with a box to tick on every row, or without; the switch
        " is bound, and no row is ticked to begin with
        CLEAR mt_list.
        refresh( ).
        view_display( ).

      WHEN `SAMPLES`.
        DATA temp599 TYPE /z2ui5/cl_pdf_editor=>ty_t_gallery.
        CLEAR temp599.
        DATA temp69 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
        temp69 = /z2ui5/cl_pdf_samples=>list( ).
        DATA ls_sample LIKE LINE OF temp69.
        LOOP AT temp69 INTO ls_sample.
          DATA temp600 LIKE LINE OF temp599.
          temp600-id = ls_sample-id.
          temp600-title = ls_sample-title.
          temp600-info = ls_sample-info.
          INSERT temp600 INTO TABLE temp599.
        ENDLOOP.
        mt_gallery = temp599.
        IF mt_gallery IS NOT INITIAL.
          FIELD-SYMBOLS <temp601> LIKE LINE OF mt_gallery.
          DATA temp602 LIKE sy-tabix.
          temp602 = sy-tabix.
          READ TABLE mt_gallery INDEX 1 ASSIGNING <temp601>.
          sy-tabix = temp602.
          IF sy-subrc <> 0.
            ASSERT 1 = 0.
          ENDIF.
          gallery_pick( <temp601>-id ).
        ENDIF.
        mv_popup = abap_true.
        popup_samples( ).

      WHEN `SAMPLE_PICK`.
        lv_row = client->get_event_arg( ).
        lv_row = lv_row + 1.
        IF lv_row >= 1 AND lv_row <= lines( mt_gallery ).
          FIELD-SYMBOLS <temp603> LIKE LINE OF mt_gallery.
          DATA temp604 LIKE sy-tabix.
          temp604 = sy-tabix.
          READ TABLE mt_gallery INDEX lv_row ASSIGNING <temp603>.
          sy-tabix = temp604.
          IF sy-subrc <> 0.
            ASSERT 1 = 0.
          ENDIF.
          gallery_pick( <temp603>-id ).
        ENDIF.

      WHEN `SAMPLE_OPEN`.
        client->popup_destroy( ).
        IF mt_undo IS NOT INITIAL AND mt_element IS NOT INITIAL.
          popup_confirm( `SAMPLE_OPEN` ).
        ELSE.
          mv_popup = abap_false.
          sample_set( mv_sample ).
          view_display( ).
        ENDIF.

      WHEN `PANE_FORM`.
        " the row above the list: the header and the footer are the form's
        pane_set( `FORM` ).

      WHEN `CHECK`.
        mv_popup = abap_true.
        popup_check( ).

      WHEN `CHECK_GO`.
        " a row of the list: to the element it is about, or to where the
        " class or the form is changed
        client->popup_destroy( ).
        mv_popup = abap_false.
        lv_row = client->get_event_arg( ).
        lv_row = lv_row + 1.
        IF lv_row >= 1 AND lv_row <= lines( mt_problem ).
          READ TABLE mt_problem INDEX lv_row INTO ls_problem.
          IF ls_problem-element >= 1 AND ls_problem-element <= lines( mt_element ).
            mv_selected = ls_problem-element.
            mv_tab = `ELEMENTS`.
            pane_set( `ELEMENT` ).
          ELSEIF ls_problem-target = `CLASS`.
            mv_tab = `CLASS`.
          ELSE.
            pane_set( `FORM` ).
          ENDIF.
        ENDIF.
        refresh( ).
        view_display( ).

      WHEN `SAMPLE_EDIT`.
        mv_sample_json = mv_json.
        sample_list( ).
        mv_popup = abap_true.
        popup_sample( ).

      WHEN `COLUMN_MORE`.
        lv_row = client->get_event_arg( ).
        popup_column( lv_row + 1 ).

      WHEN `CODE_DOWNLOAD`.
        " the class as a file, to keep and to import again
        lv_file = to_lower( zabaputil_cl_util_pdf_source=>class_name( mv_code ) ).
        IF lv_file IS INITIAL.
          lv_file = `form`.
        ENDIF.
        DATA temp605 TYPE string_table.
        CLEAR temp605.
        DATA temp70 LIKE LINE OF temp605.
        temp70 = `data:text/plain;base64,` && zabaputil_cl_util_pdf_context=>conv_encode_x_base64(
zabaputil_cl_util_pdf_context=>conv_get_xstring_by_string( mv_code ) ).
        INSERT temp70 INTO TABLE temp605.
        DATA temp71 LIKE LINE OF temp605.
        temp71 = |{ lv_file }.clas.abap|.
        INSERT temp71 INTO TABLE temp605.
        client->follow_up_action(
            val   = /z2ui5/if_client=>cs_event-download_b64_file
            t_arg = temp605 ).

      WHEN `PASTE_FILE`.
        " a file picked in the Import dialog: its text is what was pasted
        IF mv_upload IS NOT INITIAL.
          mv_paste = zabaputil_cl_util_pdf_context=>conv_get_string_by_xstring(
                         zabaputil_cl_util_pdf_context=>conv_decode_x_base64( substring_after( val = mv_upload
                                                                                               sub = `base64,` ) ) ).
          CLEAR mv_upload.
          form_paste( ).
        ENDIF.

      WHEN `PANE`.
        " the other content of the middle pane; both are in the view
        pane_set( mv_pane ).

      WHEN `COLOR_PICK`.
        popover_color( client->get_event_arg( ) ).

      WHEN `POPUP_CLOSED`.
        mv_popup = abap_false.

      WHEN `LAYOUT`.
        " the other layout is another third pane, and other buttons
        mv_show_pdf = abap_false.
        layout_switch( ).
        refresh( ).
        view_display( ).

      WHEN `DRAFT`.
        draft_restore( client->get_event_arg( ) ).

      WHEN `VIEW`.
        " the switch above the right pane; its key is bound
        DATA temp6 TYPE xsdboolean.
        temp6 = boolc( mv_view = `PDF` ).
        mv_show_pdf = temp6.
        refresh( ).
        view_display( ).

      WHEN `CODE`.
        mv_code = code( ).
        mv_call = call( ).
        mv_call_classic = call( abap_true ).
        mv_popup = abap_true.
        popup_code( ).

      WHEN `CODE_COPY`.
        DATA temp607 TYPE string_table.
        CLEAR temp607.
        INSERT mv_code INTO TABLE temp607.
        client->follow_up_action( val   = /z2ui5/if_client=>cs_event-clipboard_copy
                                  t_arg = temp607 ).
        client->message_toast_display( `The class is copied` ).

      WHEN `CALL_COPY`.
        DATA temp609 TYPE string_table.
        CLEAR temp609.
        INSERT mv_call INTO TABLE temp609.
        client->follow_up_action( val   = /z2ui5/if_client=>cs_event-clipboard_copy
                                  t_arg = temp609 ).
        client->message_toast_display( `The call is copied` ).

      WHEN `CALL_COPY_CLASSIC`.
        DATA temp611 TYPE string_table.
        CLEAR temp611.
        INSERT mv_call_classic INTO TABLE temp611.
        client->follow_up_action( val   = /z2ui5/if_client=>cs_event-clipboard_copy
                                  t_arg = temp611 ).
        client->message_toast_display( `The 7.02 call is copied` ).

      WHEN `PASTE`.
        CLEAR mv_paste.
        mv_popup = abap_true.
        popup_paste( ).

      WHEN `PASTE_OPEN`.
        form_paste( ).

      WHEN `DOWNLOAD`.
        " a form that has never printed has no file yet: print it now, and
        " hand over nothing when it still does not
        IF mv_pdf IS INITIAL OR mv_stale = abap_true.
          CLEAR mv_pdf.
          preview( sample( ) ).
          mv_stale = abap_false.
        ENDIF.
        IF mv_pdf IS INITIAL.
          client->message_box_display( text = `The form does not print, so there is no PDF to download yet.`
                                       type = `error` ).
          RETURN.
        ENDIF.
        lv_file = to_lower( zabaputil_cl_util_pdf_source=>class_name( mv_definition ) ).
        IF lv_file IS INITIAL.
          lv_file = `form`.
        ENDIF.
        DATA temp613 TYPE string_table.
        CLEAR temp613.
        INSERT mv_pdf INTO TABLE temp613.
        DATA temp72 LIKE LINE OF temp613.
        temp72 = |{ lv_file }.pdf|.
        INSERT temp72 INTO TABLE temp613.
        client->follow_up_action( val   = /z2ui5/if_client=>cs_event-download_b64_file
                                  t_arg = temp613 ).

    ENDCASE.

  ENDMETHOD.

  METHOD refresh.

    DATA ls_row TYPE ty_s_row.
    DATA lt_old LIKE mt_list.
    DATA lv_footer TYPE string.
    DATA lr_data TYPE REF TO data.
    FIELD-SYMBOLS <sample> TYPE data.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.
    DATA lv_index LIKE sy-tabix.
    DATA lt_unknown TYPE string_table.
    DATA ls_unknown LIKE LINE OF mt_unknown.
    DATA lv_unknown TYPE string.

    " the class as the editor has it: its name, and sample values for what
    " it declares - for the fields the form is offered and for the printout
    ms_head-data_class = zabaputil_cl_util_pdf_source=>class_name( mv_definition ).
    mv_title = `PDF Form Editor`.
    IF ms_head-data_class IS NOT INITIAL.
      mv_title = |PDF Form Editor: { to_lower( ms_head-data_class ) }|.
    ENDIF.
    mt_check = zabaputil_cl_util_pdf_source=>check( mv_definition ).

    " the files the form carries
    DATA temp7 TYPE xsdboolean.
    temp7 = boolc( ms_form_rest-fallback_font IS NOT INITIAL ).
    ms_head-has_font = temp7.
    DATA temp615 TYPE /z2ui5/cl_pdf_editor=>ty_s_head-font_info.
    IF ms_head-has_font = abap_true.
      temp615 = |A TrueType font, { xstrlen( ms_form_rest-fallback_font ) } bytes|.
    ELSE.
      temp615 = `None: the standard fonts, Western European text`.
    ENDIF.
    ms_head-font_info = temp615.
    DATA temp8 TYPE xsdboolean.
    temp8 = boolc( ms_form_rest-background IS NOT INITIAL OR ms_form_rest-background_first IS NOT INITIAL ).
    ms_head-has_background = temp8.
    ms_head-background_info = `None`.
    IF ms_form_rest-background IS NOT INITIAL.
      ms_head-background_info = |Every page: a PDF of { xstrlen( ms_form_rest-background ) } bytes|.
    ENDIF.
    IF ms_form_rest-background_first IS NOT INITIAL.
      DATA temp616 TYPE string.
      IF ms_form_rest-background IS NOT INITIAL.
        temp616 = |{ ms_head-background_info }; |.
      ELSE.
        CLEAR temp616.
      ENDIF.
      ms_head-background_info = temp616 &&
                                |the first page: a PDF of { xstrlen( ms_form_rest-background_first ) } bytes|.
    ENDIF.

    mv_refreshed = abap_true.
    lr_data = sample( ).
    field_list( lr_data ).

    " without a class nothing is declared, and there is nothing to say
    CLEAR mt_unknown.
    IF lr_data IS BOUND AND ms_head-data_class IS NOT INITIAL.
      ASSIGN lr_data->* TO <sample>.
      mt_unknown = zabaputil_cl_util_pdf_form=>check( val  = form( )
                                             data = <sample> ).
    ENDIF.

    " the ticks of the rows stay while the rows are the same ones
    lt_old = mt_list.
    CLEAR mt_list.
    CLEAR mv_unknown_all.
    LOOP AT mt_element ASSIGNING <element>.
      lv_index = sy-tabix.
      CLEAR ls_row.
      ls_row-title = <element>-name.
      ls_row-highlight = `None`.
      ls_row-state = `None`.
      IF sy-tabix = mv_selected.
        ls_row-highlight = `Information`.
        ls_row-selected = abap_true.
      ENDIF.

      CASE <element>-type.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-text.
          ls_row-icon = `sap-icon://text`.
          ls_row-info = <element>-text.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-table.
          ls_row-icon = `sap-icon://table-view`.
          ls_row-info = |{ lines( <element>-t_column ) } columns from { <element>-source }|.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-line.
          ls_row-icon = `sap-icon://less`.
          ls_row-info = `Line`.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-rect.
          ls_row-icon = `sap-icon://border`.
          ls_row-info = |Box { <element>-w } x { <element>-h } mm|.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-image.
          ls_row-icon = `sap-icon://picture`.
          IF <element>-image IS NOT INITIAL.
            ls_row-info = |Image, { xstrlen( <element>-image ) } bytes|.
          ELSEIF <element>-source IS NOT INITIAL.
            ls_row-info = |Image from { <element>-source }|.
          ELSE.
            ls_row-info = `Image - none yet`.
          ENDIF.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-barcode.
          ls_row-icon = `sap-icon://bar-code`.
          DATA temp617 TYPE string.
          IF <element>-symbology IS INITIAL.
            temp617 = `Barcode`.
          ELSE.
            temp617 = <element>-symbology.
          ENDIF.
          ls_row-info = |{ temp617 } { <element>-text }|.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-repeat.
          ls_row-icon = `sap-icon://list`.
          ls_row-info = |Block per row of { <element>-source }|.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-spacer.
          ls_row-icon = `sap-icon://resize-vertical`.
          ls_row-info = |Space { <element>-h } mm|.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-page_break.
          ls_row-icon = `sap-icon://paging`.
          ls_row-info = `Page break`.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-html.
          " what it says, without its tags
          ls_row-icon = `sap-icon://source-code`.
          ls_row-info = html_info( <element>-text ).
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
      IF <element>-block IS NOT INITIAL.
        ls_row-info = |{ ls_row-info } - in block { <element>-block }|.
      ENDIF.
      IF <element>-condition IS NOT INITIAL.
        ls_row-info = |{ ls_row-info } - if { <element>-condition }|.
      ENDIF.

      " what the element names and the class does not have
      lt_unknown = unknown_of( lv_index ).
      IF lt_unknown IS NOT INITIAL.
        ls_row-state = `Warning`.
        ls_row-warn = abap_true.
        ls_row-status = concat_lines_of( table = lt_unknown
                                         sep   = `, ` ).
      ENDIF.
      DATA temp9 TYPE xsdboolean.
      temp9 = boolc( <element>-block IS NOT INITIAL ).
      ls_row-indent = temp9.
      ls_row-eye = `sap-icon://show`.
      ls_row-eye_tip = `Hide: keep the element, but do not print it`.
      IF <element>-hidden = abap_true.
        ls_row-eye = `sap-icon://hide`.
        ls_row-eye_tip = `Hidden: not printed - click to show it again`.
        ls_row-info = |{ ls_row-info } (hidden)|.
      ENDIF.
      IF mv_multi = abap_true AND lines( lt_old ) = lines( mt_element ).
        FIELD-SYMBOLS <temp618> LIKE LINE OF lt_old.
        DATA temp619 LIKE sy-tabix.
        temp619 = sy-tabix.
        READ TABLE lt_old INDEX lv_index ASSIGNING <temp618>.
        sy-tabix = temp619.
        IF sy-subrc <> 0.
          ASSERT 1 = 0.
        ENDIF.
        ls_row-mark = <temp618>-mark.
      ENDIF.
      INSERT ls_row INTO TABLE mt_list.
    ENDLOOP.
    DATA temp10 TYPE xsdboolean.
    temp10 = boolc( mt_clip IS NOT INITIAL ).
    mv_can_paste = temp10.
    mv_paste_text = |Paste the copied elements ({ lines( mt_clip ) })|.
    " what the whole form names, its header and footer too - each once
    LOOP AT mt_unknown INTO ls_unknown.
      IF ls_unknown-name IS INITIAL.
        CONTINUE.
      ENDIF.
      lv_unknown = to_upper( ls_unknown-name ).
      IF ls_unknown-part = zabaputil_cl_util_pdf_form=>cs_part-text OR ls_unknown-part = zabaputil_cl_util_pdf_form=>cs_part-header
          OR ls_unknown-part = zabaputil_cl_util_pdf_form=>cs_part-footer.
        lv_unknown = |\{{ lv_unknown }\}|.
      ENDIF.
      IF mv_unknown_all NS | { lv_unknown }|.
        mv_unknown_all = |{ mv_unknown_all } { lv_unknown }|.
      ENDIF.
    ENDLOOP.
    IF mv_unknown_all IS NOT INITIAL.
      mv_unknown_all = |The form names what the class does not declare:{ mv_unknown_all }. It prints as it is written.|.
    ENDIF.

    edit_load( ).
    design_load( ).
    problems( ).

    " the header and the footer, as the row above the list says them
    mv_head_info = |{ ms_head-header }{ ms_head-header_left }{ ms_head-header_center }{ ms_head-header_right }|.
    IF mv_head_info IS INITIAL.
      mv_head_info = `no header`.
    ENDIF.
    lv_footer = |{ ms_head-footer }{ ms_head-footer_left }{ ms_head-footer_center }{ ms_head-footer_right }|.
    IF lv_footer IS INITIAL.
      lv_footer = `no footer`.
    ENDIF.
    mv_head_info = |{ mv_head_info } / { lv_footer }|.

    " a printout is work: it is made when there is another form to print,
    " another class or other values - not for a selection or a tab
    IF mv_print_force = abap_true OR mv_pdf IS INITIAL OR mv_definition <> mv_printed_def
        OR undo_form( ) <> ms_undo_now-form OR mv_stale = abap_true.
      IF ms_head-absolute = abap_true AND mv_show_pdf = abap_false.
        " the canvas is on screen, and a drag there needs no file: the
        " printout is made when somebody looks at it or downloads it
        mv_stale = abap_true.
      ELSE.
        preview( lr_data ).
        mv_printed_def = mv_definition.
        mv_print_force = abap_false.
        mv_stale = abap_false.
      ENDIF.
    ENDIF.

  ENDMETHOD.

  METHOD preview.

    FIELD-SYMBOLS <data> TYPE any.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_file TYPE xstring.
    DATA lx_render TYPE REF TO zabaputil_cx_util_pdf_error.

    " the printout of the form as it is: with sample values for the fields
    " of its class, or without data, so that the placeholders show. A form
    " that does not print - a colour that is none - keeps the last printout
    " on screen
    TRY.
        ls_form = form( ).
        IF data IS BOUND.
          ASSIGN data->* TO <data>.
          lv_file = zabaputil_cl_util_pdf_form=>render( val  = ls_form
                                               data = <data> ).
        ELSE.
          lv_file = zabaputil_cl_util_pdf_form=>render( ls_form ).
        ENDIF.
        mv_pdf = `data:application/pdf;base64,` && zabaputil_cl_util_pdf_context=>conv_encode_x_base64( lv_file ).
        " base64 has no character that would end the attribute
        mv_preview = |<iframe title="Preview" style="width:100%;height:100%;border:none" src="{ mv_pdf }"></iframe>|.
      CATCH zabaputil_cx_util_pdf_error INTO lx_render.
        client->message_toast_display( lx_render->get_text( ) ).
    ENDTRY.

  ENDMETHOD.

  METHOD field_list.

    DATA ls_field TYPE ty_s_field.

    FIELD-SYMBOLS <data> TYPE any.
    DATA lt_field TYPE zabaputil_cl_util_pdf_form=>ty_t_field.
    FIELD-SYMBOLS <field> LIKE LINE OF lt_field.

    CLEAR mt_field.
    CLEAR mt_value.
    lt_field = zabaputil_cl_util_pdf_source=>fields( mv_definition ).
    IF data IS BOUND.
      ASSIGN data->* TO <data>.
    ENDIF.

    LOOP AT lt_field ASSIGNING <field>.
      CLEAR ls_field.
      ls_field-path = <field>-path.
      ls_field-kind = <field>-kind.
      ls_field-parent = <field>-parent.
      CASE <field>-kind.
        WHEN zabaputil_cl_util_pdf_form=>cs_field_kind-table.
          ls_field-icon = `sap-icon://table-view`.
          ls_field-info = `Table`.
        WHEN zabaputil_cl_util_pdf_form=>cs_field_kind-column.
          ls_field-icon = `sap-icon://table-column`.
          ls_field-info = |Column of { <field>-parent }|.
        WHEN OTHERS.
          ls_field-icon = `sap-icon://tag`.
          ls_field-info = |\{{ <field>-path }\}|.
          " what the canvas shows in the place of the placeholder - without
          " sample data the placeholder itself
          IF <data> IS ASSIGNED.
            DATA temp620 TYPE /z2ui5/cl_cci_pdf_designer=>ty_s_value.
            CLEAR temp620.
            temp620-path = <field>-path.
            temp620-value = zabaputil_cl_util_pdf_form=>resolve( val = ls_field-info data = <data> ).
            INSERT temp620 INTO TABLE mt_value.
          ENDIF.
      ENDCASE.
      INSERT ls_field INTO TABLE mt_field.
    ENDLOOP.

  ENDMETHOD.

  METHOD field_use.

    DATA ls_column TYPE zabaputil_cl_util_pdf_form=>ty_s_column.
    DATA ls_field LIKE LINE OF mt_field.
    DATA lv_type TYPE string.
    FIELD-SYMBOLS <element> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    FIELD-SYMBOLS <column> LIKE LINE OF mt_field.

    IF val < 1 OR val > lines( mt_field ).
      RETURN.
    ENDIF.
    FIELD-SYMBOLS <temp621> LIKE LINE OF mt_field.
    DATA temp622 LIKE sy-tabix.
    temp622 = sy-tabix.
    READ TABLE mt_field INDEX val ASSIGNING <temp621>.
    sy-tabix = temp622.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_field = <temp621>.

    " the selected element, when there is one
    lv_type = ``.
    IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
      READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
      lv_type = <element>-type.
    ENDIF.

    CASE ls_field-kind.

      WHEN zabaputil_cl_util_pdf_form=>cs_field_kind-value.
        IF lv_type <> zabaputil_cl_util_pdf_form=>cs_type-text AND lv_type <> zabaputil_cl_util_pdf_form=>cs_type-barcode
            AND lv_type <> zabaputil_cl_util_pdf_form=>cs_type-html.
          client->message_toast_display( `Select a text to put the field into` ).
          RETURN.
        ENDIF.
        " with the format it is printed in, for the user who prints
        DATA temp11 TYPE xsdboolean.
        temp11 = boolc( lv_type = zabaputil_cl_util_pdf_form=>cs_type-barcode ).
        <element>-text = <element>-text && placeholder(
                             path  = ls_field-path
                             plain = temp11 ).

      WHEN zabaputil_cl_util_pdf_form=>cs_field_kind-table.
        " the rows of a selected REPEAT element
        IF lv_type = zabaputil_cl_util_pdf_form=>cs_type-repeat.
          <element>-source = ls_field-path.
          RETURN.
        ENDIF.
        " into the selected table, or into a new one behind the selection
        IF lv_type <> zabaputil_cl_util_pdf_form=>cs_type-table.
          element_add( zabaputil_cl_util_pdf_form=>cs_type-table ).
          READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
        ENDIF.
        <element>-source = ls_field-path.
        CLEAR <element>-t_column.
        LOOP AT mt_field ASSIGNING <column>
             WHERE kind = zabaputil_cl_util_pdf_form=>cs_field_kind-column AND parent = ls_field-path.
          ls_column-name = <column>-path.
          ls_column-title = <column>-path.
          ls_column-width = 0.
          ls_column-align = `L`.
          INSERT ls_column INTO TABLE <element>-t_column.
        ENDLOOP.

      WHEN zabaputil_cl_util_pdf_form=>cs_field_kind-column.
        IF lv_type <> zabaputil_cl_util_pdf_form=>cs_type-table.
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
    FIELD-SYMBOLS <element> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.

    IF mv_selected < 1 OR mv_selected > lines( mt_element ).
      RETURN.
    ENDIF.

    " only what differs from what was put on screen: the canvas may have
    " moved the element since, and a field nobody typed into would put it back
    READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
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
    IF ms_edit-family <> ms_edit_sent-family OR ms_edit-bold <> ms_edit_sent-bold OR ms_edit-italic <> ms_edit_sent-italic.
      <element>-font = font_of( family = ms_edit-family
                                bold   = ms_edit-bold
                                italic = ms_edit-italic ).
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
    IF ms_edit-condition <> ms_edit_sent-condition.
      <element>-condition = condense( ms_edit-condition ).
    ENDIF.
    IF ms_edit-block <> ms_edit_sent-block.
      <element>-block = condense( ms_edit-block ).
    ENDIF.
    IF ms_edit-markup <> ms_edit_sent-markup.
      <element>-markup = ms_edit-markup.
    ENDIF.
    IF ms_edit-angle <> ms_edit_sent-angle.
      <element>-angle = ms_edit-angle.
    ENDIF.
    IF ms_edit-opacity <> ms_edit_sent-opacity.
      <element>-opacity = ms_edit-opacity.
    ENDIF.
    IF ms_edit-radius <> ms_edit_sent-radius.
      <element>-radius = ms_edit-radius.
    ENDIF.
    IF ms_edit-bookmark <> ms_edit_sent-bookmark.
      <element>-bookmark = ms_edit-bookmark.
    ENDIF.
    IF ms_edit-symbology <> ms_edit_sent-symbology.
      " Code 128 is the default, which the form leaves out
      DATA temp623 TYPE zabaputil_cl_util_pdf_form=>ty_s_element-symbology.
      IF ms_edit-symbology <> `CODE128`.
        temp623 = ms_edit-symbology.
      ELSE.
        CLEAR temp623.
      ENDIF.
      <element>-symbology = temp623.
    ENDIF.
    IF ms_edit-sum <> ms_edit_sent-sum.
      <element>-options-t_sum = text_names( ms_edit-sum ).
    ENDIF.
    IF ms_edit-total_text <> ms_edit_sent-total_text.
      <element>-options-total_text = ms_edit-total_text.
    ENDIF.
    IF ms_edit-group <> ms_edit_sent-group.
      <element>-options-group = to_upper( condense( ms_edit-group ) ).
    ENDIF.
    IF ms_edit-carry <> ms_edit_sent-carry.
      <element>-options-carry = ms_edit-carry.
    ENDIF.
    IF ms_edit-rtl <> ms_edit_sent-rtl.
      <element>-options-rtl = ms_edit-rtl.
    ENDIF.
    IF ms_edit-zebra <> ms_edit_sent-zebra.
      <element>-options-zebra = ms_edit-zebra.
    ENDIF.
    IF ms_edit-border <> ms_edit_sent-border.
      " the grid is the default, which the form leaves out
      DATA temp624 TYPE zabaputil_cl_util_pdf_layout=>ty_s_table_options-border.
      IF ms_edit-border <> `GRID`.
        temp624 = ms_edit-border.
      ELSE.
        CLEAR temp624.
      ENDIF.
      <element>-options-border = temp624.
    ENDIF.
    IF ms_edit-header_fill <> ms_edit_sent-header_fill.
      <element>-options-header_fill = ms_edit-header_fill.
    ENDIF.
    IF mt_column <> mt_column_sent.
      <element>-t_column = mt_column.
    ENDIF.

  ENDMETHOD.

  METHOD design_load.

    DATA ls_row TYPE ty_s_design.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.
    FIELD-SYMBOLS <column> LIKE LINE OF <element>-t_column.
    DATA lv_title TYPE string.
    DATA lv_mime TYPE string.

    CLEAR mt_design.
    mv_canvas_row = -1.
    IF ms_head-absolute = abap_true.
      " what is hidden is not on the canvas: it is not given it, and
      " design_store keeps it
      LOOP AT mt_element ASSIGNING <element> WHERE hidden = abap_false.
        CLEAR ls_row.
        " the row of the element: how it is found again when it comes back
        ls_row-id = |{ sy-tabix }|.
        ls_row-type = <element>-type.
        ls_row-name = <element>-name.
        " the canvas has no HTML: it shows what the text says in the box of
        " the element, to be moved and sized there - design_store keeps the HTML
        DATA lv_html TYPE abap_bool.
        DATA temp12 TYPE xsdboolean.
        temp12 = boolc( <element>-type = zabaputil_cl_util_pdf_form=>cs_type-html ).
        lv_html = temp12.
        IF lv_html = abap_true.
          ls_row-type = zabaputil_cl_util_pdf_form=>cs_type-text.
        ENDIF.
        ls_row-every_page = <element>-every_page.
        ls_row-x = <element>-x.
        ls_row-y = <element>-y.
        ls_row-w = <element>-w.
        ls_row-h = <element>-h.
        ls_row-text = <element>-text.
        IF lv_html = abap_true.
          ls_row-text = zabaputil_cl_util_pdf_html=>plain_text( <element>-text ).
        ENDIF.
        ls_row-font = <element>-font.
        ls_row-size = <element>-size.
        ls_row-color = <element>-color.
        ls_row-align = <element>-align.
        ls_row-fill = <element>-fill.
        ls_row-source = <element>-source.
        ls_row-symbology = <element>-symbology.
        ls_row-angle = <element>-angle.
        ls_row-opacity = <element>-opacity.
        ls_row-radius = <element>-radius.
        ls_row-block = <element>-block.
        LOOP AT <element>-t_column ASSIGNING <column>.
          IF ls_row-columns IS NOT INITIAL.
            ls_row-columns = ls_row-columns && |\n|.
          ENDIF.
          " a title cannot hold the two characters the row is written with
          lv_title = translate( val  = <column>-title
                                      from = |\|\n|
                                      to   = `  ` ).
          ls_row-columns = ls_row-columns && |{ <column>-name }\|{ lv_title }\|{ <column>-width }\|{ <column>-align }|.
        ENDLOOP.
        " the canvas draws an image from a data URI
        IF <element>-image IS NOT INITIAL.
          lv_mime = `image/png`.
          IF xstrlen( <element>-image ) >= 2 AND <element>-image(2) = 'FFD8'.
            lv_mime = `image/jpeg`.
          ENDIF.
          ls_row-image = |data:{ lv_mime };base64,{ zabaputil_cl_util_pdf_context=>conv_encode_x_base64( <element>-image ) }|.
        ENDIF.
        INSERT ls_row INTO TABLE mt_design.
        " the canvas shows the selected element as the list does
        IF ls_row-id = |{ mv_selected }|.
          mv_canvas_row = lines( mt_design ) - 1.
        ENDIF.
      ENDLOOP.
    ENDIF.
    mt_design_sent = mt_design.

  ENDMETHOD.

  METHOD design_store.

    DATA lt_element  TYPE zabaputil_cl_util_pdf_form=>ty_t_element.
    DATA ls_element  TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA lv_index    TYPE i.
    DATA lv_selected TYPE i.
    DATA lt_from     TYPE ty_t_index.
    DATA lv_from     TYPE i.
    DATA lv_at       TYPE i.
    DATA lv_id       TYPE string.
    FIELD-SYMBOLS <row> LIKE LINE OF mt_design.

    " the rows are the canvas's while it is on screen, and they are news
    " only when they differ from the rows it was given
    IF ms_head-absolute = abap_false OR mv_show_pdf = abap_true OR mt_design = mt_design_sent.
      RETURN.
    ENDIF.

    LOOP AT mt_design ASSIGNING <row>.
      " a row that names an element is that element with what was drawn of
      " it - its image, which the canvas never had, stays. One without is new
      CLEAR ls_element.
      lv_index = 0.
      IF <row>-id IS NOT INITIAL AND <row>-id CO `0123456789`.
        lv_index = <row>-id.
      ENDIF.
      IF lv_index >= 1 AND lv_index <= lines( mt_element ).
        FIELD-SYMBOLS <temp625> LIKE LINE OF mt_element.
        DATA temp626 LIKE sy-tabix.
        temp626 = sy-tabix.
        READ TABLE mt_element INDEX lv_index ASSIGNING <temp625>.
        sy-tabix = temp626.
        IF sy-subrc <> 0.
          ASSERT 1 = 0.
        ENDIF.
        ls_element = <temp625>.
        IF lv_index = mv_selected.
          lv_selected = lines( lt_element ) + 1.
        ENDIF.
      ELSE.
        lv_index = 0.
      ENDIF.
      " an HTML text was a text on the canvas: its place and its size are
      " news, what it says there is not - the HTML stays
      DATA lv_html TYPE abap_bool.
      DATA temp13 TYPE xsdboolean.
      temp13 = boolc( lv_index > 0 AND ls_element-type = zabaputil_cl_util_pdf_form=>cs_type-html
AND <row>-type = zabaputil_cl_util_pdf_form=>cs_type-text ).
      lv_html = temp13.
      IF lv_html = abap_false.
        ls_element-type = <row>-type.
        ls_element-text = <row>-text.
      ENDIF.
      ls_element-name = <row>-name.
      ls_element-every_page = <row>-every_page.
      ls_element-x = <row>-x.
      ls_element-y = <row>-y.
      ls_element-w = <row>-w.
      ls_element-h = <row>-h.
      ls_element-font = <row>-font.
      ls_element-size = <row>-size.
      ls_element-color = <row>-color.
      ls_element-align = <row>-align.
      ls_element-fill = <row>-fill.
      ls_element-source = <row>-source.
      ls_element-symbology = <row>-symbology.
      ls_element-angle = <row>-angle.
      ls_element-opacity = <row>-opacity.
      ls_element-radius = <row>-radius.
      ls_element-block = <row>-block.
      ls_element-t_column = design_columns( val = <row>-columns
                                            old = ls_element-t_column ).
      " an image the canvas was given or the user put on it
      IF <row>-image CS `;base64,`.
        ls_element-image = zabaputil_cl_util_pdf_context=>conv_decode_x_base64(
                               substring_after( val = <row>-image
                                                sub = `;base64,` ) ).
      ENDIF.
      INSERT ls_element INTO TABLE lt_element.
      INSERT lv_index INTO TABLE lt_from.
    ENDLOOP.

    " a hidden element was not on the canvas, so no row of it is missing:
    " it stays, before the first element that stood behind it
    LOOP AT mt_element INTO ls_element WHERE hidden = abap_true.
      lv_index = sy-tabix.
      lv_id = |{ lv_index }|.
      DATA temp627 LIKE sy-subrc.
      DATA temp628 LIKE sy-tabix.
      temp628 = sy-tabix.
      READ TABLE mt_design_sent WITH KEY id = lv_id TRANSPORTING NO FIELDS.
      temp627 = sy-subrc.
      sy-tabix = temp628.
      IF temp627 = 0.
        CONTINUE.
      ENDIF.
      lv_at = lines( lt_element ) + 1.
      LOOP AT lt_from INTO lv_from.
        IF lv_from > lv_index.
          lv_at = sy-tabix.
          EXIT.
        ENDIF.
      ENDLOOP.
      INSERT ls_element INTO lt_element INDEX lv_at.
      INSERT lv_index INTO lt_from INDEX lv_at.
      IF lv_index = mv_selected.
        lv_selected = lv_at.
      ELSEIF lv_selected >= lv_at.
        lv_selected = lv_selected + 1.
      ENDIF.
    ENDLOOP.

    " the properties on screen stay as they are: what was typed into them
    " is taken over next, for the element the selection followed
    mt_element = lt_element.
    mv_selected = lv_selected.
    result = abap_true.

  ENDMETHOD.

  METHOD design_columns.

    DATA ls_column TYPE zabaputil_cl_util_pdf_form=>ty_s_column.
    DATA ls_old    TYPE zabaputil_cl_util_pdf_form=>ty_s_column.
    DATA lv_index  TYPE i.
    DATA lv_width  TYPE string.

    TYPES temp1 TYPE STANDARD TABLE OF string WITH DEFAULT KEY.
DATA lt_line TYPE temp1.
    SPLIT val AT |\n| INTO TABLE lt_line.
    DATA lv_line LIKE LINE OF lt_line.
    LOOP AT lt_line INTO lv_line.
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
      " what the row does not carry - the barcode of a column - stays as it
      " was, for a column at the same place of the same field
      lv_index = lines( result ) + 1.
      READ TABLE old INDEX lv_index INTO ls_old.
      IF sy-subrc = 0 AND ls_old-name = ls_column-name.
        ls_column-symbology = ls_old-symbology.
        ls_column-height = ls_old-height.
      ENDIF.
      INSERT ls_column INTO TABLE result.
    ENDLOOP.

  ENDMETHOD.

  METHOD edit_load.
    FIELD-SYMBOLS <field> LIKE LINE OF mt_field.
    FIELD-SYMBOLS <block> LIKE LINE OF mt_element.
    FIELD-SYMBOLS <element> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA lo_image TYPE REF TO zabaputil_cl_util_pdf_image.
    DATA lx_image TYPE REF TO zabaputil_cx_util_pdf_error.
    DATA lt_unknown TYPE string_table.
    DATA lv_absolute LIKE ms_head-absolute.
    DATA lv_fixed TYPE abap_bool.
    DATA lv_choice TYPE abap_bool.

    CLEAR ms_edit.
    CLEAR ms_show.
    CLEAR mv_unknown.
    CLEAR mt_column.
    CLEAR ms_edit_sent.
    CLEAR mt_column_sent.
    CLEAR mt_insert.
    CLEAR mt_choice_cond.
    CLEAR mt_choice_block.
    IF mv_selected < 1 OR mv_selected > lines( mt_element ).
      ms_show-empty = abap_true.
      RETURN.
    ENDIF.

    READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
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
    font_parts( EXPORTING val    = <element>-font
                IMPORTING family = ms_edit-family
                          bold   = ms_edit-bold
                          italic = ms_edit-italic ).
    ms_edit-size = <element>-size.
    ms_edit-color = <element>-color.
    ms_edit-align = <element>-align.
    IF ms_edit-align IS INITIAL.
      " left is what a text without one is: the switch shows it
      ms_edit-align = `L`.
    ENDIF.
    ms_edit-fill = <element>-fill.
    ms_edit-source = <element>-source.
    ms_edit-condition = <element>-condition.
    ms_edit-block = <element>-block.
    ms_edit-markup = <element>-markup.
    ms_edit-angle = <element>-angle.
    ms_edit-opacity = <element>-opacity.
    ms_edit-radius = <element>-radius.
    ms_edit-bookmark = <element>-bookmark.
    ms_edit-symbology = <element>-symbology.
    IF ms_edit-symbology IS INITIAL.
      ms_edit-symbology = `CODE128`.
    ENDIF.
    ms_edit-sum = names_text( <element>-options-t_sum ).
    ms_edit-total_text = <element>-options-total_text.
    ms_edit-group = <element>-options-group.
    ms_edit-carry = <element>-options-carry.
    ms_edit-rtl = <element>-options-rtl.
    ms_edit-zebra = <element>-options-zebra.
    ms_edit-border = <element>-options-border.
    IF ms_edit-border IS INITIAL.
      ms_edit-border = `GRID`.
    ENDIF.
    ms_edit-header_fill = <element>-options-header_fill.
    mt_column = <element>-t_column.

    " an image says what it is: its file, or the field it comes from
    IF <element>-type = zabaputil_cl_util_pdf_form=>cs_type-image.
      ms_edit-image_info = `No image yet: upload one, or name a field of the class that holds its bytes.`.
      IF <element>-image IS NOT INITIAL.
        TRY.
            CREATE OBJECT lo_image EXPORTING content = <element>-image resource = `Im1`.
            ms_edit-image_info = |{ lo_image->format( ) }, { lo_image->width( ) } x { lo_image->height( ) } pixels, | &&
                                 |{ xstrlen( <element>-image ) } bytes in the form|.
          CATCH zabaputil_cx_util_pdf_error INTO lx_image.
            ms_edit-image_info = lx_image->get_text( ).
        ENDTRY.
      ELSEIF <element>-source IS NOT INITIAL.
        ms_edit-image_info = |The bytes of { <element>-source } - the form carries none|.
      ENDIF.
    ENDIF.
    ms_edit_sent = ms_edit.
    mt_column_sent = mt_column.

    " what it names and the class does not declare
    lt_unknown = unknown_of( mv_selected ).
    IF lt_unknown IS NOT INITIAL.
      ms_show-unknown = abap_true.
      mv_unknown = |{ concat_lines_of( table = lt_unknown
                                       sep   = `, ` ) }: not in the class, printed as written|.
    ENDIF.

    " a box is always at its position; a text or a line may be, and in an
    " absolute form everything is
    lv_absolute = ms_head-absolute.
    DATA temp14 TYPE xsdboolean.
    temp14 = boolc( <element>-fixed = abap_true OR lv_absolute = abap_true OR <element>-type = zabaputil_cl_util_pdf_form=>cs_type-rect ).
    lv_fixed = temp14.
    DATA temp15 TYPE xsdboolean.
    temp15 = boolc( lv_absolute = abap_false ).
    lv_choice = temp15.

    ms_show-element = abap_true.
    " what may depend on the data, and what may be repeated
    DATA temp16 TYPE xsdboolean.
    temp16 = boolc( <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-page_break ).
    ms_show-condition = temp16.
    DATA temp17 TYPE xsdboolean.
    temp17 = boolc( <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-repeat AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-page_break ).
    ms_show-block = temp17.
    CASE <element>-type.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-text.
        ms_show-text = abap_true.
        ms_show-align = abap_true.
        ms_show-font = abap_true.
        ms_show-markup = abap_true.
        ms_show-bookmark = abap_true.
        ms_show-fixed = lv_choice.
        ms_show-position = lv_fixed.
        ms_show-width = lv_fixed.
        " the height: what a text of an absolute form is drawn in, and pushes
        ms_show-height = lv_absolute.
        ms_show-rotate = lv_fixed.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-barcode.
        " the size is that of the text below the bars
        ms_show-barcode = abap_true.
        ms_show-font = abap_true.
        ms_show-fixed = lv_choice.
        ms_show-position = lv_fixed.
        ms_show-width = abap_true.
        ms_show-height = abap_true.
        ms_show-rotate = lv_fixed.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-image.
        ms_show-image = abap_true.
        DATA temp18 TYPE xsdboolean.
        temp18 = boolc( <element>-image IS NOT INITIAL ).
        ms_show-bytes = temp18.
        ms_show-fixed = lv_choice.
        ms_show-position = lv_fixed.
        ms_show-width = abap_true.
        ms_show-height = abap_true.
        ms_show-rotate = lv_fixed.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-table.
        ms_show-font = abap_true.
        ms_show-table = abap_true.
        ms_show-rows = abap_true.
        ms_show-rtl = abap_true.
        ms_show-position = lv_absolute.
        ms_show-width = lv_absolute.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-html.
        " in the flow, or on a canvas from its place on between its edges -
        " as long as it is, like a table
        ms_show-html = abap_true.
        ms_show-font = abap_true.
        ms_show-align = abap_true.
        ms_show-rtl = abap_true.
        ms_show-position = lv_absolute.
        ms_show-width = lv_absolute.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-repeat.
        " in an absolute form a block is h mm high, from y on
        ms_show-rows = abap_true.
        ms_show-position = lv_absolute.
        ms_show-width = lv_absolute.
        ms_show-height = lv_absolute.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-line.
        ms_show-fixed = lv_choice.
        ms_show-position = lv_fixed.
        ms_show-width = lv_fixed.
        ms_show-height = lv_fixed.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-rect.
        ms_show-position = abap_true.
        ms_show-width = abap_true.
        ms_show-height = abap_true.
        ms_show-fill = abap_true.
        ms_show-rotate = abap_true.
        ms_show-radius = abap_true.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-spacer.
        ms_show-height = abap_true.
    ENDCASE.

    " what has a colour of its own - an image, a block and a space have none
    CASE <element>-type.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-text OR zabaputil_cl_util_pdf_form=>cs_type-barcode
          OR zabaputil_cl_util_pdf_form=>cs_type-table OR zabaputil_cl_util_pdf_form=>cs_type-line
          OR zabaputil_cl_util_pdf_form=>cs_type-rect OR zabaputil_cl_util_pdf_form=>cs_type-html.
        ms_show-color = abap_true.
    ENDCASE.
    " the fields a text can name, and the placeholders the class could be
    " given an attribute for
    IF ms_show-text = abap_true OR ms_show-barcode = abap_true OR ms_show-html = abap_true.
      insert_list( ).
      DATA temp19 TYPE xsdboolean.
      temp19 = boolc( mt_insert IS NOT INITIAL ).
      ms_show-insert = temp19.
    ENDIF.
    DATA temp20 TYPE xsdboolean.
    temp20 = boolc( declare_names( ) IS NOT INITIAL ).
    ms_show-declare = temp20.
    DATA temp21 TYPE xsdboolean.
    temp21 = boolc( ( ms_show-text = abap_true OR ms_show-html = abap_true ) AND ms_show-insert = abap_true
AND ( mv_field_format = `amount` OR mv_field_format = `quantity` ) ).
    ms_show-ref = temp21.

    " what a condition can name - a value that is filled, a table that has
    " rows - and the blocks an element can be one of
    LOOP AT mt_field ASSIGNING <field>
         WHERE kind = zabaputil_cl_util_pdf_form=>cs_field_kind-value OR kind = zabaputil_cl_util_pdf_form=>cs_field_kind-table.
      INSERT <field> INTO TABLE mt_choice_cond.
    ENDLOOP.
    LOOP AT mt_element ASSIGNING <block> WHERE type = zabaputil_cl_util_pdf_form=>cs_type-repeat AND name IS NOT INITIAL.
      DATA temp629 TYPE /z2ui5/cl_pdf_editor=>ty_s_field.
      CLEAR temp629.
      temp629-path = <block>-name.
      INSERT temp629 INTO TABLE mt_choice_block.
    ENDLOOP.

    " the groups that have something to show
    DATA temp22 TYPE xsdboolean.
    temp22 = boolc( ms_show-color = abap_true OR ms_show-font = abap_true OR ms_show-fill = abap_true
OR ms_show-align = abap_true OR ms_show-markup = abap_true OR ms_show-radius = abap_true
OR ms_show-rtl = abap_true ).
    ms_show-look = temp22.
    DATA temp23 TYPE xsdboolean.
    temp23 = boolc( ms_show-fixed = abap_true OR ms_show-position = abap_true OR ms_show-width = abap_true
OR ms_show-height = abap_true OR ms_show-rotate = abap_true ).
    ms_show-place = temp23.
    DATA temp24 TYPE xsdboolean.
    temp24 = boolc( ms_show-condition = abap_true OR ms_show-block = abap_true OR ms_show-bookmark = abap_true ).
    ms_show-more = temp24.

  ENDMETHOD.

  METHOD element_add.

    DATA ls_element TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_field LIKE LINE OF mt_field.

    ls_element-type = type.
    CASE type.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-text.
        ls_element-text = `Text`.
        ls_element-font = `Helvetica`.
        ls_element-size = 10.
        ls_element-align = `L`.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-table.
        ls_element-source = `T_ITEMS`.
        ls_element-font = `Helvetica`.
        ls_element-size = 9.
        DATA temp630 TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
        CLEAR temp630.
        DATA temp631 LIKE LINE OF temp630.
        temp631-name = `POS`.
        temp631-title = `Pos`.
        temp631-width = 15.
        temp631-align = `R`.
        INSERT temp631 INTO TABLE temp630.
        temp631-name = `TEXT`.
        temp631-title = `Text`.
        temp631-width = 0.
        temp631-align = `L`.
        INSERT temp631 INTO TABLE temp630.
        ls_element-t_column = temp630.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-rect.
        ls_element-fixed = abap_true.
        ls_element-x = 20.
        ls_element-y = 20.
        ls_element-w = 60.
        ls_element-h = 25.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-spacer.
        ls_element-h = 5.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-image.
        ls_element-name = `Image`.
        ls_element-w = 40.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-barcode.
        " the first field of the class, or a number
        ls_element-name = `Barcode`.
        ls_element-text = `4711`.
        LOOP AT mt_field INTO ls_field WHERE kind = zabaputil_cl_util_pdf_form=>cs_field_kind-value.
          ls_element-text = |\{{ ls_field-path }\}|.
          EXIT.
        ENDLOOP.
        ls_element-font = `Helvetica`.
        ls_element-size = 8.
        ls_element-h = 15.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-html.
        ls_element-name = `HTML`.
        ls_element-text = |<h2>Heading</h2>\n<p>A paragraph with a <b>bold</b> and an <i>italic</i> word.</p>\n| &&
                          |<ul>\n<li>one</li>\n<li>two</li>\n</ul>|.
        ls_element-font = `Helvetica`.
        ls_element-size = 10.
        ls_element-align = `L`.
      WHEN zabaputil_cl_util_pdf_form=>cs_type-repeat.
        " a block per row of the first table of the class: the elements
        " that name it in their block are printed once per row
        ls_element-name = `Block`.
        ls_element-source = `T_ITEMS`.
        LOOP AT mt_field INTO ls_field WHERE kind = zabaputil_cl_util_pdf_form=>cs_field_kind-table.
          ls_element-source = ls_field-path.
          EXIT.
        ENDLOOP.
        ls_element-h = 10.
    ENDCASE.

    " on a canvas an element needs a place and a size to be seen: at the
    " top left of the page, to be dragged from there
    IF ms_head-absolute = abap_true.
      ls_element-x = ms_head-margin_left.
      ls_element-y = ms_head-margin_top.
      CASE type.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-text.
          ls_element-w = 80.
          ls_element-h = 6.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-table.
          ls_element-h = 20.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-html.
          ls_element-w = 120.
          ls_element-h = 30.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-line.
          ls_element-w = 100.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-rect.
          ls_element-fixed = abap_false.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-image.
          ls_element-h = 40.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-barcode.
          ls_element-w = 50.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-repeat.
          ls_element-w = 170.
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
    pane_set( `ELEMENT` ).

  ENDMETHOD.

  METHOD element_move.

    DATA lv_target TYPE i.
    DATA ls_element LIKE LINE OF mt_element.
    lv_target = mv_selected + offset.
    IF mv_selected < 1 OR mv_selected > lines( mt_element ) OR lv_target < 1 OR lv_target > lines( mt_element ).
      RETURN.
    ENDIF.

    FIELD-SYMBOLS <temp632> LIKE LINE OF mt_element.
    DATA temp633 LIKE sy-tabix.
    temp633 = sy-tabix.
    READ TABLE mt_element INDEX mv_selected ASSIGNING <temp632>.
    sy-tabix = temp633.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_element = <temp632>.
    DELETE mt_element INDEX mv_selected.
    INSERT ls_element INTO mt_element INDEX lv_target.
    mv_selected = lv_target.

  ENDMETHOD.

  METHOD element_of.

    DATA lv_index TYPE i.

    result = mv_selected.
    IF arg IS NOT INITIAL AND arg CO `0123456789`.
      lv_index = arg.
      result = lv_index + 1.
    ENDIF.

  ENDMETHOD.

  METHOD element_delete.

    IF index < 1 OR index > lines( mt_element ).
      RETURN.
    ENDIF.

    " the selection stays with its element, or goes to the one that took
    " the place of the deleted one
    DELETE mt_element INDEX index.
    IF index < mv_selected.
      mv_selected = mv_selected - 1.
    ENDIF.
    IF mv_selected > lines( mt_element ).
      mv_selected = lines( mt_element ).
    ENDIF.

  ENDMETHOD.

  METHOD element_copy.

    DATA ls_element LIKE LINE OF mt_element.

    IF index < 1 OR index > lines( mt_element ).
      RETURN.
    ENDIF.

    FIELD-SYMBOLS <temp634> LIKE LINE OF mt_element.
    DATA temp635 LIKE sy-tabix.
    temp635 = sy-tabix.
    READ TABLE mt_element INDEX index ASSIGNING <temp634>.
    sy-tabix = temp635.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_element = <temp634>.
    IF ls_element-name IS NOT INITIAL.
      ls_element-name = |{ ls_element-name } copy|.
    ENDIF.
    " on a canvas a copy at the same place would hide what it was made of
    IF ms_head-absolute = abap_true.
      ls_element-x = ls_element-x + 5.
      ls_element-y = ls_element-y + 5.
    ENDIF.
    mv_selected = index + 1.
    INSERT ls_element INTO mt_element INDEX mv_selected.
    pane_set( `ELEMENT` ).

  ENDMETHOD.

  METHOD element_drop.

    DATA lv_target TYPE i.
    DATA ls_element LIKE LINE OF mt_element.
    DATA ls_block LIKE LINE OF mt_element.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.

    IF from < 1 OR from > lines( mt_element ) OR to < 1 OR to > lines( mt_element ) OR from = to.
      RETURN.
    ENDIF.

    " dropped onto a block: one of its elements from now on, right behind it
    lv_target = to.
    IF position = `On`.
      READ TABLE mt_element INDEX to INTO ls_block.
      READ TABLE mt_element INDEX from ASSIGNING <element>.
      IF ls_block-type = zabaputil_cl_util_pdf_form=>cs_type-repeat AND ls_block-name IS NOT INITIAL
          AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-repeat
          AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-page_break.
        <element>-block = ls_block-name.
      ENDIF.
      lv_target = to + 1.
    ENDIF.
    " where it stands once it is taken out of the list
    IF position = `After`.
      lv_target = to + 1.
    ENDIF.
    IF from < lv_target.
      lv_target = lv_target - 1.
    ENDIF.

    FIELD-SYMBOLS <temp636> LIKE LINE OF mt_element.
    DATA temp637 LIKE sy-tabix.
    temp637 = sy-tabix.
    READ TABLE mt_element INDEX from ASSIGNING <temp636>.
    sy-tabix = temp637.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_element = <temp636>.
    DELETE mt_element INDEX from.
    INSERT ls_element INTO mt_element INDEX lv_target.
    mv_selected = lv_target.

  ENDMETHOD.

  METHOD color_hex.

    DATA lv_text TYPE string.
    DATA lv_number TYPE i.
    DATA lv_byte TYPE x LENGTH 1.

    lv_text = to_upper( condense( val ) ).
    IF lv_text CS `(`.
      " rgb(r, g, b), as the colour picker says it
      lv_text = substring_after( val = lv_text
                                 sub = `(` ).
      lv_text = substring_before( val = lv_text
                                  sub = `)` ).
      TYPES temp2 TYPE STANDARD TABLE OF string WITH DEFAULT KEY.
DATA lt_part TYPE temp2.
      SPLIT lv_text AT `,` INTO TABLE lt_part.
      IF lines( lt_part ) < 3.
        RETURN.
      ENDIF.
      CLEAR lv_text.
      DATA lv_part LIKE LINE OF lt_part.
      LOOP AT lt_part INTO lv_part TO 3.
        TRY.
            lv_number = condense( lv_part ).
          CATCH cx_sy_conversion_error.
            RETURN.
        ENDTRY.
        IF lv_number < 0 OR lv_number > 255.
          RETURN.
        ENDIF.
        lv_byte = lv_number.
        lv_text = |{ lv_text }{ lv_byte }|.
      ENDLOOP.
    ELSE.
      REPLACE ALL OCCURRENCES OF `#` IN lv_text WITH ``.
    ENDIF.

    IF strlen( lv_text ) = 3.
      lv_text = |{ lv_text(1) }{ lv_text(1) }{ lv_text+1(1) }{ lv_text+1(1) }{ lv_text+2(1) }{ lv_text+2(1) }|.
    ENDIF.
    IF strlen( lv_text ) = 6 AND lv_text CO `0123456789ABCDEF`.
      result = lv_text.
    ENDIF.

  ENDMETHOD.

  METHOD color_set.

    DATA lv_color TYPE string.
    FIELD-SYMBOLS <element> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.

    IF mv_selected < 1 OR mv_selected > lines( mt_element ).
      RETURN.
    ENDIF.
    " no colour is one too - but not what the picker could not say
    lv_color = color_hex( val ).
    IF val IS NOT INITIAL AND lv_color IS INITIAL.
      RETURN.
    ENDIF.

    READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
    CASE field.
      WHEN `COLOR`.
        <element>-color = lv_color.
      WHEN `FILL`.
        <element>-fill = lv_color.
      WHEN `ZEBRA`.
        <element>-options-zebra = lv_color.
      WHEN `HEADER_FILL`.
        <element>-options-header_fill = lv_color.
    ENDCASE.

  ENDMETHOD.

  METHOD undo_form.

    " the name of the class is the definition's, which has a history of
    " its own in the code editor
    result = form( ).
    CLEAR result-data_class.

  ENDMETHOD.

  METHOD undo_bytes.

    FIELD-SYMBOLS <element> LIKE LINE OF val-t_element.

    result = xstrlen( val-fallback_font ) + xstrlen( val-background ) + xstrlen( val-background_first )
           + xstrlen( val-header_area-image ) + xstrlen( val-footer_area-image )
           + xstrlen( val-header_first-image ) + xstrlen( val-footer_first-image ).
    LOOP AT val-t_element ASSIGNING <element>.
      result = result + xstrlen( <element>-image ).
    ENDLOOP.

  ENDMETHOD.

  METHOD undo_reset.

    CLEAR mt_undo.
    CLEAR mt_redo.
    ms_undo_now-form = undo_form( ).
    ms_undo_now-selected = mv_selected.
    mv_can_undo = abap_false.
    mv_can_redo = abap_false.

  ENDMETHOD.

  METHOD undo_commit.

    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_bytes TYPE i.
    FIELD-SYMBOLS <step> LIKE LINE OF mt_undo.

    ls_form = undo_form( ).
    IF ls_form <> ms_undo_now-form.
      " what was on screen before is a step back, and nothing is ahead
      INSERT ms_undo_now INTO TABLE mt_undo.
      CLEAR mt_redo.
      ms_undo_now-form = ls_form.

      " the oldest steps go: more than a user takes back, or more bytes
      " than a roundtrip should carry
      WHILE lines( mt_undo ) > c_undo_steps.
        DELETE mt_undo INDEX 1.
      ENDWHILE.
      LOOP AT mt_undo ASSIGNING <step>.
        lv_bytes = lv_bytes + undo_bytes( <step>-form ).
      ENDLOOP.
      WHILE lines( mt_undo ) > 1 AND lv_bytes > c_undo_bytes.
        FIELD-SYMBOLS <temp638> LIKE LINE OF mt_undo.
        DATA temp639 LIKE sy-tabix.
        temp639 = sy-tabix.
        READ TABLE mt_undo INDEX 1 ASSIGNING <temp638>.
        sy-tabix = temp639.
        IF sy-subrc <> 0.
          ASSERT 1 = 0.
        ENDIF.
        lv_bytes = lv_bytes - undo_bytes( <temp638>-form ).
        DELETE mt_undo INDEX 1.
      ENDWHILE.
    ENDIF.
    ms_undo_now-selected = mv_selected.
    DATA temp25 TYPE xsdboolean.
    temp25 = boolc( mt_undo IS NOT INITIAL ).
    mv_can_undo = temp25.
    DATA temp26 TYPE xsdboolean.
    temp26 = boolc( mt_redo IS NOT INITIAL ).
    mv_can_redo = temp26.

  ENDMETHOD.

  METHOD undo_step.

    DATA ls_step TYPE ty_s_undo.
    DATA lv_absolute LIKE ms_head-absolute.

    IF redo = abap_true.
      IF mt_redo IS INITIAL.
        RETURN.
      ENDIF.
      FIELD-SYMBOLS <temp640> LIKE LINE OF mt_redo.
      DATA temp641 LIKE sy-tabix.
      temp641 = sy-tabix.
      READ TABLE mt_redo INDEX lines( mt_redo ) ASSIGNING <temp640>.
      sy-tabix = temp641.
      IF sy-subrc <> 0.
        ASSERT 1 = 0.
      ENDIF.
      ls_step = <temp640>.
      DELETE mt_redo INDEX lines( mt_redo ).
      INSERT ms_undo_now INTO TABLE mt_undo.
    ELSE.
      IF mt_undo IS INITIAL.
        RETURN.
      ENDIF.
      FIELD-SYMBOLS <temp642> LIKE LINE OF mt_undo.
      DATA temp643 LIKE sy-tabix.
      temp643 = sy-tabix.
      READ TABLE mt_undo INDEX lines( mt_undo ) ASSIGNING <temp642>.
      sy-tabix = temp643.
      IF sy-subrc <> 0.
        ASSERT 1 = 0.
      ENDIF.
      ls_step = <temp642>.
      DELETE mt_undo INDEX lines( mt_undo ).
      INSERT ms_undo_now INTO TABLE mt_redo.
    ENDIF.

    lv_absolute = ms_head-absolute.
    CLEAR mt_list.
    mv_print_force = abap_true.
    form_take( ls_step-form ).
    mv_selected = ls_step-selected.
    IF mv_selected < 0 OR mv_selected > lines( mt_element ).
      mv_selected = lines( mt_element ).
    ENDIF.
    ms_undo_now = ls_step.
    refresh( ).
    " the other layout is another third pane
    IF ms_head-absolute <> lv_absolute.
      view_display( ).
    ENDIF.

  ENDMETHOD.

  METHOD shortcuts.

    DATA lv_on TYPE abap_bool.
    DATA lt_key TYPE string_table.
    DATA lv_key TYPE string.
    DATA lv_combo TYPE string.
    DATA lv_event TYPE string.

    " the keys are the form's while its elements are on screen. The code
    " editor and the text of a dialog have a Ctrl+Z of their own, which a
    " bound key would take from them
    DATA temp27 TYPE xsdboolean.
    temp27 = boolc( mv_tab <> `CLASS` AND mv_popup = abap_false ).
    lv_on = temp27.
    IF lv_on = mv_keys.
      RETURN.
    ENDIF.
    mv_keys = lv_on.

    DATA temp644 TYPE string_table.
    CLEAR temp644.
    INSERT `Ctrl+Z=UNDO_KEY` INTO TABLE temp644.
    INSERT `Meta+Z=UNDO_KEY` INTO TABLE temp644.
    INSERT `Ctrl+Y=REDO_KEY` INTO TABLE temp644.
    INSERT `Ctrl+Shift+Z=REDO_KEY` INTO TABLE temp644.
    INSERT `Meta+Shift+Z=REDO_KEY` INTO TABLE temp644.
    INSERT `Ctrl+D=DUPLICATE_KEY` INTO TABLE temp644.
    INSERT `Meta+D=DUPLICATE_KEY` INTO TABLE temp644.
    lt_key = temp644.
    LOOP AT lt_key INTO lv_key.
      SPLIT lv_key AT `=` INTO lv_combo lv_event.
      " without the name of an event a key is free again
      IF lv_on = abap_false.
        CLEAR lv_event.
      ENDIF.
      DATA temp646 TYPE string_table.
      CLEAR temp646.
      INSERT lv_combo INTO TABLE temp646.
      INSERT lv_event INTO TABLE temp646.
      client->follow_up_action( val   = /z2ui5/if_client=>cs_event-keyboard_shortcut
                                t_arg = temp646 ).
    ENDLOOP.

  ENDMETHOD.

  METHOD pane_set.

    " val may be mv_pane itself, as the switch has set it
    IF val = `FORM`.
      mv_pane = `FORM`.
    ELSE.
      mv_pane = `ELEMENT`.
    ENDIF.
    DATA temp28 TYPE xsdboolean.
    temp28 = boolc( mv_pane = `FORM` ).
    ms_pane-form = temp28.
    DATA temp29 TYPE xsdboolean.
    temp29 = boolc( mv_pane = `ELEMENT` ).
    ms_pane-element = temp29.

  ENDMETHOD.

  METHOD popover_color.

    DATA popover TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA box TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_used TYPE string.

    popover = /z2ui5/cl_ui5_view_builder=>factory( ).
    box = popover->ele( n = `FragmentDefinition` ns = `core`
        )->a( n = `xmlns`      v = `sap.m`
        )->a( n = `xmlns:core` v = `sap.ui.core`
        )->ele( `Popover`
            )->a( n = `showHeader` v = `false`
            )->a( n = `placement`  v = `Auto` ).

    " the colours the form has already: a form is printed in few of them
    lv_used = colors_used( ).
    IF lv_used IS NOT INITIAL.
      DATA temp648 TYPE string_table.
      CLEAR temp648.
      INSERT field INTO TABLE temp648.
      INSERT `${$parameters>/value}` INTO TABLE temp648.
      box->tag( `Label`
          )->a( n = `text`  v = `In this form`
          )->a( n = `class` v = `sapUiTinyMarginBegin sapUiTinyMarginTop`
          )->tag( `ColorPalette`
              )->a( n = `colors`      t = lv_used
              )->a( n = `colorSelect` v = client->_event(
                                            val   = `COLOR_SET`
                                            t_arg = temp648 )
          )->tag( `Label`
              )->a( n = `text`  v = `Others`
              )->a( n = `class` v = `sapUiTinyMarginBegin` ).
    ENDIF.

    " the colours a business form is printed in
    DATA temp650 TYPE string_table.
    CLEAR temp650.
    INSERT field INTO TABLE temp650.
    INSERT `${$parameters>/value}` INTO TABLE temp650.
    box->tag( `ColorPalette`
        )->a( n = `colors`      v = `#000000,#444444,#666666,#999999,#CCCCCC,#E8E8E8,#FFFFFF,#C00000,#E46C0A,#FFC000,#00803C,#0070F2,#1F3864,#7030A0,#FDF5D0`
        )->a( n = `colorSelect` v = client->_event(
                                      val   = `COLOR_SET`
                                      t_arg = temp650 ) ).

    box->ele( `footer`
        )->ele( `Toolbar`
            )->tag( `ToolbarSpacer`
            )->tag( `Button`
                )->a( n = `text`    v = `No colour`
                )->a( n = `tooltip` v = `What the element has without one: black, or no fill`
                )->a( n = `press`   v = client->_event( val = `COLOR_SET`
                                                        arg = field ) ).

    client->popover_display( xml   = popover->stringify( )
                             by_id = |color_{ to_lower( field ) }| ).

  ENDMETHOD.

  METHOD marked.

    FIELD-SYMBOLS <row> LIKE LINE OF mt_list.

    IF mv_multi = abap_true.
      LOOP AT mt_list ASSIGNING <row> WHERE mark = abap_true.
        IF sy-tabix <= lines( mt_element ).
          INSERT sy-tabix INTO TABLE result.
        ENDIF.
      ENDLOOP.
    ENDIF.
    IF result IS INITIAL AND mv_selected >= 1 AND mv_selected <= lines( mt_element ).
      INSERT mv_selected INTO TABLE result.
    ENDIF.

  ENDMETHOD.

  METHOD element_paste.

    DATA ls_element LIKE LINE OF mt_element.
    DATA lv_at TYPE i.

    " behind the selected element, or at the end - the last one selected
    lv_at = lines( mt_element ).
    IF mv_selected >= 1 AND mv_selected <= lines( mt_element ).
      lv_at = mv_selected.
    ENDIF.
    LOOP AT mt_clip INTO ls_element.
      lv_at = lv_at + 1.
      INSERT ls_element INTO mt_element INDEX lv_at.
      mv_selected = lv_at.
    ENDLOOP.
    IF mt_clip IS NOT INITIAL.
      pane_set( `ELEMENT` ).
    ENDIF.

  ENDMETHOD.

  METHOD font_of.

    IF family = `Times`.
      IF bold = abap_true AND italic = abap_true.
        result = `Times-BoldItalic`.
      ELSEIF bold = abap_true.
        result = `Times-Bold`.
      ELSEIF italic = abap_true.
        result = `Times-Italic`.
      ELSE.
        result = `Times-Roman`.
      ENDIF.
      RETURN.
    ENDIF.

    result = `Helvetica`.
    IF family = `Courier`.
      result = `Courier`.
    ENDIF.
    IF bold = abap_true AND italic = abap_true.
      result = |{ result }-BoldOblique|.
    ELSEIF bold = abap_true.
      result = |{ result }-Bold|.
    ELSEIF italic = abap_true.
      result = |{ result }-Oblique|.
    ENDIF.

  ENDMETHOD.

  METHOD font_parts.

    family = `Helvetica`.
    IF val CS `Times`.
      family = `Times`.
    ELSEIF val CS `Courier`.
      family = `Courier`.
    ENDIF.
    DATA temp30 TYPE xsdboolean.
    temp30 = boolc( val CS `Bold` ).
    bold = temp30.
    DATA temp31 TYPE xsdboolean.
    temp31 = boolc( val CS `Oblique` OR val CS `Italic` ).
    italic = temp31.

  ENDMETHOD.

  METHOD insert_list.

    DATA lv_rows TYPE string.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.
    FIELD-SYMBOLS <block> LIKE LINE OF mt_element.
    FIELD-SYMBOLS <field> LIKE LINE OF mt_field.

    " the values of the class - and, for an element of a block, what a row
    " of its table has
    READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
    IF <element>-block IS NOT INITIAL.
      LOOP AT mt_element ASSIGNING <block>
           WHERE type = zabaputil_cl_util_pdf_form=>cs_type-repeat AND name = <element>-block.
        lv_rows = to_upper( <block>-source ).
        EXIT.
      ENDLOOP.
    ENDIF.
    LOOP AT mt_field ASSIGNING <field>.
      IF <field>-kind = zabaputil_cl_util_pdf_form=>cs_field_kind-value
          OR ( <field>-kind = zabaputil_cl_util_pdf_form=>cs_field_kind-column
               AND lv_rows IS NOT INITIAL AND to_upper( <field>-parent ) = lv_rows ).
        INSERT <field> INTO TABLE mt_insert.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD declare_names.

    DATA ls_unknown LIKE LINE OF mt_unknown.
    DATA lv_name TYPE string.

    " a placeholder of a text that is a plain name: {VBELN}, {NETWR:amount:WAERS}
    " - not a component of a structure, which needs its type. And only for a
    " class that has a public section to put it into
    IF to_upper( mv_definition ) NS `PUBLIC SECTION`.
      RETURN.
    ENDIF.
    LOOP AT mt_unknown INTO ls_unknown
         WHERE element = mv_selected AND part = zabaputil_cl_util_pdf_form=>cs_part-text.
      lv_name = to_lower( condense( segment( val   = ls_unknown-name
                                             index = 1
                                             sep   = `:` ) ) ).
      IF lv_name IS INITIAL OR lv_name CN `abcdefghijklmnopqrstuvwxyz0123456789_` OR lv_name(1) CA `0123456789`.
        CONTINUE.
      ENDIF.
      DATA temp652 LIKE sy-subrc.
      READ TABLE result WITH KEY table_line = lv_name TRANSPORTING NO FIELDS.
      temp652 = sy-subrc.
      IF NOT temp652 = 0.
        INSERT lv_name INTO TABLE result.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD declare.

    DATA lt_name TYPE string_table.
    DATA lv_name TYPE string.
    DATA lv_upper TYPE string.
    DATA lt_end TYPE string_table.
    DATA lv_end TYPE string.
    DATA lv_found TYPE i.
    DATA lv_at TYPE i.
    DATA lv_new TYPE string.

    lt_name = declare_names( ).
    IF lt_name IS INITIAL.
      RETURN.
    ENDIF.

    " where the public section ends: the next section, or the class
    lv_upper = to_upper( mv_definition ).
    lv_at = -1.
    DATA temp653 TYPE string_table.
    CLEAR temp653.
    INSERT `PROTECTED SECTION` INTO TABLE temp653.
    INSERT `PRIVATE SECTION` INTO TABLE temp653.
    INSERT `ENDCLASS` INTO TABLE temp653.
    lt_end = temp653.
    LOOP AT lt_end INTO lv_end.
      lv_found = find( val = lv_upper
                       sub = lv_end ).
      IF lv_found >= 0 AND ( lv_at < 0 OR lv_found < lv_at ).
        lv_at = lv_found.
      ENDIF.
    ENDLOOP.
    IF lv_at < 0.
      client->message_toast_display( `The class has no end to put an attribute before` ).
      RETURN.
    ENDIF.
    " at the start of that line
    lv_found = find( val = substring( val = mv_definition
                                      len = lv_at )
                     sub = |\n|
                     occ = -1 ).
    lv_at = lv_found + 1.

    LOOP AT lt_name INTO lv_name.
      lv_new = |{ lv_new }    DATA { lv_name } TYPE string.\n|.
    ENDLOOP.
    mv_definition = substring( val = mv_definition
                               len = lv_at ) && lv_new && substring( val = mv_definition
                                                                     off = lv_at ).
    client->message_toast_display( |Declared in the class as a string: { concat_lines_of( table = lt_name
                                                                                           sep   = `, ` ) }| ).

  ENDMETHOD.

  METHOD gallery_pick.

    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lr_data TYPE REF TO data.
    DATA lv_file TYPE xstring.
    DATA lx_render TYPE REF TO zabaputil_cx_util_pdf_error.
    FIELD-SYMBOLS <row> LIKE LINE OF mt_gallery.
    FIELD-SYMBOLS <data> TYPE any.

    mv_sample = id.
    LOOP AT mt_gallery ASSIGNING <row>.
      DATA temp32 TYPE xsdboolean.
      temp32 = boolc( <row>-id = id ).
      <row>-selected = temp32.
    ENDLOOP.

    " the form as it prints with the sample values of its class
    TRY.
        ls_form = /z2ui5/cl_pdf_samples=>form( id ).
        lr_data = zabaputil_cl_util_pdf_source=>sample_data( /z2ui5/cl_pdf_samples=>definition( id ) ).
        IF lr_data IS BOUND.
          ASSIGN lr_data->* TO <data>.
          lv_file = zabaputil_cl_util_pdf_form=>render( val  = ls_form
                                                        data = <data> ).
        ELSE.
          lv_file = zabaputil_cl_util_pdf_form=>render( ls_form ).
        ENDIF.
        mv_gallery = |<iframe title="Sample" style="width:100%;height:36rem;border:none" src="data:application/pdf;base64,| &&
                     |{ zabaputil_cl_util_pdf_context=>conv_encode_x_base64( lv_file ) }"></iframe>|.
      CATCH zabaputil_cx_util_pdf_error INTO lx_render.
        mv_gallery = `<div></div>`.
        client->message_toast_display( lx_render->get_text( ) ).
    ENDTRY.

  ENDMETHOD.

  METHOD popup_samples.

    DATA popup TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA box TYPE REF TO /z2ui5/cl_ui5_view_builder.

    " the forms on the left, the printout of the selected one next to them:
    " what a form looks like is seen before it replaces the one on screen
    popup = /z2ui5/cl_ui5_view_builder=>factory(
        )->ele( n = `FragmentDefinition` ns = `core`
            )->a( n = `xmlns`      v = `sap.m`
            )->a( n = `xmlns:core` v = `sap.ui.core`

            )->ele( `Dialog`
                )->a( n = `afterClose`    v = client->_event( `POPUP_CLOSED` )
                )->a( n = `title`         v = `Samples: a form to start from`
                )->a( n = `contentWidth`  v = `72rem`
                )->a( n = `contentHeight` v = `37rem` ).

    box = popup->ele( `HBox`
        )->a( n = `renderType` v = `Bare` ).

    box->ele( `ScrollContainer`
        )->a( n = `width`      v = `24rem`
        )->a( n = `height`     v = `36rem`
        )->a( n = `vertical`   v = `true`
        )->a( n = `horizontal` v = `false`
        )->ele( `List`
            )->a( n = `items`           v = client->_bind( mt_gallery )
            )->a( n = `mode`            v = `SingleSelectMaster`
            )->a( n = `selectionChange` v = client->_event(
                                              val = `SAMPLE_PICK`
                                              arg = `$event.getParameter('listItem').getBindingContext().getPath().split('/').pop()` )
            )->ele( `items`
                )->tag( `StandardListItem`
                    )->a( n = `title`       v = `{TITLE}`
                    )->a( n = `description` v = `{INFO}`
                    )->a( n = `selected`    v = `{SELECTED}`
                    )->a( n = `wrapping`    v = `true` ).

    box->ele( n = `HTML` ns = `core`
        )->a( n = `content` v = client->_bind( mv_gallery )
        )->ele( n = `layoutData` ns = `core`
            )->tag( `FlexItemData`
                )->a( n = `growFactor` v = `1` ).

    popup->ele( `beginButton`
        )->tag( `Button`
            )->a( n = `text`  v = `Open`
            )->a( n = `type`  v = `Emphasized`
            )->a( n = `press` v = client->_event( `SAMPLE_OPEN` ) ).
    popup->ele( `endButton`
        )->tag( `Button`
            )->a( n = `text`  v = `Cancel`
            )->a( n = `press` v = client->follow_up_action( /z2ui5/if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD sample.

    DATA ls_set LIKE LINE OF mt_sample_set.
    DATA lt_part TYPE string_table.
    DATA lv_part TYPE string.
    DATA lv_found TYPE abap_bool.
    DATA lr_at TYPE REF TO data.
    DATA lr_rows TYPE REF TO data.
    DATA lv_rows TYPE i.
    DATA lv_done TYPE i.
    FIELD-SYMBOLS <at> TYPE any.
    FIELD-SYMBOLS <next> TYPE any.
    FIELD-SYMBOLS <table> TYPE ANY TABLE.
    FIELD-SYMBOLS <rows> TYPE ANY TABLE.
    FIELD-SYMBOLS <row> TYPE any.

    result = zabaputil_cl_util_pdf_source=>sample_data( mv_definition ).
    IF result IS NOT BOUND.
      RETURN.
    ENDIF.

    " the data of a real document, where the user has given some: its
    " values and the rows of its tables in the place of the sample ones
    IF mv_json IS NOT INITIAL.
      lv_done = 0.
      lv_found = abap_true.
      json_value( EXPORTING json   = mv_json
                            target = result
                  CHANGING  pos    = lv_done
                            ok     = lv_found ).
    ENDIF.

    " what the user has set, field by field: ADDRESS-CITY is the component
    " CITY of the component ADDRESS. A value the field does not take, and a
    " field the class no longer has, are left out
    LOOP AT mt_sample_set INTO ls_set.
      SPLIT ls_set-path AT `-` INTO TABLE lt_part.
      lr_at = result.
      lv_found = abap_true.
      LOOP AT lt_part INTO lv_part.
        ASSIGN lr_at->* TO <at>.
        ASSIGN COMPONENT lv_part OF STRUCTURE <at> TO <next>.
        IF sy-subrc <> 0.
          lv_found = abap_false.
          EXIT.
        ENDIF.
        GET REFERENCE OF <next> INTO lr_at.
      ENDLOOP.
      IF lv_found = abap_false.
        CONTINUE.
      ENDIF.
      ASSIGN lr_at->* TO <at>.
      IF zabaputil_cl_util_pdf_context=>rtti_get_type_kind( <at> ) = `h`.
        " of a table the value is how many rows it has: the rows the class
        " is filled with, again and again - enough for a page break
        TRY.
            lv_rows = ls_set-value.
          CATCH cx_sy_conversion_error.
            CONTINUE.
        ENDTRY.
        IF lv_rows < 0.
          lv_rows = 0.
        ELSEIF lv_rows > c_sample_rows.
          lv_rows = c_sample_rows.
        ENDIF.
        ASSIGN lr_at->* TO <table>.
        CREATE DATA lr_rows LIKE <table>.
        ASSIGN lr_rows->* TO <rows>.
        <rows> = <table>.
        CLEAR <table>.
        lv_done = 0.
        WHILE lv_done < lv_rows AND <rows> IS NOT INITIAL.
          LOOP AT <rows> ASSIGNING <row>.
            INSERT <row> INTO TABLE <table>.
            lv_done = lv_done + 1.
            IF lv_done >= lv_rows.
              EXIT.
            ENDIF.
          ENDLOOP.
        ENDWHILE.
        CONTINUE.
      ENDIF.
      TRY.
          <at> = ls_set-value.
        CATCH cx_sy_conversion_error.
          CONTINUE.
      ENDTRY.
    ENDLOOP.

  ENDMETHOD.

  METHOD json_blank.

    DATA lv_length TYPE i.

    lv_length = strlen( json ).
    WHILE pos < lv_length.
      IF json+pos(1) <> ` ` AND json+pos(1) <> cl_abap_char_utilities=>newline
          AND json+pos(1) <> cl_abap_char_utilities=>cr_lf(1) AND json+pos(1) <> cl_abap_char_utilities=>horizontal_tab.
        RETURN.
      ENDIF.
      pos = pos + 1.
    ENDWHILE.

  ENDMETHOD.

  METHOD json_string.

    DATA lv_length TYPE i.
    DATA lv_char TYPE string.

    CLEAR result.
    lv_length = strlen( json ).
    " behind the quotation mark it begins with
    pos = pos + 1.
    WHILE pos < lv_length.
      lv_char = json+pos(1).
      pos = pos + 1.
      IF lv_char = `"`.
        RETURN.
      ENDIF.
      IF lv_char <> `\`.
        result = result && lv_char.
        CONTINUE.
      ENDIF.
      " an escaped character
      IF pos >= lv_length.
        EXIT.
      ENDIF.
      lv_char = json+pos(1).
      pos = pos + 1.
      CASE lv_char.
        WHEN `n`.
          result = result && cl_abap_char_utilities=>newline.
        WHEN `t`.
          result = result && cl_abap_char_utilities=>horizontal_tab.
        WHEN `r` OR `b` OR `f`.
          " nothing a form prints
        WHEN `u`.
          " four hex digits: left as a blank, a form of this editor prints
          " what the text itself holds
          pos = pos + 4.
          result = result && ` `.
        WHEN OTHERS.
          result = result && lv_char.
      ENDCASE.
    ENDWHILE.
    " the text ended inside the string
    ok = abap_false.

  ENDMETHOD.

  METHOD json_value.

    DATA lv_length TYPE i.
    DATA lv_kind TYPE string.
    DATA lv_name TYPE string.
    DATA lv_text TYPE string.
    DATA lv_start TYPE i.
    DATA lr_child TYPE REF TO data.
    DATA lr_row TYPE REF TO data.
    FIELD-SYMBOLS <target> TYPE any.
    FIELD-SYMBOLS <child> TYPE any.
    FIELD-SYMBOLS <table> TYPE ANY TABLE.
    FIELD-SYMBOLS <row> TYPE any.

    lv_length = strlen( json ).
    json_blank( EXPORTING json = json
                CHANGING  pos  = pos ).
    IF pos >= lv_length OR ok = abap_false.
      ok = abap_false.
      RETURN.
    ENDIF.
    IF target IS BOUND.
      ASSIGN target->* TO <target>.
      lv_kind = zabaputil_cl_util_pdf_context=>rtti_get_type_kind( <target> ).
    ENDIF.

    CASE json+pos(1).

      WHEN `{`.
        " an object: its members into the components of the same name
        pos = pos + 1.
        DO.
          json_blank( EXPORTING json = json
                      CHANGING  pos  = pos ).
          IF pos >= lv_length.
            ok = abap_false.
            RETURN.
          ENDIF.
          IF json+pos(1) = `}`.
            pos = pos + 1.
            RETURN.
          ENDIF.
          IF json+pos(1) = `,`.
            pos = pos + 1.
            CONTINUE.
          ENDIF.
          IF json+pos(1) <> `"`.
            ok = abap_false.
            RETURN.
          ENDIF.
          json_string( EXPORTING json   = json
                       IMPORTING result = lv_name
                       CHANGING  pos    = pos
                                 ok     = ok ).
          json_blank( EXPORTING json = json
                      CHANGING  pos  = pos ).
          IF ok = abap_false OR pos >= lv_length OR json+pos(1) <> `:`.
            ok = abap_false.
            RETURN.
          ENDIF.
          pos = pos + 1.
          CLEAR lr_child.
          IF lv_kind = `u` OR lv_kind = `v`.
            lv_name = to_upper( lv_name ).
            ASSIGN COMPONENT lv_name OF STRUCTURE <target> TO <child>.
            IF sy-subrc = 0.
              GET REFERENCE OF <child> INTO lr_child.
            ENDIF.
          ENDIF.
          json_value( EXPORTING json   = json
                                target = lr_child
                      CHANGING  pos    = pos
                                ok     = ok ).
          IF ok = abap_false.
            RETURN.
          ENDIF.
        ENDDO.

      WHEN `[`.
        " an array: the rows of a table, in the place of those it had
        pos = pos + 1.
        IF lv_kind = `h`.
          ASSIGN target->* TO <table>.
          CLEAR <table>.
        ENDIF.
        DO.
          json_blank( EXPORTING json = json
                      CHANGING  pos  = pos ).
          IF pos >= lv_length.
            ok = abap_false.
            RETURN.
          ENDIF.
          IF json+pos(1) = `]`.
            pos = pos + 1.
            RETURN.
          ENDIF.
          IF json+pos(1) = `,`.
            pos = pos + 1.
            CONTINUE.
          ENDIF.
          CLEAR lr_row.
          IF lv_kind = `h`.
            CREATE DATA lr_row LIKE LINE OF <table>.
          ENDIF.
          json_value( EXPORTING json   = json
                                target = lr_row
                      CHANGING  pos    = pos
                                ok     = ok ).
          IF ok = abap_false.
            RETURN.
          ENDIF.
          IF lr_row IS BOUND.
            ASSIGN lr_row->* TO <row>.
            INSERT <row> INTO TABLE <table>.
          ENDIF.
        ENDDO.

      WHEN `"`.
        json_string( EXPORTING json   = json
                     IMPORTING result = lv_text
                     CHANGING  pos    = pos
                               ok     = ok ).

      WHEN OTHERS.
        " a number, true, false or null: up to what ends a value
        lv_start = pos.
        WHILE pos < lv_length.
          IF json+pos(1) CA `,}] ` OR json+pos(1) = cl_abap_char_utilities=>newline
              OR json+pos(1) = cl_abap_char_utilities=>cr_lf(1) OR json+pos(1) = cl_abap_char_utilities=>horizontal_tab.
            EXIT.
          ENDIF.
          pos = pos + 1.
        ENDWHILE.
        lv_length = pos - lv_start.
        IF lv_length = 0.
          ok = abap_false.
          RETURN.
        ENDIF.
        lv_text = json+lv_start(lv_length).
        CASE lv_text.
          WHEN `true`.
            lv_text = abap_true.
          WHEN `false` OR `null`.
            CLEAR lv_text.
          WHEN OTHERS.
            IF lv_text CN `0123456789+-.eE`.
              ok = abap_false.
              RETURN.
            ENDIF.
        ENDCASE.

    ENDCASE.

    " a value into a field - not into a structure or a table, which have
    " no place for it
    IF ok = abap_true AND target IS BOUND AND lv_kind <> `u` AND lv_kind <> `v` AND lv_kind <> `h`.
      TRY.
          <target> = lv_text.
        CATCH cx_sy_conversion_error.
          CLEAR <target>.
      ENDTRY.
    ENDIF.

  ENDMETHOD.

  METHOD sample_take.

    DATA ls_sample LIKE LINE OF mt_sample.
    DATA ls_base LIKE LINE OF mt_sample_base.
    FIELD-SYMBOLS <set> LIKE LINE OF mt_sample_set.

    " only what was typed: a value that is what the dialog showed stays the
    " class's own, and follows it when the class changes
    LOOP AT mt_sample INTO ls_sample.
      READ TABLE mt_sample_base INTO ls_base WITH KEY path = ls_sample-path.
      IF sy-subrc <> 0 OR ls_base-value = ls_sample-value.
        CONTINUE.
      ENDIF.
      READ TABLE mt_sample_set ASSIGNING <set> WITH KEY path = ls_sample-path.
      IF sy-subrc = 0.
        <set>-value = ls_sample-value.
      ELSE.
        INSERT ls_sample INTO TABLE mt_sample_set.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD sample_list.

    DATA lr_data TYPE REF TO data.
    DATA ls_field LIKE LINE OF mt_field.
    FIELD-SYMBOLS <data> TYPE any.
    FIELD-SYMBOLS <table> TYPE ANY TABLE.

    " the values as the printout has them - and of every table of the class
    " how many rows it has
    mt_sample = mt_value.
    lr_data = sample( ).
    IF lr_data IS BOUND.
      ASSIGN lr_data->* TO <data>.
      LOOP AT mt_field INTO ls_field WHERE kind = zabaputil_cl_util_pdf_form=>cs_field_kind-table.
        IF ls_field-path CS `-`.
          CONTINUE.
        ENDIF.
        ASSIGN COMPONENT ls_field-path OF STRUCTURE <data> TO <table>.
        IF sy-subrc = 0.
          DATA temp655 TYPE /z2ui5/cl_cci_pdf_designer=>ty_s_value.
          CLEAR temp655.
          temp655-path = ls_field-path.
          temp655-value = |{ lines( <table> ) }|.
          INSERT temp655 INTO TABLE mt_sample.
        ENDIF.
      ENDLOOP.
    ENDIF.
    mt_sample_base = mt_sample.

  ENDMETHOD.

  METHOD form_new.

    DATA ls_new TYPE zabaputil_cl_util_pdf_form=>ty_s_form.

    " a new form has the layout of the one it replaces
    ls_new = zabaputil_cl_util_pdf_form=>new_form( ).
    ls_new-absolute = ms_head-absolute.
    form_set( ls_new ).
    view_display( ).

  ENDMETHOD.

  METHOD popup_confirm.

    DATA popup TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA dialog TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_text TYPE string.

    mv_confirm = event.
    mv_popup = abap_true.
    lv_text = `The form on screen has changes. A new form takes its place - Undo brings it back while this session lasts.`.
    IF event = `SAMPLE_OPEN`.
      lv_text = `The form on screen has changes. The sample replaces it and its class, and Undo does not bring them back - Export first if you want to keep them.`.
    ENDIF.

    popup = /z2ui5/cl_ui5_view_builder=>factory( ).
    dialog = popup->ele( n = `FragmentDefinition` ns = `core`
        )->a( n = `xmlns`      v = `sap.m`
        )->a( n = `xmlns:core` v = `sap.ui.core`
        )->ele( `Dialog`
            )->a( n = `afterClose`   v = client->_event( `POPUP_CLOSED` )
            )->a( n = `title`        v = `Replace the form?`
            )->a( n = `type`         v = `Message`
            )->a( n = `state`        v = `Warning`
            )->a( n = `contentWidth` v = `28rem` ).
    dialog->tag( `Text`
        )->a( n = `text` v = lv_text ).
    dialog->ele( `beginButton`
        )->tag( `Button`
            )->a( n = `text`  v = `Replace`
            )->a( n = `type`  v = `Emphasized`
            )->a( n = `press` v = client->_event( `CONFIRM_OK` ) ).
    dialog->ele( `endButton`
        )->tag( `Button`
            )->a( n = `text`  v = `Keep it`
            )->a( n = `press` v = client->follow_up_action( /z2ui5/if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD look_copy.

    DATA lt_index TYPE ty_t_index.
    DATA lv_index TYPE i.
    DATA ls_from LIKE LINE OF mt_element.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.

    IF mv_selected < 1 OR mv_selected > lines( mt_element ).
      RETURN.
    ENDIF.
    FIELD-SYMBOLS <temp656> LIKE LINE OF mt_element.
    DATA temp657 LIKE sy-tabix.
    temp657 = sy-tabix.
    READ TABLE mt_element INDEX mv_selected ASSIGNING <temp656>.
    sy-tabix = temp657.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_from = <temp656>.

    " what a text, a barcode and a table have in common with it; a line
    " and a box take the colour
    lt_index = marked( ).
    LOOP AT lt_index INTO lv_index.
      IF lv_index = mv_selected.
        CONTINUE.
      ENDIF.
      READ TABLE mt_element INDEX lv_index ASSIGNING <element>.
      CASE <element>-type.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-text OR zabaputil_cl_util_pdf_form=>cs_type-barcode
            OR zabaputil_cl_util_pdf_form=>cs_type-table OR zabaputil_cl_util_pdf_form=>cs_type-html.
          <element>-color = ls_from-color.
          IF ls_from-font IS NOT INITIAL.
            <element>-font = ls_from-font.
          ENDIF.
          IF ls_from-size > 0.
            <element>-size = ls_from-size.
          ENDIF.
          IF <element>-type = zabaputil_cl_util_pdf_form=>cs_type-text AND ls_from-type = <element>-type.
            <element>-align = ls_from-align.
          ENDIF.
        WHEN zabaputil_cl_util_pdf_form=>cs_type-line OR zabaputil_cl_util_pdf_form=>cs_type-rect.
          <element>-color = ls_from-color.
      ENDCASE.
    ENDLOOP.

  ENDMETHOD.

  METHOD colors_used.

    DATA lt_color TYPE string_table.
    DATA lt_all TYPE string_table.
    DATA lv_color TYPE string.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.

    LOOP AT mt_element ASSIGNING <element>.
      INSERT <element>-color INTO TABLE lt_all.
      INSERT <element>-fill INTO TABLE lt_all.
      INSERT <element>-options-zebra INTO TABLE lt_all.
      INSERT <element>-options-header_fill INTO TABLE lt_all.
    ENDLOOP.
    LOOP AT lt_all INTO lv_color.
      lv_color = color_hex( lv_color ).
      IF lv_color IS INITIAL.
        CONTINUE.
      ENDIF.
      lv_color = |#{ lv_color }|.
      DATA temp658 LIKE sy-subrc.
      READ TABLE lt_color WITH KEY table_line = lv_color TRANSPORTING NO FIELDS.
      temp658 = sy-subrc.
      IF temp658 = 0 OR lines( lt_color ) >= 15.
        CONTINUE.
      ENDIF.
      INSERT lv_color INTO TABLE lt_color.
    ENDLOOP.
    " a palette is two colours at least
    IF lines( lt_color ) >= 2.
      result = concat_lines_of( table = lt_color
                                sep   = `,` ).
    ENDIF.

  ENDMETHOD.

  METHOD popover_help.

    DATA popover TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_text TYPE string.

    CASE group.
      WHEN `CONTENT`.
        lv_text = `What the element prints. A field of the class in braces is its value: Delivery note {VBELN}. ` &&
                  `With a format it is printed as the user reads it - {LFDAT:date}, {NETWR:amount:WAERS}, ` &&
                  `{LFIMG:quantity:MEINS}. Insert a field puts one in.`.
      WHEN `LOOK`.
        lv_text = `The font is one of the three every PDF reader has, bold and italic are its cuts. ` &&
                  `A colour is six hex digits, red green blue: CC0000 is red, 666666 a grey. ` &&
                  `With markup a text takes <b>bold</b>, <i>italic</i>, <u>underlined</u> and <color=CC0000>red</color> for a part of it.`.
      WHEN `PLACE`.
        lv_text = `In the flow an element follows the one before it, and everything moves when a text grows. ` &&
                  `A fixed element stands at its X and Y, in millimetres from the top left of the page - a letterhead, an address window - ` &&
                  `on the first page or on every page. The angle turns it around that corner; opacity 0.3 makes a watermark of it.`.
      WHEN `TABLE`.
        lv_text = `One row per row of the table of the class. A width of 0 shares what the other columns leave. ` &&
                  `Sums of: the columns that are added up in a total row - NETWR, MENGE. Subtotal per: a column whose change ends a group, VBELN. ` &&
                  `Carried forward repeats the sum so far at a page break.`.
      WHEN OTHERS.
        lv_text = `Printed if: the element is printed only when that field is filled, a table when it has rows - !FIELD only when it is empty. ` &&
                  `In block: the element is printed once per row of the table of that Block element, and names the components of the row. ` &&
                  `Bookmark level: the text is an entry of the outline of the PDF, 1 the top level.`.
    ENDCASE.

    popover = /z2ui5/cl_ui5_view_builder=>factory(
        )->ele( n = `FragmentDefinition` ns = `core`
            )->a( n = `xmlns`      v = `sap.m`
            )->a( n = `xmlns:core` v = `sap.ui.core`

            )->ele( `Popover`
                )->a( n = `showHeader`   v = `false`
                )->a( n = `placement`    v = `Auto`
                )->a( n = `contentWidth` v = `26rem`
                )->tag( `Text`
                    )->a( n = `text`  t = lv_text
                    )->a( n = `class` v = `sapUiSmallMargin` ).

    client->popover_display( xml   = popover->stringify( )
                             by_id = |help_{ to_lower( group ) }| ).

  ENDMETHOD.

  METHOD view_group.

    DATA panel TYPE REF TO /z2ui5/cl_ui5_view_builder.

    panel = parent->ele( `Panel`
        )->a( n = `expandable` v = `true`
        )->a( n = `expanded`   v = expanded
        )->a( n = `visible`    v = visible
        )->a( n = `class`      v = `sapUiNoContentPadding` ).
    " the title, and a word on what the group is for
    panel->ele( `headerToolbar`
        )->ele( `Toolbar`
            )->tag( `Title`
                )->a( n = `text` v = title
            )->tag( `ToolbarSpacer`
            )->tag( `Button`
                )->a( n = `id`      v = |help_{ to_lower( group ) }|
                )->a( n = `icon`    v = `sap-icon://sys-help`
                )->a( n = `type`    v = `Transparent`
                )->a( n = `tooltip` v = `What this is for`
                )->a( n = `press`   v = client->_event( val = `HELP`
                                                        arg = group ) ).
    result = panel.

  ENDMETHOD.


  METHOD placeholder.

    result = |\{{ path }\}|.
    IF plain = abap_true OR mv_field_format IS INITIAL.
      RETURN.
    ENDIF.
    result = |\{{ path }:{ mv_field_format }\}|.
    " an amount with the field of its currency, a quantity with that of its
    " unit - without one it is a number in the user's format
    IF mv_field_format = `amount` OR mv_field_format = `quantity`.
      IF mv_field_ref IS INITIAL.
        result = |\{{ path }:number:2\}|.
        client->message_toast_display( `No field for the currency or the unit is chosen: inserted as a number` ).
      ELSE.
        result = |\{{ path }:{ mv_field_format }:{ mv_field_ref }\}|.
      ENDIF.
    ENDIF.

  ENDMETHOD.

  METHOD problems.

    DATA ls_check LIKE LINE OF mt_check.
    DATA ls_unknown LIKE LINE OF mt_unknown.
    DATA ls_problem TYPE ty_s_problem.
    DATA lv_width TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_height TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_swap TYPE p LENGTH 8 DECIMALS 2.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.

    " what keeps the definition from being the class of a form
    CLEAR mt_problem.
    LOOP AT mt_check INTO ls_check WHERE type <> `Information`.
      CLEAR ls_problem.
      ls_problem-text = ls_check-text.
      ls_problem-info = `The class`.
      ls_problem-icon = `sap-icon://source-code`.
      ls_problem-target = `CLASS`.
      INSERT ls_problem INTO TABLE mt_problem.
    ENDLOOP.

    " what the form names and the class does not declare
    LOOP AT mt_unknown INTO ls_unknown.
      CLEAR ls_problem.
      ls_problem-element = ls_unknown-element.
      ls_problem-target = `FORM`.
      ls_problem-icon = `sap-icon://tag`.
      CASE ls_unknown-part.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-source.
          DATA temp659 TYPE /z2ui5/cl_pdf_editor=>ty_s_problem-text.
          IF ls_unknown-name IS INITIAL.
            temp659 = `No table to take the rows from`.
          ELSE.
            temp659 = |{ to_upper( ls_unknown-name ) } is no table of the class|.
          ENDIF.
          ls_problem-text = temp659.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-column.
          ls_problem-text = |{ to_upper( ls_unknown-name ) } is no component of the rows|.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-condition.
          ls_problem-text = |The condition { to_upper( ls_unknown-name ) } names no field of the class|.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-block.
          ls_problem-text = |There is no block { ls_unknown-name }|.
        WHEN OTHERS.
          ls_problem-text = |\{{ to_upper( ls_unknown-name ) }\} is no field of the class|.
      ENDCASE.
      ls_problem-info = ls_unknown-label.
      IF ls_unknown-element = 0.
        ls_problem-info = `Header or footer`.
      ELSEIF ls_problem-info IS INITIAL.
        ls_problem-info = |Element { ls_unknown-element }|.
      ENDIF.
      INSERT ls_problem INTO TABLE mt_problem.
    ENDLOOP.

    " what stands at a place that is not on the page
    lv_width = 210.
    lv_height = 297.
    CASE ms_head-format.
      WHEN `A3`.
        lv_width = 297.
        lv_height = 420.
      WHEN `A5`.
        lv_width = 148.
        lv_height = 210.
      WHEN `LETTER`.
        lv_width = '215.9'.
        lv_height = '279.4'.
      WHEN `LEGAL`.
        lv_width = '215.9'.
        lv_height = '355.6'.
    ENDCASE.
    IF ms_head-orientation = `L`.
      lv_swap = lv_width.
      lv_width = lv_height.
      lv_height = lv_swap.
    ENDIF.
    LOOP AT mt_element ASSIGNING <element>.
      " of an element of a block the y counts from the top of the block
      IF <element>-block IS NOT INITIAL
          OR ( ms_head-absolute = abap_false AND <element>-fixed = abap_false
               AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-rect ).
        CONTINUE.
      ENDIF.
      IF <element>-x < 0 OR <element>-y < 0 OR <element>-x + <element>-w > lv_width
          OR ( <element>-y + <element>-h > lv_height AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-table
               AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-repeat
               AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-html ).
        CLEAR ls_problem.
        ls_problem-element = sy-tabix.
        ls_problem-text = |Stands outside the page of { lv_width } x { lv_height } mm|.
        ls_problem-info = <element>-name.
        ls_problem-icon = `sap-icon://resize`.
        INSERT ls_problem INTO TABLE mt_problem.
      ENDIF.
    ENDLOOP.

    " what is not printed for now is easily forgotten
    LOOP AT mt_element ASSIGNING <element> WHERE hidden = abap_true.
      CLEAR ls_problem.
      ls_problem-element = sy-tabix.
      ls_problem-text = `Hidden: the form has it, the printout does not`.
      ls_problem-info = <element>-name.
      ls_problem-icon = `sap-icon://hide`.
      INSERT ls_problem INTO TABLE mt_problem.
    ENDLOOP.

    mv_problem_text = `Check`.
    IF mt_problem IS NOT INITIAL.
      mv_problem_text = |Check ({ lines( mt_problem ) })|.
    ENDIF.

  ENDMETHOD.

  METHOD popup_check.

    DATA popup TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA dialog TYPE REF TO /z2ui5/cl_ui5_view_builder.

    popup = /z2ui5/cl_ui5_view_builder=>factory( ).
    dialog = popup->ele( n = `FragmentDefinition` ns = `core`
        )->a( n = `xmlns`      v = `sap.m`
        )->a( n = `xmlns:core` v = `sap.ui.core`
        )->ele( `Dialog`
            )->a( n = `afterClose`   v = client->_event( `POPUP_CLOSED` )
            )->a( n = `title`        v = `Check: what to look at before the form is exported`
            )->a( n = `contentWidth` v = `40rem` ).

    " a click on a row goes to the element, the class or the form
    dialog->ele( `List`
        )->a( n = `items`      v = client->_bind( mt_problem )
        )->a( n = `noDataText` v = `Nothing to report: the form names only what its class declares`
        )->ele( `items`
            )->tag( `StandardListItem`
                )->a( n = `title`       v = `{TEXT}`
                )->a( n = `description` v = `{INFO}`
                )->a( n = `icon`        v = `{ICON}`
                )->a( n = `wrapping`    v = `true`
                )->a( n = `type`        v = `Navigation`
                )->a( n = `press`       v = client->_event(
                                              val = `CHECK_GO`
                                              arg = `$event.getSource().getBindingContext().getPath().split('/').pop()` ) ).

    dialog->ele( `endButton`
        )->tag( `Button`
            )->a( n = `text`  v = `Close`
            )->a( n = `press` v = client->follow_up_action( /z2ui5/if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD popup_sample.

    DATA popup TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA dialog TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA table TYPE REF TO /z2ui5/cl_ui5_view_builder.

    popup = /z2ui5/cl_ui5_view_builder=>factory( ).
    dialog = popup->ele( n = `FragmentDefinition` ns = `core`
        )->a( n = `xmlns`      v = `sap.m`
        )->a( n = `xmlns:core` v = `sap.ui.core`
        )->ele( `Dialog`
            )->a( n = `afterClose`    v = client->_event( `POPUP_CLOSED` )
            )->a( n = `title`         v = `Sample values: what the printout is made with`
            )->a( n = `contentWidth`  v = `40rem`
            )->a( n = `contentHeight` v = `30rem` ).

    dialog->tag( `MessageStrip`
        )->a( n = `text`     v = `A long name, a large amount: type what the form has to cope with. The values are the editor's - a program prints the form with its own. Of a table the value is the number of its rows - 40 show what a page break does.`
        )->a( n = `type`     v = `Information`
        )->a( n = `showIcon` v = `true`
        )->a( n = `class`    v = `sapUiTinyMargin` ).

    table = dialog->ele( `Table`
        )->a( n = `items`      v = client->_bind( mt_sample )
        )->a( n = `noDataText` v = `The class declares no value` ).
    table->ele( `columns`
        )->ele( `Column`
            )->tag( `Text`
                )->a( n = `text` v = `Field`
        )->end(
        )->ele( `Column`
            )->tag( `Text`
                )->a( n = `text` v = `Value` ).
    table->ele( `items`
        )->ele( `ColumnListItem`
            )->ele( `cells`
                )->tag( `Text`
                    )->a( n = `text` v = `{PATH}`
                )->tag( `Input`
                    )->a( n = `value` v = `{VALUE}` ).

    " the data of a real document: what a program has, as JSON
    DATA temp33 TYPE xsdboolean.
    temp33 = boolc( mv_sample_json IS NOT INITIAL ).
    dialog->ele( `Panel`
        )->a( n = `headerText` v = `The data of a real document, as JSON`
        )->a( n = `expandable` v = `true`
        )->a( n = `expanded`   b = temp33
        )->tag( `Text`
            )->a( n = `text` t = `An object with the attributes of the class as its names: values, structures as objects, tables as arrays of ` &&
                                  `objects. It replaces the sample values and the rows of the tables; what is typed above goes on top. ` &&
                                  `The editor reads the text and nothing else - no class is created, nothing is read from a system.`
        )->tag( `TextArea`
            )->a( n = `value`       v = client->_bind( mv_sample_json )
            )->a( n = `placeholder` v = `\{ "VBELN": "80004711", "T_ITEMS": [ \{ "POSNR": 10, "ARKTX": "Hexagon nut M8" \} ] \}`
            )->a( n = `rows`        v = `8`
            )->a( n = `width`       v = `100%`
            )->a( n = `wrapping`    v = `Off` ).

    dialog->ele( `buttons`
        )->tag( `Button`
            )->a( n = `text`  v = `Apply`
            )->a( n = `type`  v = `Emphasized`
            )->a( n = `press` v = client->_event( `SAMPLE_APPLY` )
        )->tag( `Button`
            )->a( n = `text`    v = `Reset`
            )->a( n = `tooltip` v = `Back to the values the editor makes for the class`
            )->a( n = `press`   v = client->_event( `SAMPLE_RESET` )
        )->tag( `Button`
            )->a( n = `text`  v = `Cancel`
            )->a( n = `press` v = client->follow_up_action( /z2ui5/if_client=>cs_event-popup_close ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD popup_column.

    DATA popup TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA dialog TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA form TYPE REF TO /z2ui5/cl_ui5_view_builder.
    DATA lv_row TYPE string.

    IF index < 1 OR index > lines( mt_column ).
      RETURN.
    ENDIF.
    mv_column = index.
    mv_popup = abap_true.
    " the row of the bound columns the dialog works on
    lv_row = replace( val  = client->_bind( mt_column )
                      sub  = `}`
                      with = |/{ index - 1 }/| ).

    popup = /z2ui5/cl_ui5_view_builder=>factory( ).
    FIELD-SYMBOLS <temp660> LIKE LINE OF mt_column.
    DATA temp661 LIKE sy-tabix.
    temp661 = sy-tabix.
    READ TABLE mt_column INDEX index ASSIGNING <temp660>.
    sy-tabix = temp661.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    dialog = popup->ele( n = `FragmentDefinition` ns = `core`
        )->a( n = `xmlns`      v = `sap.m`
        )->a( n = `xmlns:core` v = `sap.ui.core`
        )->a( n = `xmlns:f`    v = `sap.ui.layout.form`
        )->ele( `Dialog`
            )->a( n = `afterClose`   v = client->_event( `POPUP_CLOSED` )
            )->a( n = `title`        t = |Column { <temp660>-name }: its values as barcodes|
            )->a( n = `contentWidth` v = `26rem` ).
    form = dialog->ele( n = `SimpleForm` ns = `f`
        )->a( n = `editable` v = `true`
        )->a( n = `layout`   v = `ResponsiveGridLayout`
        )->ele( n = `content` ns = `f` ).

    form->tag( `Label`
        )->a( n = `text` v = `Printed as` ).
    form->ele( `Select`
        )->a( n = `selectedKey` v = |{ lv_row }SYMBOLOGY\}|

        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = ``
            )->a( n = `text` v = `Text`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = zabaputil_cl_util_pdf_barcode=>cs_type-code128
            )->a( n = `text` v = `Code 128`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = zabaputil_cl_util_pdf_barcode=>cs_type-ean13
            )->a( n = `text` v = `EAN-13`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = zabaputil_cl_util_pdf_barcode=>cs_type-qr
            )->a( n = `text` v = `QR code`
        )->tag( n = `Item` ns = `core`
            )->a( n = `key`  v = zabaputil_cl_util_pdf_barcode=>cs_type-datamatrix
            )->a( n = `text` v = `Data Matrix` ).
    form->tag( `Label`
        )->a( n = `text` v = `Height (mm)`
        )->tag( `Input`
            )->a( n = `value`   v = |{ lv_row }HEIGHT\}|
            )->a( n = `type`    v = `Number`
            )->a( n = `tooltip` v = `The height of the bars; of a QR or Data Matrix code its side` ).

    dialog->ele( `beginButton`
        )->tag( `Button`
            )->a( n = `text`  v = `OK`
            )->a( n = `type`  v = `Emphasized`
            )->a( n = `press` v = client->_event( `COLUMN_OK` ) ).

    client->popup_display( popup->stringify( ) ).

  ENDMETHOD.

  METHOD column_drop.

    DATA lv_target TYPE i.
    FIELD-SYMBOLS <element> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_column TYPE zabaputil_cl_util_pdf_form=>ty_s_column.

    IF mv_selected < 1 OR mv_selected > lines( mt_element ).
      RETURN.
    ENDIF.
    READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
    IF from < 1 OR from > lines( <element>-t_column ) OR to < 1 OR to > lines( <element>-t_column ) OR from = to.
      RETURN.
    ENDIF.

    lv_target = to.
    IF position = `After`.
      lv_target = to + 1.
    ENDIF.
    IF from < lv_target.
      lv_target = lv_target - 1.
    ENDIF.
    FIELD-SYMBOLS <temp662> LIKE LINE OF <element>-t_column.
    DATA temp663 LIKE sy-tabix.
    temp663 = sy-tabix.
    READ TABLE <element>-t_column INDEX from ASSIGNING <temp662>.
    sy-tabix = temp663.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_column = <temp662>.
    DELETE <element>-t_column INDEX from.
    INSERT ls_column INTO <element>-t_column INDEX lv_target.

  ENDMETHOD.

  METHOD form.

    " what is not on screen first, then what is
    result = ms_form_rest.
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
    result-data_class = zabaputil_cl_util_pdf_source=>class_name( mv_definition ).
    result-absolute = ms_head-absolute.
    result-header_area-left = ms_head-header_left.
    result-header_area-center = ms_head-header_center.
    result-header_area-right = ms_head-header_right.
    result-footer_area-left = ms_head-footer_left.
    result-footer_area-center = ms_head-footer_center.
    result-footer_area-right = ms_head-footer_right.
    result-first_page = ms_head-first_page.
    result-header_first-left = ms_head-first_header_left.
    result-header_first-center = ms_head-first_header_center.
    result-header_first-right = ms_head-first_header_right.
    result-footer_first-left = ms_head-first_footer_left.
    result-footer_first-center = ms_head-first_footer_center.
    result-footer_first-right = ms_head-first_footer_right.
    result-space_before = ms_head-space_before.
    result-space_after = ms_head-space_after.
    result-keep_lines = ms_head-keep_lines.
    result-pdfa = ms_head-pdfa.
    result-rtl = ms_head-rtl.
    result-t_element = mt_element.

  ENDMETHOD.

  METHOD form_set.

    form_take( val ).
    mv_selected = 0.
    IF mt_element IS NOT INITIAL.
      mv_selected = 1.
    ENDIF.
    refresh( ).

  ENDMETHOD.

  METHOD form_take.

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
    ms_head-absolute = val-absolute.
    ms_head-header_left = val-header_area-left.
    ms_head-header_center = val-header_area-center.
    ms_head-header_right = val-header_area-right.
    ms_head-footer_left = val-footer_area-left.
    ms_head-footer_center = val-footer_area-center.
    ms_head-footer_right = val-footer_area-right.
    ms_head-first_page = val-first_page.
    ms_head-first_header_left = val-header_first-left.
    ms_head-first_header_center = val-header_first-center.
    ms_head-first_header_right = val-header_first-right.
    ms_head-first_footer_left = val-footer_first-left.
    ms_head-first_footer_center = val-footer_first-center.
    ms_head-first_footer_right = val-footer_first-right.
    ms_head-space_before = val-space_before.
    ms_head-space_after = val-space_after.
    ms_head-keep_lines = val-keep_lines.
    ms_head-pdfa = val-pdfa.
    ms_head-rtl = val-rtl.
    ms_form_rest = val.
    CLEAR ms_form_rest-t_element.
    mt_element = val-t_element.

  ENDMETHOD.

  METHOD form_paste.
    DATA lx_paste TYPE REF TO zabaputil_cx_util_pdf_error.

    TRY.
        zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( mv_paste ) ).
      CATCH zabaputil_cx_util_pdf_error INTO lx_paste.
        client->message_box_display( text = lx_paste
                                     type = `error` ).
        RETURN.
    ENDTRY.
    client->popup_destroy( ).
    mv_popup = abap_false.
    form_source( mv_paste ).
    view_display( ).

  ENDMETHOD.

  METHOD form_source.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_definition TYPE string.

    TRY.
        ls_form = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( val ) ).
      CATCH zabaputil_cx_util_pdf_error.
        RETURN.
    ENDTRY.

    " a class: its definition is the model from now on, and its
    " implementation is kept for the export. A method or a text alone is a
    " form for the class that is there
    lv_definition = zabaputil_cl_util_pdf_source=>definition( val ).
    IF lv_definition IS NOT INITIAL.
      mv_definition = lv_definition.
      mv_implementation = zabaputil_cl_util_pdf_source=>implementation( val ).
    ENDIF.
    form_set( ls_form ).
    undo_reset( ).
    result = abap_true.

  ENDMETHOD.

  METHOD draft_store.

    ms_draft-type = cs_draft-type.
    ms_draft-prefix = cs_draft-prefix.
    ms_draft-key = cs_draft-key.
    ms_draft-value = code( ).
    DATA temp664 TYPE string_table.
    CLEAR temp664.
    DATA temp73 LIKE LINE OF temp664.
    temp73 = |${ client->_bind( ms_draft ) }|.
    INSERT temp73 INTO TABLE temp664.
    client->follow_up_action( val   = /z2ui5/if_client=>cs_event-store_data
                              t_arg = temp664 ).

  ENDMETHOD.

  METHOD draft_restore.

    " the draft is what the editor shows already, or nothing a form is made of
    IF val IS INITIAL OR val = code( ).
      RETURN.
    ENDIF.
    IF form_source( val ) = abap_false.
      RETURN.
    ENDIF.
    ms_draft-value = val.
    client->message_toast_display( `The form of your last session is back - Samples and New start another one` ).
    view_display( ).

  ENDMETHOD.

  METHOD layout_switch.

    FIELD-SYMBOLS <data> TYPE any.
    DATA ls_flow TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lr_data TYPE REF TO data.
    DATA ls_drawn TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lx_layout TYPE REF TO zabaputil_cx_util_pdf_error.
    FIELD-SYMBOLS <element> LIKE LINE OF mt_element.

    " the checkbox has set the new layout already
    IF ms_head-absolute = abap_true.
      " on the canvas every element of the flow where the flow put it - laid
      " out with the sample values, as the preview printed it
      ls_flow = form( ).
      ls_flow-absolute = abap_false.
      lr_data = sample( ).
      TRY.
          IF lr_data IS BOUND.
            ASSIGN lr_data->* TO <data>.
            ls_drawn = zabaputil_cl_util_pdf_form=>to_absolute( val  = ls_flow
                                                             data = <data> ).
          ELSE.
            ls_drawn = zabaputil_cl_util_pdf_form=>to_absolute( ls_flow ).
          ENDIF.
          mt_element = ls_drawn-t_element.
        CATCH zabaputil_cx_util_pdf_error INTO lx_layout.
          client->message_toast_display( lx_layout->get_text( ) ).
      ENDTRY.
    ELSE.
      " the flow runs down the page: what stood higher comes first, and
      " what was on every page stays there, at its position
      SORT mt_element STABLE BY y.
      LOOP AT mt_element ASSIGNING <element> WHERE every_page = abap_true.
        <element>-fixed = abap_true.
      ENDLOOP.
    ENDIF.

    mv_selected = 0.
    IF mt_element IS NOT INITIAL.
      mv_selected = 1.
    ENDIF.

  ENDMETHOD.

  METHOD image_upload.

    DATA lv_mm TYPE p LENGTH 8 DECIMALS 2.
    FIELD-SYMBOLS <element> TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA lv_bytes TYPE xstring.
    DATA lo_image TYPE REF TO zabaputil_cl_util_pdf_image.
    DATA lx_image TYPE REF TO zabaputil_cx_util_pdf_error.

    IF mv_selected < 1 OR mv_selected > lines( mt_element ) OR mv_upload IS INITIAL.
      RETURN.
    ENDIF.
    READ TABLE mt_element INDEX mv_selected ASSIGNING <element>.
    IF <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-image.
      client->message_toast_display( `Select an image to put the file into` ).
      RETURN.
    ENDIF.

    " data:image/png;base64,... - what the form prints is what it carries
    lv_bytes = zabaputil_cl_util_pdf_context=>conv_decode_x_base64( substring_after( val = mv_upload
                                                                                  sub = `base64,` ) ).
    CLEAR mv_upload.
    TRY.
        CREATE OBJECT lo_image EXPORTING content = lv_bytes resource = `Im1`.
      CATCH zabaputil_cx_util_pdf_error INTO lx_image.
        client->message_box_display( text = |{ mv_upload_name }: { lx_image->get_text( ) }|
                                     type = `error` ).
        RETURN.
    ENDTRY.
    <element>-image = lv_bytes.
    CLEAR <element>-source.
    IF <element>-name IS INITIAL OR <element>-name = `Image`.
      <element>-name = mv_upload_name.
    ENDIF.

    " as large as a screen would show it, at most as wide as 60 mm, and as
    " high as its proportions make it
    IF lo_image->width( ) > 0.
      lv_mm = lo_image->width( ) * 254 / 960.
      IF lv_mm > 60.
        lv_mm = 60.
      ENDIF.
      <element>-w = lv_mm.
      <element>-h = lv_mm * lo_image->height( ) / lo_image->width( ).
    ENDIF.

  ENDMETHOD.

  METHOD form_upload.
    DATA lv_bytes TYPE xstring.
    DATA lo_pdf TYPE REF TO zabaputil_cl_util_pdf.
    DATA lx_file TYPE REF TO cx_root.

    IF mv_upload IS INITIAL.
      RETURN.
    ENDIF.
    lv_bytes = zabaputil_cl_util_pdf_context=>conv_decode_x_base64( substring_after( val = mv_upload
                                                                                  sub = `base64,` ) ).
    CLEAR mv_upload.

    " what the form cannot use is refused here, not when it prints
    TRY.
        lo_pdf = zabaputil_cl_util_pdf=>create( ).
        IF kind = `FONT`.
          lo_pdf->font_ttf( lv_bytes ).
        ELSE.
          lo_pdf->import_page( lv_bytes ).
        ENDIF.
      CATCH cx_root INTO lx_file.
        client->message_box_display( text = |{ mv_upload_name }: { lx_file->get_text( ) }|
                                     type = `error` ).
        RETURN.
    ENDTRY.

    CASE kind.
      WHEN `FONT`.
        ms_form_rest-fallback_font = lv_bytes.
      WHEN `BACKGROUND`.
        ms_form_rest-background = lv_bytes.
      WHEN `BACKGROUND_FIRST`.
        ms_form_rest-background_first = lv_bytes.
    ENDCASE.

  ENDMETHOD.

  METHOD html_info.

    result = zabaputil_cl_util_pdf_html=>plain_text( val ).
    IF result CS |\n|.
      result = substring_before( val = result
                                 sub = |\n| ).
    ENDIF.
    IF strlen( result ) > 60.
      result = |{ substring( val = result
                             len = 60 ) }...|.
    ENDIF.
    IF result IS INITIAL.
      result = `HTML - empty`.
    ENDIF.

  ENDMETHOD.

  METHOD names_text.

    result = concat_lines_of( table = val
                              sep   = `, ` ).

  ENDMETHOD.

  METHOD text_names.

    DATA lt_part TYPE string_table.
    DATA lv_part LIKE LINE OF lt_part.

    SPLIT replace( val  = val
                   sub  = ` `
                   with = `,`
                   occ  = 0 ) AT `,` INTO TABLE lt_part.
    LOOP AT lt_part INTO lv_part.
      lv_part = to_upper( condense( lv_part ) ).
      DATA temp666 LIKE sy-subrc.
      IF lv_part IS NOT INITIAL.
        READ TABLE result WITH KEY table_line = lv_part TRANSPORTING NO FIELDS.
        temp666 = sy-subrc.
      ENDIF.
      IF lv_part IS NOT INITIAL AND NOT temp666 = 0.
        INSERT lv_part INTO TABLE result.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD unknown_of.

    DATA lv_text TYPE string.

    DATA ls_unknown LIKE LINE OF mt_unknown.
    LOOP AT mt_unknown INTO ls_unknown WHERE element = index.
      CASE ls_unknown-part.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-source.
          DATA temp667 TYPE string.
          IF ls_unknown-name IS INITIAL.
            temp667 = `no table`.
          ELSE.
            temp667 = to_upper( ls_unknown-name ).
          ENDIF.
          lv_text = temp667.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-column.
          FIELD-SYMBOLS <temp668> LIKE LINE OF mt_element.
          DATA temp669 LIKE sy-tabix.
          temp669 = sy-tabix.
          READ TABLE mt_element INDEX index ASSIGNING <temp668>.
          sy-tabix = temp669.
          IF sy-subrc <> 0.
            ASSERT 1 = 0.
          ENDIF.
          lv_text = |{ to_upper( <temp668>-source ) }-{ to_upper( ls_unknown-name ) }|.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-condition.
          lv_text = |condition { to_upper( ls_unknown-name ) }|.
        WHEN zabaputil_cl_util_pdf_form=>cs_part-block.
          lv_text = |no REPEAT { ls_unknown-name }|.
        WHEN OTHERS.
          lv_text = to_upper( ls_unknown-name ).
      ENDCASE.
      DATA temp670 LIKE sy-subrc.
      READ TABLE result WITH KEY table_line = lv_text TRANSPORTING NO FIELDS.
      temp670 = sy-subrc.
      IF NOT temp670 = 0.
        INSERT lv_text INTO TABLE result.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.
  METHOD code.

    DATA li_data TYPE REF TO zabaputil_if_util_pdf_data.

    " the class is what names the form: its text does not
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_text TYPE string.
    DATA lv_interface TYPE string.
    DATA lv_source LIKE mv_definition.
    ls_form = form( ).
    CLEAR ls_form-name.
    CLEAR ls_form-data_class.
    lv_text = zabaputil_cl_util_pdf_form=>stringify( ls_form ).

    " the name of the interface from a reference typed with it: in a renamed
    " installation it is the renamed interface
    lv_interface = zabaputil_cl_util_pdf_context=>rtti_get_ref_type_name( li_data ).

    " no class in the editor: one for the fields the form names
    IF zabaputil_cl_util_pdf_source=>class_name( mv_definition ) IS INITIAL.
      result = zabaputil_cl_util_pdf_source=>class_of_form( name      = c_class
                                                   interface = lv_interface
                                                   form      = ls_form
                                                   text      = lv_text ).
      RETURN.
    ENDIF.

    " the definition as it is on screen, and behind it the implementation
    " that was imported with it - or none, and one is written
    lv_source = mv_definition.
    IF mv_implementation IS NOT INITIAL.
      lv_source = |{ mv_definition }\n\n\n{ mv_implementation }|.
    ENDIF.
    result = zabaputil_cl_util_pdf_source=>with_form( val       = lv_source
                                             text      = lv_text
                                             interface = lv_interface ).

  ENDMETHOD.

  METHOD call.

    DATA lo_form TYPE REF TO zabaputil_cl_util_pdf_form.

    " the class that prints, by its name in this installation
    DATA lv_form_class TYPE string.
    lv_form_class = to_lower( zabaputil_cl_util_pdf_context=>rtti_get_ref_type_name( lo_form ) ).
    result = zabaputil_cl_util_pdf_source=>call_example( val        = code( )
                                                form_class = lv_form_class
                                                classic    = classic ).

    " an archive file can be an e-invoice: the document before the file,
    " with the invoice as XML attached - which the program makes
    IF ms_head-pdfa = abap_true AND classic = abap_false AND result IS NOT INITIAL.
      result = result &&
               |\n" an e-invoice (ZUGFeRD / Factur-X): the CII XML of the invoice attached\n| &&
               |DATA(lo_pdf) = { lv_form_class }=>build( val  = { lv_form_class }=>form_of( lo_form )\n| &&
               |                                       data = lo_form ).\n| &&
               |lo_pdf->attach_invoice( lv_invoice_xml ).\n| &&
               |lv_pdf = lo_pdf->render( ).\n|.
    ENDIF.

  ENDMETHOD.

  METHOD model_init.

    mv_tab = `CLASS`.
    pane_set( `ELEMENT` ).
    sample_set( /z2ui5/cl_pdf_samples=>cs_id-delivery ).

  ENDMETHOD.

  METHOD sample_set.

    " a sample is the source of a class that exists nowhere: its definition
    " into the editor, its form on screen
    mv_definition = /z2ui5/cl_pdf_samples=>definition( id ).
    CLEAR mv_implementation.
    form_set( /z2ui5/cl_pdf_samples=>form( id ) ).
    undo_reset( ).

  ENDMETHOD.

ENDCLASS.
