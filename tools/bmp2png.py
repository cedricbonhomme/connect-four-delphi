"""Convert 4/8/24-bit Windows .bmp files (and the 32x32 icon in a .res) to PNG, scaled x4.

Usage: python3 tools/bmp2png.py [--scale N] OUTDIR file.bmp [...]   (default scale: 4)
"""
import struct,zlib,sys
def readbmp(d):
    off=struct.unpack_from('<I',d,10)[0]; hs=struct.unpack_from('<I',d,14)[0]
    w,h,pl,bpp=struct.unpack_from('<iiHH',d,18)
    ncol=struct.unpack_from('<I',d,46)[0] or (1<<bpp if bpp<=8 else 0)
    pal=[(d[14+hs+i*4+2],d[14+hs+i*4+1],d[14+hs+i*4]) for i in range(ncol)]
    stride=((w*bpp+31)//32)*4; rows=[]
    for y in range(abs(h)):
        r=d[off+y*stride:off+(y+1)*stride]; px=[]
        for x in range(w):
            if bpp==4: px.append(pal[(r[x//2]>>(4*(1-x%2)))&15])
            elif bpp==8: px.append(pal[r[x]])
            elif bpp==24: px.append((r[3*x+2],r[3*x+1],r[3*x]))
        rows.append(px)
    if h>0: rows.reverse()
    return rows
def png(rows,fn,scale=4):
    h=len(rows); w=len(rows[0])
    raw=b''.join(b'\0'+bytes(c for p in r for _ in range(scale) for c in p) for r in rows for _ in range(scale))
    ch=lambda t,b: struct.pack('>I',len(b))+t+b+struct.pack('>I',zlib.crc32(t+b)&0xffffffff)
    open(fn,'wb').write(b'\x89PNG\r\n\x1a\n'+ch(b'IHDR',struct.pack('>IIBBBBB',w*scale,h*scale,8,2,0,0,0))+ch(b'IDAT',zlib.compress(raw))+ch(b'IEND',b''))
if __name__=='__main__':
    args=sys.argv[1:]; scale=4
    if args[0]=='--scale': scale=int(args[1]); args=args[2:]
    outdir=args[0]
    for a in args[1:]:
        d=open(a,'rb').read()
        if a.endswith('.res'):  # icon resource: BITMAPINFOHEADER at 0x40, fake BMP header
            i=d.index(b'\x28\x00\x00\x00\x20\x00\x00\x00\x40\x00')
            bi=d[i:i+40+16*4+512]; bi=bi[:8]+struct.pack('<i',32)+bi[12:]
            d=b'BM'+struct.pack('<IHHI',14+len(bi),0,0,14+40+64)+bi
        import os; png(readbmp(d),os.path.join(outdir,os.path.basename(a)+'.png'),scale)
