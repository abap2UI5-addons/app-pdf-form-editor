#!/usr/bin/env python3
"""Vendors the abap-util classes the PDF editor addon needs: renamed copies of
the PDF classes, the exception, the key-value store with its table, and the
context class trimmed to the closure of the methods in NEED."""
import re, sys, os

MASTER, TARGET = sys.argv[1], sys.argv[2]
RENAME = [
    ('zabaputil_cl_util_context', 'z2ui5_cl_pdf_context'),
    ('zabaputil_cx_util_error', 'z2ui5_cx_pdf_error'),
    ('zabaputil_cl_util_db', 'z2ui5_cl_pdf_db'),
    ('zabaputil_t_91', 'z2ui5_t_pdf_91'),
    ('zabaputil_if_pdf_font', 'z2ui5_if_pdf_font'),
    ('zabaputil_if_pdf_data', 'z2ui5_if_pdf_data'),
    ('zabaputil_cl_pdf', 'z2ui5_cl_pdf'),      # prefix of every PDF class
]
NEED = ['conv_get_xstring_by_string', 'conv_get_string_by_xstring', 'zlib_compress', 'zlib_decompress',
        'c_get_codepoints', 'c_pad_left', 'rtti_get_type_kind', 'conv_encode_x_base64', 'rtti_get_ref_type_name',
        'xml_parse', 'xml_stringify', 'hash_string', 'uuid_get_c32']

def rename(text):
    for old, new in RENAME:
        text = re.sub(old, new, text)
        text = re.sub(old.upper(), new.upper(), text)
    return text

def code_part(line):
    """the line without a trailing comment"""
    if line.lstrip().startswith(('"', '*')):
        return ''
    out, quote = [], None
    for ch in line:
        if quote:
            out.append(ch)
            if ch == quote:
                quote = None
        elif ch in "'`|":
            quote = ch; out.append(ch)
        elif ch == '"':
            break
        else:
            out.append(ch)
    return ''.join(out).rstrip()

def statements(lines):
    """groups lines into statements, each with the comment and blank lines in front of it"""
    result, cur = [], []
    for line in lines:
        cur.append(line)
        if code_part(line).endswith('.'):
            result.append(cur); cur = []
    return result, cur

def declared(stmt_text):
    code = '\n'.join(code_part(l) for l in stmt_text.split('\n'))
    names = set(re.findall(r'BEGIN OF\s+(\w+)', code, re.I))
    m = re.match(r'\s*(TYPES|CONSTANTS|CLASS-DATA|DATA)\s*:?\s*(.*)', code.strip(), re.I | re.S)
    if m:
        depth = 0
        for element in re.split(r',', m.group(2)):
            e = element.strip()
            if re.match(r'BEGIN OF', e, re.I):
                depth += 1; continue
            if re.match(r'END OF', e, re.I):
                depth -= 1; continue
            if depth == 0 and e:
                names.add(re.match(r'[\w/~]+', e).group(0))
    return {n.lower() for n in names}

