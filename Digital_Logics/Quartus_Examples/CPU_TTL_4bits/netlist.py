# 4비트 TTL CPU 넷리스트 (단일 원본)
PROGRAM = [0x15,0x40,0x31,0x71,0x29,0x26,0x40,0x21,0x6A,0xF0,0x17,0x40,0xF0,0x00,0x00,0x00]
CH = {
 'inv':   dict(mac='7404',  ins=['a'], outs=['y']),
 'and2':  dict(mac='7408',  ins=['a','b'], outs=['y']),
 'or2':   dict(mac='7432',  ins=['a','b'], outs=['y']),
 'nand2': dict(mac='7400',  ins=['a','b'], outs=['y']),
 'xor2':  dict(mac='7486',  ins=['a','b'], outs=['y']),
 'nand8': dict(mac='7430',  ins=list('abcdefgh'), outs=['y']),
 'c74161':dict(mac='74161', ins=['clk','ldn','clrn','enp','ent','d','c','b','a'], outs=['qd','qc','qb','qa','rco']),
 'c74377':dict(mac='74377', ins=['en','clk']+['d%d'%i for i in range(1,9)], outs=['q%d'%i for i in range(1,9)]),
 'c74283':dict(mac='74283', ins=['a1','a2','a3','a4','b1','b2','b3','b4','cin'], outs=['sum1','sum2','sum3','sum4','cout']),
 'c74154':dict(mac='74154', ins=['g1n','g2n','d','c','b','a'], outs=['o%dn'%i for i in range(16)]),
 'c74175':dict(mac='74175', ins=['clrn','clk','d1','d2','d3','d4'], outs=['q1','q2','q3','q4']),
}
inst = []
cnt = {}
def add(t, name=None, **pins):
    cnt[t] = cnt.get(t,0)+1
    name = name or '%s_%d' % (t, cnt[t])
    inst.append((name, t, pins)); return name
def g(t, y, **ins):
    add(t, **dict(ins, y=y)); return y

def build():
    inst.clear(); cnt.clear()
    V='vcc'; G='gnd'
    g('or2','t_fd',a='f',b='d'); g('or2','t_fdh',a='t_fd',b='h'); g('inv','f_nx',a='t_fdh')
    g('inv','hlt',a='o15n'); g('and2','h_d',a='d',b='hlt'); g('or2','h_nx',a='h',b='h_d')
    g('and2','e_nx',a='d',b='o15n')
    add('c74175','ST',clrn='rst_n',clk='clk',d1='f_nx',d2='f',d3='e_nx',d4='h_nx',q1='f',q2='d',q3='e',q4='h')
    g('inv','nf',a='f'); g('inv','ne',a='e')
    g('nand8','arith',a='o1n',b='o2n',c='o3n',d=V,e=V,f=V,g=V,h=V)
    g('nand2','en_acc_n',a='e',b='arith')
    g('or2','en_out_n',a='o4n',b='ne')
    g('inv','sub',a='o3n')
    g('inv','j6',a='o6n'); g('inv','j7',a='o7n'); g('inv','zf',a='nz')
    g('nand2','t6',a='j6',b='zf'); g('nand2','t7',a='j7',b='nz')
    g('nand8','jc',a='o5n',b='t6',c='t7',d=V,e=V,f=V,g=V,h=V)
    g('nand2','ldn',a='e',b='jc')
    for i in range(4):
        g('and2','am%d'%i,a='acc%d'%i,b='o1n'); g('xor2','bx%d'%i,a='ir%d'%i,b='sub')
    add('c74283','ALU',a1='am0',a2='am1',a3='am2',a4='am3',b1='bx0',b2='bx1',b3='bx2',b4='bx3',cin='sub',
        sum1='s0',sum2='s1',sum3='s2',sum4='s3',cout='alu_co')
    for i in range(4): g('inv','ns%d'%i,a='s%d'%i)
    g('nand8','nz_d',a='ns0',b='ns1',c='ns2',d='ns3',e=V,f=V,g=V,h=V)
    add('c74377','ACC',en='en_acc_n',clk='clk',d1='s0',d2='s1',d3='s2',d4='s3',d5='nz_d',
        q1='acc0',q2='acc1',q3='acc2',q4='acc3',q5='nz')
    add('c74377','OUTREG',en='en_out_n',clk='clk',d1='acc0',d2='acc1',d3='acc2',d4='acc3',
        q1='out0',q2='out1',q3='out2',q4='out3')
    add('c74377','IR',en='nf',clk='clk',**{'d%d'%(i+1):'rom%d'%i for i in range(8)},
        **{'q%d'%(i+1):'ir%d'%i for i in range(8)})
    add('c74154','OPDEC',g1n=G,g2n=G,a='ir4',b='ir5',c='ir6',d='ir7',**{'o%dn'%i:'o%dn'%i for i in range(16)})
    add('c74161','PC',clk='clk',ldn='ldn',clrn='rst_n',enp='f',ent='f',a='ir0',b='ir1',c='ir2',d='ir3',
        qa='pc0',qb='pc1',qc='pc2',qd='pc3',rco='pc_co')
    add('c74154','ROMDEC',g1n=G,g2n=G,a='pc0',b='pc1',c='pc2',d='pc3',**{'o%dn'%i:'r%dn'%i for i in range(16)})
    for k in range(8):
        ones=[a for a in range(16) if PROGRAM[a]>>k&1]; zeros=[a for a in range(16) if not PROGRAM[a]>>k&1]
        if not ones:
            inst.append(('const_rom%d'%k,'const0',{'y':'rom%d'%k}))
        elif len(ones)<=8:
            p={'abcdefgh'[j]:'r%dn'%a for j,a in enumerate(ones)}
            for j in range(len(ones),8): p['abcdefgh'[j]]=V
            g('nand8','rom%d'%k,**p)
        else:
            p={'abcdefgh'[j]:'r%dn'%a for j,a in enumerate(zeros)}
            for j in range(len(zeros),8): p['abcdefgh'[j]]=V
            g('nand8','romz%d'%k,**p); g('inv','rom%d'%k,a='romz%d'%k)
    return inst
build()
