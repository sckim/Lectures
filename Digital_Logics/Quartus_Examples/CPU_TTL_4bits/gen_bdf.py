#!/usr/bin/env python3
# gen_bdf.py : netlist.py ??74xx ?룸━?ㅽ듃瑜?Quartus ?뚮줈??.bdf)濡?留뚮뱺??
# 紐⑤뱺 ?곌껐? 媛숈? ?대쫫???곌껐??named connector)?쇰줈 ?댁뼱吏꾨떎. 寃쎈줈 諛곗꽑? ?섏? ?딅뒗??
import re, sys
from netlist import inst, CH

LIB = r'C:\intelFPGA_lite\18.1\quartus\libraries'
MAXP = LIB + r'\others\maxplus2'
OTHER = LIB + r'\primitives\other'
STUB = 90
NL = '\r\n'

def read(p):
    return open(p, encoding='utf-8', errors='replace').read()

def symtext(path):
    t = read(path); i = t.index('(symbol'); d = 0; j = i
    while True:
        c = t[j]
        if c == '"':
            j = t.index('"', j + 1)
        elif c == '(':
            d += 1
        elif c == ')':
            d -= 1
            if d == 0: break
        j += 1
    return t[i:j + 1]

def parse(sym):
    m = re.match(r'\(symbol\s*\(rect (-?\d+) (-?\d+) (-?\d+) (-?\d+)\)', sym)
    a, b, c, d = map(int, m.groups())
    ports = {}
    for p in re.finditer(r'\(port\s*\(pt (-?\d+) (-?\d+)\)\s*\((input|output)\)\s*\(text "([^"]+)"', sym):
        ports[p.group(4)] = (int(p.group(1)), int(p.group(2)), p.group(3))
    return (c - a, d - b), ports

def place(sym, x, y, size, instname):
    w, h = size
    sym = re.sub(r'^\(symbol\s*\(rect -?\d+ -?\d+ -?\d+ -?\d+\)', '(symbol (rect %d %d %d %d)' % (x, y, x + w, y + h), sym, count=1)
    # ??踰덉㎏ (text "...") 媛 ?몄뒪?댁뒪 ?대쫫
    ms = list(re.finditer(r'\(text "([^"]*)"', sym))
    if len(ms) >= 2:
        s, e = ms[1].span(1)
        sym = sym[:s] + instname + sym[e:]
    return sym.replace('\r\n', '\n').replace('\n', NL)

GATE_PORT = {'inv': {'a': '2', 'y': '1'}, 'and2': {'a': '2', 'b': '3', 'y': '1'}, 'or2': {'a': '2', 'b': '3', 'y': '1'},
             'nand2': {'a': '2', 'b': '3', 'y': '1'}, 'xor2': {'a': '2', 'b': '3', 'y': '1'},
             'nand8': dict([(c, str(i + 2)) for i, c in enumerate('abcdefgh')] + [('y', '1')])}

def bsfname(t, pin):
    if t in GATE_PORT: return GATE_PORT[t][pin]
    if t == 'c74175' and pin[0] in 'dq' and pin[1:].isdigit(): return pin[1:] + pin[0].upper()
    return pin.upper()

def pin_in(x, y, n):
    return ('(pin' + NL + '\t(input)' + NL + '\t(rect %d %d %d %d)' % (x, y, x + 168, y + 16) + NL +
            '\t(text "INPUT" (rect 133 0 161 10)(font "Arial" (font_size 6)))' + NL +
            '\t(text "%s" (rect 5 0 29 12)(font "Arial" ))' % n + NL + '\t(pt 168 8)' + NL + '\t(drawing' + NL +
            '\t\t(line (pt 92 12)(pt 117 12)(line_width 1))' + NL + '\t\t(line (pt 92 4)(pt 117 4)(line_width 1))' + NL +
            '\t\t(line (pt 121 8)(pt 168 8)(line_width 1))' + NL + '\t\t(line (pt 92 12)(pt 92 4)(line_width 1))' + NL +
            '\t\t(line (pt 117 4)(pt 121 8)(line_width 1))' + NL + '\t\t(line (pt 117 12)(pt 121 8)(line_width 1))' + NL + '\t)' + NL +
            '\t(text "VCC" (rect 136 7 156 17)(font "Arial" (font_size 6)))' + NL + ')' + NL)

def pin_out(x, y, n):
    return ('(pin' + NL + '\t(output)' + NL + '\t(rect %d %d %d %d)' % (x, y, x + 176, y + 16) + NL +
            '\t(text "OUTPUT" (rect 1 0 39 10)(font "Arial" (font_size 6)))' + NL +
            '\t(text "%s" (rect 90 0 130 12)(font "Arial" ))' % n + NL + '\t(pt 0 8)' + NL + '\t(drawing' + NL +
            '\t\t(line (pt 0 8)(pt 52 8))' + NL + '\t\t(line (pt 52 4)(pt 78 4))' + NL + '\t\t(line (pt 52 12)(pt 78 12))' + NL +
            '\t\t(line (pt 52 12)(pt 52 4))' + NL + '\t\t(line (pt 78 4)(pt 82 8))' + NL + '\t\t(line (pt 82 8)(pt 78 12))' + NL +
            '\t\t(line (pt 78 12)(pt 82 8))' + NL + '\t)' + NL +
            '\t(annotation_block (location)(rect %d %d %d %d))' % (x + 176, y, x + 272, y + 24) + NL + ')' + NL)