def trim_context():
    src = open(f'{MASTER}/src/zabaputil_cl_util_context.clas.abap').read().split('\n')
    end = next(i for i, l in enumerate(src) if l.strip().upper() == 'ENDCLASS.')
    definition, implementation = src[:end], src[end + 1:]

    # the definition, section by section
    sections, head, name = [], [], None
    for line in definition:
        m = re.match(r'\s*(PUBLIC|PROTECTED|PRIVATE) SECTION\.', line, re.I)
        if m:
            sections.append([line, []]); continue
        (sections[-1][1] if sections else head).append(line)
    parsed = []
    for title, lines in sections:
        stmts, rest = statements(lines)
        parsed.append((title, stmts))
    methods_decl, others = {}, []
    for si, (title, stmts) in enumerate(parsed):
        for st in stmts:
            text = '\n'.join(st)
            code = '\n'.join(code_part(l) for l in st).strip()
            m = re.match(r'(CLASS-METHODS|METHODS)\s+(\w+)', code, re.I)
            if m:
                methods_decl[m.group(2).lower()] = (si, st)
            else:
                others.append((si, st, declared(text)))

    # the implementation, method by method
    impl, cur, name = {}, None, None
    for line in implementation:
        m = re.match(r'\s*METHOD\s+([\w~]+)', line, re.I)
        if m and cur is None:
            name, cur = m.group(1).lower(), [line]; continue
        if cur is not None:
            cur.append(line)
            if re.match(r'\s*ENDMETHOD\.', line, re.I):
                impl[name] = cur; cur = None
    assert set(methods_decl) == set(impl), set(methods_decl) ^ set(impl)

    def body(n):
        return '\n'.join(methods_decl[n][1]) + '\n' + '\n'.join(impl[n])
    def uses(text, word):
        return re.search(r'(?<![\w~-])' + re.escape(word) + r'(?![\w~])', text, re.I) is not None

    # what the other copies name of the context class: methods and attributes
    extern = set()
    for master, new, kind in COPIES:
        code = open(f'{MASTER}/{master}.{kind}.abap').read()
        extern |= {n.lower() for n in re.findall(r'zabaputil_cl_util_context=>(\w+)', code, re.I)}
    keep = set(NEED) | {n for n in extern if n in methods_decl}
    changed = True
    while changed:
        changed = False
        text = '\n'.join(code_part(l) for n in keep for l in body(n).split('\n'))
        for n in methods_decl:
            if n not in keep and n != 'class_constructor' and uses(text, n):
                keep.add(n); changed = True
    text = '\n'.join(code_part(l) for n in keep for l in body(n).split('\n')) + '\n' + '\n'.join(sorted(extern))
    keep_other, changed = set(), True
    while changed:
        changed = False
        all_text = text + '\n' + '\n'.join(code_part(l) for i in keep_other for l in others[i][1])
        for i, (si, st, names) in enumerate(others):
            if i not in keep_other and any(uses(all_text, n) for n in names):
                keep_other.add(i); changed = True

    # the static constructor fills attributes: keep the lines of the kept ones
    ctor = None
    if 'class_constructor' in impl:
        kept_attr = set().union(*[others[i][2] for i in keep_other]) if keep_other else set()
        lines = [l for l in impl['class_constructor'][1:-1]
                 if not l.strip() or (re.match(r'\s*(\w+)\s*=', l) and re.match(r'\s*(\w+)\s*=', l).group(1).lower() in kept_attr)]
        if any(l.strip() for l in lines):
            while lines and not lines[-1].strip(): lines.pop()
            while lines and not lines[0].strip(): lines.pop(0)
            ctor = [impl['class_constructor'][0], ''] + lines + ['', impl['class_constructor'][-1]]
            keep.add('class_constructor')

    out = list(head)
    for si, (title, stmts) in enumerate(parsed):
        out.append(title)
        block = []
        for st in stmts:
            code = '\n'.join(code_part(l) for l in st).strip()
            m = re.match(r'(CLASS-METHODS|METHODS)\s+(\w+)', code, re.I)
            if m:
                if m.group(2).lower() in keep: block.append(st)
            else:
                idx = next(i for i, o in enumerate(others) if o[1] is st)
                if idx in keep_other: block.append(st)
        out.append('')
        for st in block:
            lines = list(st)
            while lines and not lines[0].strip(): lines.pop(0)
            out.extend(lines); out.append('')
    out += ['ENDCLASS.', '', '', 'CLASS zabaputil_cl_util_context IMPLEMENTATION.', '']
    for n in impl:
        if n in keep:
            out.extend(ctor if n == 'class_constructor' and ctor else impl[n]); out.append('')
    out.append('ENDCLASS.')
    text = '\n'.join(out) + '\n'
    text = re.sub(r'\n{3,}', '\n\n', text)
    return rename(text), sorted(keep)

def write(name, text):
    open(os.path.join(TARGET, 'src', name), 'w', encoding='utf-8').write(text)

def sidecar(master_name, new_name, with_tests=False):
    s = open(f'{MASTER}/{master_name}', encoding='utf-8').read()
    if not with_tests:
        s = s.replace('    <WITH_UNIT_TESTS>X</WITH_UNIT_TESTS>\n', '')
    write(new_name, rename(s))

COPIES = [('src/zabaputil_cx_util_error', 'z2ui5_cx_pdf_error', 'clas'),
          ('src/zabaputil_cl_util_db', 'z2ui5_cl_pdf_db', 'clas'),
          ('src/pdf/zabaputil_if_pdf_font', 'z2ui5_if_pdf_font', 'intf'),
          ('src/pdf/zabaputil_if_pdf_data', 'z2ui5_if_pdf_data', 'intf')]
for cls in ('', '_writer', '_page', '_layout', '_font_std', '_font_ttf', '_image', '_form', '_data_demo'):
    COPIES.append((f'src/pdf/zabaputil_cl_pdf{cls}', f'z2ui5_cl_pdf{cls}', 'clas'))
ctx, kept = trim_context()
write('z2ui5_cl_pdf_context.clas.abap', ctx)
sidecar('src/zabaputil_cl_util_context.clas.xml', 'z2ui5_cl_pdf_context.clas.xml')
for master, new, kind in COPIES:
    write(f'{new}.{kind}.abap', rename(open(f'{MASTER}/{master}.{kind}.abap').read()))
    sidecar(f'{master}.{kind}.xml', f'{new}.{kind}.xml')
sidecar('src/zabaputil_t_91.tabl.xml', 'z2ui5_t_pdf_91.tabl.xml')
print('context methods kept:', len(kept)); print(' '.join(kept))
