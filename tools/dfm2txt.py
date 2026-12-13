"""Decode Delphi binary .dfm forms to readable text and extract embedded bitmaps.

Usage: python3 tools/dfm2txt.py OUTDIR file.dfm [...]
"""
import struct, sys, os

def parse(path, outdir):
    d = open(path, 'rb').read()
    p = 0
    # resource header: FF 0A 00 <name\0> 30 10 <size:4>
    if d[0] == 0xFF:
        p = 3
        p = d.index(b'\0', p) + 1
        p += 2 + 4
    assert d[p:p+4] == b'TPF0', d[p:p+4]
    p += 4
    out = []
    imgcount = [0]

    def rstr():
        nonlocal p
        n = d[p]; p += 1
        s = d[p:p+n].decode('cp1252'); p += n
        return s

    def rval(prop):
        nonlocal p
        t = d[p]; p += 1
        if t == 0: return None
        if t == 1:  # list
            items = []
            while d[p] != 0:
                items.append(rval(prop))
            p += 1
            return items
        if t == 2: v = struct.unpack_from('<b', d, p)[0]; p += 1; return v
        if t == 3: v = struct.unpack_from('<h', d, p)[0]; p += 2; return v
        if t == 4: v = struct.unpack_from('<i', d, p)[0]; p += 4; return v
        if t == 5: p += 10; return '<extended>'
        if t in (6, 7): return repr(rstr()) if t == 6 else rstr()
        if t == 8: return False
        if t == 9: return True
        if t == 10:
            n = struct.unpack_from('<I', d, p)[0]; p += 4
            blob = d[p:p+n]; p += n
            imgcount[0] += 1
            fn = os.path.join(outdir, f"{os.path.basename(path)}_{prop}_{imgcount[0]}.bin")
            # Picture.Data: <classname shortstr><size:4><bmp>
            if blob[1:1+blob[0]] == b'TBitmap':
                bmp = blob[1+blob[0]+4:]
                fn = fn[:-4] + '.bmp'
                open(fn, 'wb').write(bmp)
            elif blob[:2] == b'BM' or True:
                open(fn, 'wb').write(blob)
            return f'<binary {n} bytes -> {os.path.basename(fn)}>'
        if t == 11:
            items = []
            while True:
                n = d[p]; p += 1
                if n == 0: break
                items.append(d[p:p+n].decode()); p += n
            return '[' + ', '.join(items) + ']'
        if t == 12:
            n = struct.unpack_from('<I', d, p)[0]; p += 4
            s = d[p:p+n].decode('cp1252'); p += n
            return repr(s)
        if t == 13: return 'nil'
        if t == 14:
            items = []
            while d[p] != 0:
                if d[p] in (2, 3, 4):
                    pass
                p += 1  # vaList marker
                while d[p] != 0:
                    name = rstr(); items.append((name, rval(name)))
                p += 1
            p += 1
            return items
        if t == 18:
            n = struct.unpack_from('<I', d, p)[0]; p += 4
            s = d[p:p+2*n].decode('utf-16le'); p += 2*n
            return repr(s)
        raise ValueError(f'type {t} at {p}')

    def robj(ind):
        nonlocal p
        flags = d[p]
        if flags & 0xF0 == 0xF0:
            p += 1
            if flags & 2: rval('pos')
        cls = rstr(); name = rstr()
        out.append('  ' * ind + f'object {name}: {cls}')
        while d[p] != 0:
            prop = rstr(); v = rval(prop)
            out.append('  ' * (ind + 1) + f'{prop} = {v}')
        p += 1
        while d[p] != 0:
            robj(ind + 1)
        p += 1
        out.append('  ' * ind + 'end')
    robj(0)
    return '\n'.join(out)

if __name__ == '__main__':
    outdir = sys.argv[1]
    for f in sys.argv[2:]:
        txt = parse(f, outdir)
        open(os.path.join(outdir, os.path.basename(f) + '.txt'), 'w').write(txt)
        print(f, 'ok', len(txt.splitlines()), 'lines')
