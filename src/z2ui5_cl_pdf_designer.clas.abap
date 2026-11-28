CLASS z2ui5_cl_pdf_designer DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    " The canvas of the form editor as an element of a view: the custom
    " control z2ui5_ccc.pdf.Designer, which draws the elements of an
    " absolute form (z2ui5_cl_pdf_form=>ty_s_form-absolute) with pdfme and
    " lets the user move, resize, add and remove them.
    "
    " The control and the library it draws with are served by the BSP
    " Z2UI5_CCC of this repository (src/01, generated from app/webapp). Its
    " first segment is a resourceRoot the abap2UI5 frontend reserves in its
    " manifest.json, which is what makes the BSP findable:
    "
    "   "sap.ui5": { "resourceRoots": { "z2ui5_ccc": "../z2ui5_ccc/" } }
    "
    " so z2ui5_ccc/pdf/Designer is served from
    " /sap/bc/ui5_ui5/sap/z2ui5_ccc/pdf/Designer.js.

    "! XML namespace prefix of the control
    CONSTANTS c_ns TYPE string VALUE `pdf`.
    "! UI5 module namespace the prefix resolves to
    CONSTANTS c_ns_uri TYPE string VALUE `z2ui5_ccc.pdf`.

    "! Declare the namespace of the control on the root of a view - once,
    "! and only on a view that shows the canvas: a view that names the
    "! namespace asks the system for the BSP
    "! @parameter view   | the builder positioned at the root element
    "! @parameter result | the unchanged view builder, for chaining
    CLASS-METHODS xmlns
      IMPORTING
        view          TYPE REF TO z2ui5_cl_ui5_view_builder
      RETURNING
        VALUE(result) TYPE REF TO z2ui5_cl_ui5_view_builder.

    "! The canvas as a child of the element the builder points at. Every
    "! parameter is a binding or an event, as client->_bind( ) and
    "! client->_event( ) return them.
    "! @parameter view     | the builder positioned at the parent element
    "! @parameter form     | a structure with FORMAT, ORIENTATION and the four
    "!                       MARGIN_ fields of the form
    "! @parameter elements | the elements as flat rows
    "!                       (z2ui5_cl_pdf_editor=>ty_t_design); the control
    "!                       writes what the user drew back into them
    "! @parameter values   | rows of PATH and VALUE: what a placeholder shows
    "! @parameter change   | raised when the user changed the drawing
    "! @parameter result   | the unchanged view builder, for chaining
    CLASS-METHODS render
      IMPORTING
        view          TYPE REF TO z2ui5_cl_ui5_view_builder
        form          TYPE string
        elements      TYPE string
        values        TYPE string OPTIONAL
        change        TYPE string OPTIONAL
      RETURNING
        VALUE(result) TYPE REF TO z2ui5_cl_ui5_view_builder.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS z2ui5_cl_pdf_designer IMPLEMENTATION.

  METHOD xmlns.

    view->a( n = |xmlns:{ c_ns }|
             v = c_ns_uri ).
    result = view.

  ENDMETHOD.

  METHOD render.

    DATA(control) = view->ele( n  = `Designer`
                               ns = c_ns ).
    control->a( n = `form`
                v = form ).
    control->a( n = `elements`
                v = elements ).
    " an attribute the caller left out would override the control's default
    " with an empty string
    IF values IS NOT INITIAL.
      control->a( n = `values`
                  v = values ).
    ENDIF.
    IF change IS NOT INITIAL.
      control->a( n = `change`
                  v = change ).
    ENDIF.
    result = view.

  ENDMETHOD.

ENDCLASS.
