CLASS z2ui5_cl_pdf_source DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    " The class of a form as source code: read, and written again.
    "
    " A form is a class that implements z2ui5_if_pdf_data - its public
    " attributes are the data, its method get( ) returns the form as text.
    " Where the class exists, the editor asks the class. Where it does not -
    " another system, the editor without a system - the source is all there
    " is, and somebody pastes it: this class finds in it the name of the
    " class, the fields a form can name (from the declarations of its public
    " section) and the text of the form (from the literals of get( )), and
    " puts a changed form back into the source.
    "
    " It reads declarations, not ABAP: DATA and TYPES with TYPE, BEGIN OF /
    " END OF and TABLE OF, in chains or one by one. A type the source does
    " not declare - a data element, a type of another class - is a value.

    "! The name of the class a source defines, in upper case; empty when the
    "! text is no class
    CLASS-METHODS class_name
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string.

    "! What a form can name: the public instance attributes of the class,
    "! as z2ui5_cl_pdf_form=>fields( ) lists them for an instance
    CLASS-METHODS fields
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_t_field.

    "! The text of the form in what somebody copied: the literals of the
    "! method get( ) of a class or of that method alone, or the text itself
    CLASS-METHODS form_text
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string.

    "! The method get( ) that returns a text
    "! @parameter text      | the text of a form (z2ui5_cl_pdf_form=>stringify)
    "! @parameter interface | the interface the method belongs to
    CLASS-METHODS method_get
      IMPORTING
        text          TYPE string
        interface     TYPE string
      RETURNING
        VALUE(result) TYPE string.

    "! The source of a class with another form: its method get( ) returns
    "! the text - replaced where the class has it, added where it does not
    "! @parameter val       | the source of the class
    "! @parameter text      | the text of the form
    "! @parameter interface | the interface, for a class that does not name it
    CLASS-METHODS with_form
      IMPORTING
        val           TYPE string
        text          TYPE string
        interface     TYPE string
      RETURNING
        VALUE(result) TYPE string.

  PROTECTED SECTION.

  PRIVATE SECTION.

    " the characters of one literal, and the literals of one statement:
    " lines that fit a screen, statements a compiler takes
    CONSTANTS c_width TYPE i VALUE 100.
    CONSTANTS c_lines TYPE i VALUE 100.

    CONSTANTS c_name_characters TYPE string VALUE `ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_/`.

    " what the declarations of a class say, as far as a form needs it
    CONSTANTS:
      BEGIN OF cs_kind,
        structure TYPE string VALUE `S`,
        table     TYPE string VALUE `T`,
        alias     TYPE string VALUE `A`,
      END OF cs_kind.

    TYPES:
      BEGIN OF ty_s_type,
        name TYPE string,
        kind TYPE string,
        "! of a table the type of its rows, of an alias the type it names
        ref  TYPE string,
      END OF ty_s_type.
    TYPES ty_t_type TYPE STANDARD TABLE OF ty_s_type WITH EMPTY KEY.

    TYPES:
      BEGIN OF ty_s_component,
        owner TYPE string,
        name  TYPE string,
        type  TYPE string,
      END OF ty_s_component.
    TYPES ty_t_component TYPE STANDARD TABLE OF ty_s_component WITH EMPTY KEY.

    TYPES:
      BEGIN OF ty_s_declared,
        t_type      TYPE ty_t_type,
        t_component TYPE ty_t_component,
        "! the attributes, with the class as their owner
        t_attribute TYPE ty_t_component,
      END OF ty_s_declared.

    " where the method get( ) is in a source
    TYPES:
      BEGIN OF ty_s_method,
        found TYPE abap_bool,
        "! behind the period of METHOD ...~get.
        body  TYPE i,
        "! at ENDMETHOD
        end   TYPE i,
      END OF ty_s_method.

    "! The public section of the class a source defines, in upper case
    CLASS-METHODS public_section
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string.

    "! Source as statements: without comments, a chain as the statements it
    "! stands for, one blank between two words
    CLASS-METHODS statements
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string_table.

    CLASS-METHODS declared
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE ty_s_declared.

    "! The type a declaration names behind TYPE; a table type of its own is
    "! added to the types
    CLASS-METHODS type_of
      IMPORTING
        tokens        TYPE string_table
      CHANGING
        declared      TYPE ty_s_declared
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS fields_of
      IMPORTING
        declared TYPE ty_s_declared
        type     TYPE string
        path     TYPE string
        depth    TYPE i
      CHANGING
        result   TYPE z2ui5_cl_pdf_form=>ty_t_field.

    "! A type as the source declares it: an alias followed to what it names.
    "! Empty for a type the source does not declare
    CLASS-METHODS resolve
      IMPORTING
        declared      TYPE ty_s_declared
        type          TYPE string
      RETURNING
        VALUE(result) TYPE ty_s_type.

    CLASS-METHODS method_find
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE ty_s_method.

    "! The statements that return a text: result = `...` && `...`.
    CLASS-METHODS literals
      IMPORTING
        text          TYPE string
      RETURNING
        VALUE(result) TYPE string.

    "! The text the literals of a source make
    CLASS-METHODS literal_text
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE string.