def conn(x1, y1, x2, y2, name):
    lx = min(x1, x2)
    return ('(connector' + NL + '\t(text "%s" (rect %d %d %d %d)(font "Arial" (font_size 8)))' % (name, lx + 2, min(y1, y2) - 16, lx + 2 + 7 * len(name) + 6, min(y1, y2) - 2) + NL +
            '\t(pt %d %d)' % (x1, y1) + NL + '\t(pt %d %d)' % (x2, y2) + NL + ')' + NL)

def title(x, y, s, size=14):
    return '(text "%s" (rect %d %d %d %d)(font "Arial" (font_size %d)(bold)))' % (s, x, y, x + 12 * len(s), y + 20, size) + NL

GROUPS = [
    ('FSM (74175 one-hot)', ['ST', 't_fd', 't_fdh', 'f_nx', 'hlt', 'h_d', 'h_nx', 'e_nx']),
    ('Control decode (74154 + gates)', ['OPDEC', 'nf', 'ne', 'arith', 'en_acc_n', 'en_out_n', 'sub', 'j6', 'j7', 'zf', 't6', 't7', 'jc', 'ldn']),
    ('Datapath (74283 ALU, 74377 regs)', ['am0', 'am1', 'am2', 'am3', 'bx0', 'bx1', 'bx2', 'bx3', 'ALU', 'ns0', 'ns1', 'ns2', 'ns3', 'nz_d', 'ACC', 'OUTREG', 'IR']),
    ('PC (74161) and ROM (74154 + NAND)', ['PC', 'ROMDEC'] + ['rom%d' % k for k in range(8)] + ['romz%d' % k for k in range(8)]),
]

def main(out):
    by = {(p['y'] if 'y' in p else n): (t, p) for n, t, p in inst}
    seen = set(by); used = set()
    cache = {}
    def lib(t):
        key = t if t not in ('const0',) else None
        mac = CH[t]['mac']
        if mac not in cache:
            sym = symtext('%s\\%s.bsf' % (MAXP, mac)); cache[mac] = (sym,) + parse(sym)
        return cache[mac]
    body = []; conns = []
    # ?꾩썝/?묒?/?낆텧???
    vcc = symtext(OTHER + '\\vcc.bsf'); gnd = symtext(OTHER + '\\gnd.bsf')
    vs, gs = parse(vcc)[0], parse(gnd)[0]
    body.append(place(vcc, -200, 0, vs, 'VCC1') + NL)
    body.append(place(gnd, -200, 160, gs, 'GND1') + NL)
    conns.append(conn(-184, 16, -184, 56, 'vcc'))
    conns.append(conn(-184, 160, -184, 128, 'gnd'))
    body.append(title(-210, -50, 'Power'))
    ypin = 0
    body.append(title(-1000, -50, 'Inputs'))
    for n in ['clk', 'rst_n']:
        body.append(pin_in(-1000, ypin, n)); conns.append(conn(-832, ypin + 8, -832 + STUB, ypin + 8, n)); ypin += 60
    body.append(title(-560, -50, 'Outputs'))
    ypin = 0
    for n in ['out0', 'out1', 'out2', 'out3', 'h', 'pc0', 'pc1', 'pc2', 'pc3', 'acc0', 'acc1', 'acc2', 'acc3', 'nz']:
        body.append(pin_out(-460, ypin, n)); conns.append(conn(-460 - STUB, ypin + 8, -460, ypin + 8, n)); ypin += 60
    x = 100
    for gt, names in GROUPS:
        names = [n for n in names if n in by]
        body.append(title(x, -50, gt))
        y = 0; colw = 0
        for n in names:
            t, pins = by[n]
            sym, size, ports = lib(t)
            w, h = size
            if y + h > 2400:
                x += colw + 2 * STUB + 120; y = 0; colw = 0
            body.append(place(sym, x + STUB, y, size, 'U_' + n) + NL)
            for pin, net in pins.items():
                pn = bsfname(t, pin)
                px, py, d = ports[pn]
                ax, ay = x + STUB + px, y + py
                if px == 0:
                    a = (ax, ay, ax - STUB, ay)
                else:
                    a = (ax, ay, ax + STUB, ay)
                conns.append(conn(a[0], a[1], a[2], a[3], net))
            colw = max(colw, w)
            y += h + 50
        x += colw + 2 * STUB + 200
    txt = '(header "graphic" (version "1.3"))' + NL + ''.join(body) + ''.join(conns)
    open(out, 'w', encoding='utf-8', newline='').write(txt)
    print('wrote', out, len(txt), 'bytes;', len(inst), 'chips;', len(conns), 'named wires')

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'ttl_cpu_sch.bdf')