ENDCLASS.


CLASS z2ui5_cl_pdf_source IMPLEMENTATION.

  METHOD class_name.

    DATA lv_from TYPE i.

    " CLASS name DEFINITION - the word in front of the first DEFINITION that
    " has CLASS in front of it
    DATA(lv_upper) = to_upper( val ).
    DO 20 TIMES.
      DATA(lv_at) = find( val = lv_upper
                          sub = ` DEFINITION`
                          off = lv_from ).
      IF lv_at < 0.
        RETURN.
      ENDIF.
      lv_from = lv_at + 1.

      DATA(lv_before) = substring( val = lv_upper
                                   len = lv_at ).
      DATA(lv_class) = find( val = lv_before
                             sub = `CLASS `
                             occ = -1 ).
      IF lv_class < 0.
        CONTINUE.
      ENDIF.
      DATA(lv_name) = condense( substring( val = lv_before
                                           off = lv_class + 6 ) ).
      IF lv_name IS NOT INITIAL AND lv_name CO c_name_characters.
        result = lv_name.
        RETURN.
      ENDIF.
    ENDDO.

  ENDMETHOD.

  METHOD public_section.

    DATA(lv_name) = class_name( val ).
    IF lv_name IS INITIAL.
      RETURN.
    ENDIF.

    DATA(lv_upper) = to_upper( val ).
    DATA(lv_start) = find( val = lv_upper
                           sub = `PUBLIC SECTION` ).
    IF lv_start < 0.
      RETURN.
    ENDIF.
    lv_start = lv_start + 14.

    " it ends where the next section starts, or the definition
    DATA(lv_end) = strlen( lv_upper ).
    DATA(lt_end) = VALUE string_table( ( `PROTECTED SECTION` ) ( `PRIVATE SECTION` ) ( `ENDCLASS` ) ).
    LOOP AT lt_end INTO DATA(lv_word).
      DATA(lv_at) = find( val = lv_upper
                          sub = lv_word
                          off = lv_start ).
      IF lv_at >= 0 AND lv_at < lv_end.
        lv_end = lv_at.
      ENDIF.
    ENDLOOP.

    result = substring( val = lv_upper
                        off = lv_start
                        len = lv_end - lv_start ).

  ENDMETHOD.

  METHOD statements.

    DATA lv_statement TYPE string.
    DATA lv_quote     TYPE string.
    DATA lv_character TYPE string.
    DATA lt_raw       TYPE string_table.

    DATA(lv_line_feed) = |\n|.
    SPLIT val AT lv_line_feed INTO TABLE DATA(lt_line).
    LOOP AT lt_line INTO DATA(lv_line).
      " a line that starts with * is a comment
      IF lv_line IS INITIAL OR substring( val = lv_line
                                          len = 1 ) = `*`.
        CONTINUE.
      ENDIF.

      " character by character: a period ends a statement and a quotation
      " mark starts a comment - unless they are inside a literal
      DATA(lv_length) = strlen( lv_line ).
      DO lv_length TIMES.
        lv_character = substring( val = lv_line
                                  off = sy-index - 1
                                  len = 1 ).
        IF lv_quote IS NOT INITIAL.
          IF lv_character = lv_quote.
            CLEAR lv_quote.
          ENDIF.
        ELSEIF lv_character = `'` OR lv_character = '`' OR lv_character = `|`.
          lv_quote = lv_character.
        ELSEIF lv_character = `"`.
          EXIT.
        ELSEIF lv_character = `.`.
          INSERT lv_statement INTO TABLE lt_raw.
          CLEAR lv_statement.
          CONTINUE.
        ENDIF.
        lv_statement = lv_statement && lv_character.
      ENDDO.
      " a literal ends with its line, and a line break is a blank
      CLEAR lv_quote.
      lv_statement = lv_statement && ` `.
    ENDLOOP.

    LOOP AT lt_raw INTO lv_statement.
      lv_statement = condense( translate( val  = lv_statement
                                          from = |\r\t|
                                          to   = `  ` ) ).
      IF lv_statement IS INITIAL.
        CONTINUE.
      ENDIF.

      " DATA: a TYPE i, b TYPE string - a statement per part
      DATA(lv_colon) = find( val = lv_statement
                             sub = `:` ).
      IF lv_colon > 0.
        DATA(lv_keyword) = condense( substring( val = lv_statement
                                                len = lv_colon ) ).
        IF lv_keyword CO `ABCDEFGHIJKLMNOPQRSTUVWXYZ-`.
          DATA(lv_parts) = substring( val = lv_statement
                                      off = lv_colon + 1 ).
          SPLIT lv_parts AT `,` INTO TABLE DATA(lt_part).
          LOOP AT lt_part INTO DATA(lv_part).
            lv_part = condense( lv_part ).
            IF lv_part IS NOT INITIAL.
              INSERT |{ lv_keyword } { lv_part }| INTO TABLE result.
            ENDIF.
          ENDLOOP.
          CONTINUE.
        ENDIF.
      ENDIF.
      INSERT lv_statement INTO TABLE result.
    ENDLOOP.

  ENDMETHOD.

  METHOD declared.

    DATA lt_open TYPE string_table.
    DATA lv_name TYPE string.
    DATA lv_type TYPE string.

    LOOP AT statements( public_section( val ) ) INTO DATA(lv_statement).
      SPLIT lv_statement AT ` ` INTO TABLE DATA(lt_token).
      DATA(lv_count) = lines( lt_token ).
      IF lv_count < 2.
        CONTINUE.
      ENDIF.
      DATA(lv_keyword) = lt_token[ 1 ].
      IF lv_keyword <> `DATA` AND lv_keyword <> `TYPES`.
        " constants and static attributes are not what a form prints
        CONTINUE.
      ENDIF.
      DATA(lv_depth) = lines( lt_open ).

      IF lv_count >= 4 AND lt_token[ 2 ] = `BEGIN` AND lt_token[ 3 ] = `OF`.
        " a structure: a type by its name, or - of an attribute, or inside
        " another structure - one that has no name of its own
        lv_name = lt_token[ 4 ].
        IF lv_keyword = `TYPES` AND lv_depth = 0.
          lv_type = lv_name.
        ELSEIF lv_depth = 0.
          lv_type = |%{ lv_name }|.
          INSERT VALUE #( name = lv_name
                          type = lv_type ) INTO TABLE result-t_attribute.
        ELSE.
          lv_type = |{ lt_open[ lv_depth ] }-{ lv_name }|.
          INSERT VALUE #( owner = lt_open[ lv_depth ]
                          name  = lv_name
                          type  = lv_type ) INTO TABLE result-t_component.
        ENDIF.
        INSERT VALUE #( name = lv_type
                        kind = cs_kind-structure ) INTO TABLE result-t_type.
        INSERT lv_type INTO TABLE lt_open.
        CONTINUE.
      ENDIF.

      IF lv_count >= 3 AND lt_token[ 2 ] = `END` AND lt_token[ 3 ] = `OF`.
        IF lv_depth > 0.
          DELETE lt_open INDEX lv_depth.
        ENDIF.
        CONTINUE.
      ENDIF.

      " name TYPE ... - with a length in parentheses the name ends there
      lv_name = lt_token[ 2 ].
      DATA(lv_parenthesis) = find( val = lv_name
                                   sub = `(` ).
      IF lv_parenthesis > 0.
        lv_name = substring( val = lv_name
                             len = lv_parenthesis ).
      ENDIF.
      lv_type = type_of( EXPORTING tokens   = lt_token
                         CHANGING  declared = result ).

      IF lv_depth > 0.
        INSERT VALUE #( owner = lt_open[ lv_depth ]
                        name  = lv_name
                        type  = lv_type ) INTO TABLE result-t_component.
      ELSEIF lv_keyword = `TYPES`.
        INSERT VALUE #( name = lv_name
                        kind = cs_kind-alias
                        ref  = lv_type ) INTO TABLE result-t_type.
      ELSE.
        INSERT VALUE #( name = lv_name
                        type = lv_type ) INTO TABLE result-t_attribute.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD type_of.

    DATA lv_index TYPE i.

    " the word behind TYPE or LIKE; without one the field is a character
    DATA(lv_count) = lines( tokens ).
    LOOP AT tokens INTO DATA(lv_token).
      IF sy-tabix > 2 AND ( lv_token = `TYPE` OR lv_token = `LIKE` ).
        lv_index = sy-tabix.
        EXIT.
      ENDIF.
    ENDLOOP.
    IF lv_index = 0 OR lv_index >= lv_count.
      RETURN.
    ENDIF.

    " a reference is nothing a form can name
    IF tokens[ lv_index + 1 ] = `REF`.
      result = `%REF`.
      RETURN.
    ENDIF.

    " ... TABLE OF rows: a table type that has no name
    DATA(lv_first) = lv_index + 1.
    LOOP AT tokens INTO lv_token FROM lv_first.
      DATA(lv_at) = sy-tabix.
      IF lv_token = `TABLE` AND lv_at + 2 <= lv_count AND tokens[ lv_at + 1 ] = `OF`.
        DATA(lv_row) = tokens[ lv_at + 2 ].
        IF lv_row = `REF`.
          CLEAR lv_row.
        ENDIF.
        result = |%TABLE{ lines( declared-t_type ) + 1 }|.
        INSERT VALUE #( name = result
                        kind = cs_kind-table
                        ref  = substring_after( val = |=>{ lv_row }|
                                                sub = `=>`
                                                occ = -1 ) ) INTO TABLE declared-t_type.
        RETURN.
      ENDIF.
      " the row type is named within the next words, or it is no table
      IF lv_at > lv_index + 3.
        EXIT.
      ENDIF.
    ENDLOOP.

    " a type of the class itself may be written with the class in front
    result = substring_after( val = |=>{ tokens[ lv_index + 1 ] }|
                              sub = `=>`
                              occ = -1 ).

  ENDMETHOD.

  METHOD resolve.

    DATA(lv_type) = type.
    DO 10 TIMES.
      CLEAR result.
      LOOP AT declared-t_type INTO DATA(ls_type) WHERE name = lv_type.
        result = ls_type.
        EXIT.
      ENDLOOP.
      IF result-kind <> cs_kind-alias.
        RETURN.
      ENDIF.
      lv_type = result-ref.
    ENDDO.
    CLEAR result.

  ENDMETHOD.

  METHOD fields.

    DATA(ls_declared) = declared( val ).
    LOOP AT ls_declared-t_attribute INTO DATA(ls_attribute).
      fields_of( EXPORTING declared = ls_declared
                           type     = ls_attribute-type
                           path     = ls_attribute-name
                           depth    = 0
                 CHANGING  result   = result ).
    ENDLOOP.

  ENDMETHOD.

  METHOD fields_of.

    IF type = `%REF`.
      RETURN.
    ENDIF.

    DATA(ls_type) = resolve( declared = declared
                             type     = type ).
    CASE ls_type-kind.

      WHEN cs_kind-structure.
        " three levels are what a form can reasonably name
        IF depth >= 3.
          RETURN.
        ENDIF.
        LOOP AT declared-t_component INTO DATA(ls_component) WHERE owner = ls_type-name.
          fields_of( EXPORTING declared = declared
                               type     = ls_component-type
                               path     = |{ path }-{ ls_component-name }|
                               depth    = depth + 1
                     CHANGING  result   = result ).
        ENDLOOP.

      WHEN cs_kind-table.
        INSERT VALUE #( path = path
                        kind = z2ui5_cl_pdf_form=>cs_field_kind-table ) INTO TABLE result.
        DATA(ls_row) = resolve( declared = declared
                                type     = ls_type-ref ).
        IF ls_row-kind = cs_kind-structure.
          LOOP AT declared-t_component INTO ls_component WHERE owner = ls_row-name.
            INSERT VALUE #( path   = ls_component-name
                            kind   = z2ui5_cl_pdf_form=>cs_field_kind-column
                            parent = path ) INTO TABLE result.
          ENDLOOP.
        ENDIF.

      WHEN OTHERS.
        INSERT VALUE #( path = path
                        kind = z2ui5_cl_pdf_form=>cs_field_kind-value ) INTO TABLE result.

    ENDCASE.

  ENDMETHOD.

  METHOD method_find.

    " METHOD interface~get. ... ENDMETHOD - the ~GET. that has METHOD and
    " nothing but a name in front of it
    DATA lv_from TYPE i.

    DATA(lv_upper) = to_upper( val ).
    DO 20 TIMES.
      DATA(lv_at) = find( val = lv_upper
                          sub = `~GET.`
                          off = lv_from ).
      IF lv_at < 0.
        RETURN.
      ENDIF.
      lv_from = lv_at + 1.

      DATA(lv_before) = substring( val = lv_upper
                                   len = lv_at ).
      DATA(lv_method) = find( val = lv_before
                              sub = `METHOD `
                              occ = -1 ).
      IF lv_method < 0.
        CONTINUE.
      ENDIF.
      DATA(lv_name) = condense( substring( val = lv_before
                                           off = lv_method + 7 ) ).
      IF lv_name IS INITIAL OR lv_name CN c_name_characters.
        CONTINUE.
      ENDIF.

      DATA(lv_end) = find( val = lv_upper
                           sub = `ENDMETHOD`
                           off = lv_at ).
      IF lv_end < 0.
        RETURN.
      ENDIF.
      result-found = abap_true.
      result-body = lv_at + 5.
      result-end = lv_end.
      RETURN.
    ENDDO.

  ENDMETHOD.

  METHOD form_text.

    DATA(lv_quote) = '`'.
    DATA(ls_method) = method_find( val ).
    IF ls_method-found = abap_true.
      " what the method returns - a method without a literal returns nothing
      DATA(lv_body) = substring( val = val
                                 off = ls_method-body
                                 len = ls_method-end - ls_method-body ).
      IF lv_body CS lv_quote.
        result = literal_text( lv_body ).
      ENDIF.
      RETURN.
    ENDIF.

    " a class that has no form yet
    IF class_name( val ) IS NOT INITIAL.
      RETURN.
    ENDIF.

    " no method around it: literals, or the text itself
    IF val CS lv_quote.
      result = literal_text( val ).
    ELSE.
      result = val.
    ENDIF.

  ENDMETHOD.

  METHOD literal_text.

    DATA lv_index  TYPE i.
    DATA lv_source TYPE string.

    " a comment line may hold anything - also a backquote
    DATA(lv_line_feed) = |\n|.
    SPLIT val AT lv_line_feed INTO TABLE DATA(lt_line).
    LOOP AT lt_line INTO DATA(lv_line).
      DATA(lv_trimmed) = condense( lv_line ).
      IF lv_trimmed IS NOT INITIAL AND ( substring( val = lv_trimmed
                                                    len = 1 ) = `"` OR substring( val = lv_line
                                                                                  len = 1 ) = `*` ).
        CONTINUE.
      ENDIF.
      lv_source = lv_source && lv_line && lv_line_feed.
    ENDLOOP.

    " Cut at the backquotes, every second piece is inside a literal. A
    " backquote a literal holds is written twice, which leaves an empty
    " piece between two pieces of the same literal - anything else between
    " two literals is at least the && that joins them
    DATA(lv_quote) = '`'.
    SPLIT lv_source AT lv_quote INTO TABLE DATA(lt_piece).
    DATA(lv_count) = lines( lt_piece ).
    LOOP AT lt_piece INTO DATA(lv_piece).
      lv_index = sy-tabix.
      IF lv_index MOD 2 = 0.
        result = result && lv_piece.
      ELSEIF lv_piece IS INITIAL AND lv_index > 1 AND lv_index < lv_count.
        result = result && lv_quote.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD literals.

    DATA lt_literal TYPE string_table.
    DATA lv_offset  TYPE i.
    DATA lv_length  TYPE i.
    DATA lv_line    TYPE i.

    " the text in literals a line of source holds - a backquote in it
    " doubled, which is how a literal writes one
    DATA(lv_quote) = '`'.
    DATA(lv_total) = strlen( text ).
    WHILE lv_offset < lv_total.
      lv_length = lv_total - lv_offset.
      IF lv_length > c_width.
        lv_length = c_width.
      ENDIF.
      DATA(lv_piece) = substring( val = text
                                  off = lv_offset
                                  len = lv_length ).
      lv_piece = replace( val  = lv_piece
                          sub  = lv_quote
                          with = lv_quote && lv_quote
                          occ  = 0 ).
      INSERT lv_quote && lv_piece && lv_quote INTO TABLE lt_literal.
      lv_offset = lv_offset + lv_length.
    ENDWHILE.
    IF lt_literal IS INITIAL.
      INSERT lv_quote && lv_quote INTO TABLE lt_literal.
    ENDIF.

    " one statement per c_lines literals: a form with an image is thousands
    " of them, more than one expression should chain
    DATA(lv_count) = lines( lt_literal ).
    LOOP AT lt_literal INTO DATA(lv_literal).
      lv_line = sy-tabix.
      DATA(lv_in_statement) = ( lv_line - 1 ) MOD c_lines.
      IF lv_line = 1.
        result = |{ result }    result = { lv_literal }|.
      ELSEIF lv_in_statement = 0.
        result = |{ result }    result = result &&\n             { lv_literal }|.
      ELSE.
        result = |{ result }             { lv_literal }|.
      ENDIF.
      IF lv_line = lv_count OR lv_in_statement = c_lines - 1.
        result = |{ result }.\n|.
      ELSE.
        result = |{ result } &&\n|.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD method_get.

    result = |  METHOD { to_lower( interface ) }~get.\n\n{ literals( text ) }\n  ENDMETHOD.\n|.

  ENDMETHOD.

  METHOD with_form.

    " the class has the method: what is between its first line and its
    " ENDMETHOD is the form, everything else stays as it was written
    DATA(ls_method) = method_find( val ).
    IF ls_method-found = abap_true.
      DATA(lv_head) = substring( val = val
                                 len = ls_method-body ).
      DATA(lv_tail) = substring( val = val
                                 off = ls_method-end ).
      result = |{ lv_head }\n\n{ literals( text ) }\n  { lv_tail }|.
      RETURN.
    ENDIF.

    " it has none: the interface the class names, if it names one of a form
    DATA(lv_interface) = interface.
    LOOP AT statements( public_section( val ) ) INTO DATA(lv_statement).
      IF lv_statement CP `INTERFACES *IF_PDF_DATA`.
        lv_interface = substring_after( val = lv_statement
                                        sub = ` ` ).
        EXIT.
      ENDIF.
    ENDLOOP.
    DATA(lv_method) = method_get( text      = text
                                  interface = lv_interface ).

    " in front of the ENDCLASS of the implementation - or with one, where
    " the source is a definition alone
    DATA(lv_upper) = to_upper( val ).
    DATA(lv_implementation) = find( val = lv_upper
                                    sub = ` IMPLEMENTATION` ).
    DATA(lv_end) = -1.
    IF lv_implementation >= 0.
      lv_end = find( val = lv_upper
                     sub = `ENDCLASS`
                     off = lv_implementation ).
    ENDIF.
    IF lv_end >= 0.
      DATA(lv_before) = substring( val = val
                                   len = lv_end ).
      DATA(lv_behind) = substring( val = val
                                   off = lv_end ).
      result = |{ lv_before }{ lv_method }\n{ lv_behind }|.
    ELSE.
      DATA(lv_name) = to_lower( class_name( val ) ).
      result = |{ val }\n\nCLASS { lv_name } IMPLEMENTATION.\n\n{ lv_method }\nENDCLASS.\n|.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
