0000: 06 04        ld   b,$04
0002: 21 00 70     ld   hl,$7000
0005: 11 14 00     ld   de,$0014
0008: 1a           ld   a,(de)
0009: be           cp   (hl)
000a: c2 00 01     jp   nz,$0100
000d: 13           inc  de
000e: 23           inc  hl
000f: 10 f7        djnz $0008
0011: c3 06 70     jp   $7006
0014: 55           ld   d,l
0015: aa           xor  d
0016: 00           nop
0017: ff           rst  $38
0018: 19           add  hl,de
0019: 00           nop
001a: 00           nop
001b: 00           nop
001c: 00           nop
001d: 00           nop
001e: 00           nop
001f: 00           nop
0020: 00           nop
0021: 00           nop
0022: 00           nop
0023: 00           nop
0024: 00           nop
0025: 00           nop
0026: 00           nop
0027: 00           nop
0028: 00           nop
0029: 00           nop
002a: 00           nop
002b: 00           nop
002c: 00           nop
002d: 00           nop
002e: 00           nop
002f: 00           nop
0030: f3           di
0031: d3 00        out  ($00),a
0033: c3 30 00     jp   $0030
0036: 11 00 c3     ld   de,$C300
0039: 52           ld   d,d
003a: 09           add  hl,bc
003b: a7           and  a
003c: 00           nop
003d: 00           nop
003e: 00           nop
003f: 00           nop
0040: 00           nop
0041: 00           nop
0042: 00           nop
0043: 00           nop
0044: 00           nop
0045: 00           nop
0046: 00           nop
0047: 00           nop
0048: 00           nop
0049: 00           nop
004a: 00           nop
004b: 00           nop
004c: 00           nop
004d: 00           nop
004e: 00           nop
004f: 00           nop
0050: 00           nop
0051: 00           nop
0052: 00           nop
0053: 00           nop
0054: 00           nop
0055: 00           nop
0056: 00           nop
0057: 00           nop
0058: 00           nop
0059: 00           nop
005a: 00           nop
005b: 00           nop
005c: 00           nop
005d: 00           nop
005e: 00           nop
005f: 00           nop
0060: 00           nop
0061: 00           nop
0062: 00           nop
0063: 00           nop
0064: 00           nop
0065: 00           nop
0066: f3           di
0067: 21 ff 7f     ld   hl,$7FFF
006a: 2b           dec  hl
006b: d3 00        out  ($00),a
006d: 7c           ld   a,h
006e: b5           or   l
006f: c2 6a 00     jp   nz,$006A
0072: c3 00 00     jp   $0000
0075: 28 43        jr   z,$00BA
0077: 29           add  hl,hl
0078: 20 31        jr   nz,$00AB
007a: 39           add  hl,sp
007b: 38 31        jr   c,$00AE
007d: 20 50        jr   nz,$00CF
007f: 41           ld   b,c
0080: 43           ld   b,e
0081: 49           ld   c,c
0082: 46           ld   b,(hl)
0083: 49           ld   c,c
0084: 43           ld   b,e
0085: 20 4e        jr   nz,$00D5
0087: 4f           ld   c,a
0088: 56           ld   d,(hl)
0089: 45           ld   b,l
008a: 4c           ld   c,h
008b: 54           ld   d,h
008c: 59           ld   e,c
008d: 20 4d        jr   nz,$00DC
008f: 46           ld   b,(hl)
0090: 47           ld   b,a
0091: 2e 20        ld   l,$20
0093: 49           ld   c,c
0094: 4e           ld   c,(hl)
0095: 43           ld   b,e
0096: 2e 20        ld   l,$20
0098: 50           ld   d,b
0099: 52           ld   d,d
009a: 4f           ld   c,a
009b: 47           ld   b,a
009c: 52           ld   d,d
009d: 41           ld   b,c
009e: 4d           ld   c,l
009f: 20 44        jr   nz,$00E5
00a1: 45           ld   b,l
00a2: 56           ld   d,(hl)
00a3: 45           ld   b,l
00a4: 4c           ld   c,h
00a5: 4f           ld   c,a
00a6: 50           ld   d,b
00a7: 45           ld   b,l
00a8: 44           ld   b,h
00a9: 20 42        jr   nz,$00ED
00ab: 59           ld   e,c
00ac: 20 50        jr   nz,$00FE
00ae: 48           ld   c,b
00af: 49           ld   c,c
00b0: 4c           ld   c,h
00b1: 49           ld   c,c
00b2: 50           ld   d,b
00b3: 20 4c        jr   nz,$0101
00b5: 49           ld   c,c
00b6: 45           ld   b,l
00b7: 42           ld   b,d
00b8: 45           ld   b,l
00b9: 52           ld   d,d
00ba: 4d           ld   c,l
00bb: 41           ld   b,c
00bc: 4e           ld   c,(hl)
00bd: 0d           dec  c
00be: 0a           ld   a,(bc)
00bf: 20 20        jr   nz,$00E1
00c1: 20 20        jr   nz,$00E3
00c3: 20 20        jr   nz,$00E5
00c5: 20 20        jr   nz,$00E7
00c7: 20 20        jr   nz,$00E9
00c9: 20 20        jr   nz,$00EB
00cb: 20 20        jr   nz,$00ED
00cd: 20 20        jr   nz,$00EF
00cf: 20 20        jr   nz,$00F1
00d1: 20 20        jr   nz,$00F3
00d3: 20 20        jr   nz,$00F5
00d5: 20 20        jr   nz,$00F7
00d7: 20 20        jr   nz,$00F9
00d9: 20 20        jr   nz,$00FB
00db: 20 20        jr   nz,$00FD
00dd: 20 20        jr   nz,$00FF
00df: 20 20        jr   nz,$0101
00e1: 20 20        jr   nz,$0103
00e3: 20 20        jr   nz,$0105
00e5: 20 20        jr   nz,$0107
00e7: 20 20        jr   nz,$0109
00e9: 20 20        jr   nz,$010B
00eb: 20 20        jr   nz,$010D
00ed: 0d           dec  c
00ee: 0a           ld   a,(bc)
00ef: 20 20        jr   nz,$0111
00f1: 20 20        jr   nz,$0113
00f3: 20 20        jr   nz,$0115
00f5: 20 20        jr   nz,$0117
00f7: 20 f1        jr   nz,$00EA
00f9: 00           nop
00fa: 00           nop
00fb: 00           nop
00fc: 00           nop
00fd: 00           nop
00fe: 00           nop
00ff: 00           nop
0100: d3 00        out  ($00),a
0102: ed 73 02 80  ld   ($8002),sp
0106: 31 00 8c     ld   sp,$8C00
0109: f3           di
010a: 21 52 09     ld   hl,$0952
010d: 22 39 00     ld   ($0039),hl
0110: 3e c3        ld   a,$C3
0112: 32 38 00     ld   ($0038),a
0115: ed 56        im   1
0117: cd 09 07     call $0709
011a: cd 13 5c     call $5C13
011d: 3e ff        ld   a,$FF
011f: 32 08 80     ld   ($8008),a
0122: 3e 13        ld   a,$13
0124: d3 50        out  ($50),a
0126: 21 59 06     ld   hl,$0659
0129: fd 21 00 c5  ld   iy,$C500
012d: cd 84 0b     call $0B84
0130: 3e b4        ld   a,$B4
0132: cd 74 0b     call $0B74
0135: cd bd 0a     call $0ABD
0138: cd 0f 09     call $090F
013b: 3a 0a 80     ld   a,($800A)
013e: e6 f0        and  $F0
0140: fe 70        cp   $70
0142: c2 4d 01     jp   nz,$014D
0145: cd 97 62     call $6297
0148: d3 00        out  ($00),a
014a: c3 38 01     jp   $0138
014d: d3 00        out  ($00),a
014f: 3e 00        ld   a,$00
0151: 32 3c 82     ld   ($823C),a
0154: 3e 00        ld   a,$00
0156: 32 8d 82     ld   ($828D),a
0159: 3e 00        ld   a,$00
015b: 32 00 80     ld   ($8000),a
015e: cd a6 04     call $04A6
0161: cd bd 0a     call $0ABD
0164: cd 4b 05     call $054B
0167: cd 35 3a     call $3A35
016a: cd 63 08     call $0863
016d: cd 31 1a     call $1A31
0170: cd 06 26     call $2606
0173: cd 06 2a     call $2A06
0176: cd a6 2a     call $2AA6
0179: cd bb 2c     call $2CBB
017c: cd b5 39     call $39B5
017f: 3e 00        ld   a,$00
0181: 32 c0 e0     ld   ($E0C0),a
0184: cd 54 0e     call $0E54
0187: 3e 02        ld   a,$02
0189: 32 a3 e0     ld   ($E0A3),a
018c: cd 60 0f     call $0F60
018f: 3a b5 82     ld   a,($82B5)
0192: b7           or   a
0193: c2 25 02     jp   nz,$0225
0196: cd 1b 26     call $261B
0199: 3e 01        ld   a,$01
019b: 32 c0 e0     ld   ($E0C0),a
019e: cd 04 0f     call $0F04
01a1: cd 60 0f     call $0F60
01a4: 3e 02        ld   a,$02
01a6: 32 c0 e0     ld   ($E0C0),a
01a9: cd 04 0f     call $0F04
01ac: cd 60 0f     call $0F60
01af: 3e 03        ld   a,$03
01b1: 32 c0 e0     ld   ($E0C0),a
01b4: cd 04 0f     call $0F04
01b7: cd 60 0f     call $0F60
01ba: 3e 04        ld   a,$04
01bc: 32 c0 e0     ld   ($E0C0),a
01bf: cd 04 0f     call $0F04
01c2: cd 60 0f     call $0F60
01c5: 3e 10        ld   a,$10
01c7: 32 01 80     ld   ($8001),a
01ca: cd 4f 0b     call $0B4F
01cd: 3e 3f        ld   a,$3F
01cf: d3 74        out  ($74),a
01d1: 3e 3f        ld   a,$3F
01d3: d3 7c        out  ($7C),a
01d5: cd 4f 0b     call $0B4F
01d8: 3e 03        ld   a,$03
01da: d3 74        out  ($74),a
01dc: 3e 03        ld   a,$03
01de: d3 7c        out  ($7C),a
01e0: cd 4f 0b     call $0B4F
01e3: 3e c0        ld   a,$C0
01e5: d3 74        out  ($74),a
01e7: 3e c0        ld   a,$C0
01e9: d3 7c        out  ($7C),a
01eb: cd 4f 0b     call $0B4F
01ee: 3e 30        ld   a,$30
01f0: d3 74        out  ($74),a
01f2: 3e 30        ld   a,$30
01f4: d3 7c        out  ($7C),a
01f6: 3e 00        ld   a,$00
01f8: 32 c0 e0     ld   ($E0C0),a
01fb: 3e ff        ld   a,$FF
01fd: 32 aa e0     ld   ($E0AA),a
0200: cd 54 0e     call $0E54
0203: 3e 02        ld   a,$02
0205: 32 a3 e0     ld   ($E0A3),a
0208: cd 60 0f     call $0F60
020b: 3a 01 80     ld   a,($8001)
020e: 3d           dec  a
020f: 32 01 80     ld   ($8001),a
0212: c2 ca 01     jp   nz,$01CA
0215: 3e 00        ld   a,$00
0217: 32 c0 e0     ld   ($E0C0),a
021a: 3e 00        ld   a,$00
021c: 32 a3 e0     ld   ($E0A3),a
021f: cd f5 2a     call $2AF5
0222: c3 70 02     jp   $0270
0225: cd 1b 26     call $261B
0228: 3e 00        ld   a,$00
022a: 32 c0 e0     ld   ($E0C0),a
022d: cd 54 0e     call $0E54
0230: cd 60 0f     call $0F60
0233: 3e 01        ld   a,$01
0235: 32 c0 e0     ld   ($E0C0),a
0238: cd 04 0f     call $0F04
023b: cd 60 0f     call $0F60
023e: 3e 02        ld   a,$02
0240: 32 c0 e0     ld   ($E0C0),a
0243: cd 04 0f     call $0F04
0246: cd 60 0f     call $0F60
0249: 3e 03        ld   a,$03
024b: 32 c0 e0     ld   ($E0C0),a
024e: cd 04 0f     call $0F04
0251: cd 60 0f     call $0F60
0254: 3e 04        ld   a,$04
0256: 32 c0 e0     ld   ($E0C0),a
0259: cd 04 0f     call $0F04
025c: cd 60 0f     call $0F60
025f: cd df 16     call $16DF
0262: 3a b5 82     ld   a,($82B5)
0265: b7           or   a
0266: ca 70 02     jp   z,$0270
0269: 3a 93 82     ld   a,($8293)
026c: b7           or   a
026d: c2 d5 27     jp   nz,$27D5
0270: 3a 00 80     ld   a,($8000)
0273: b7           or   a
0274: ca 7f 02     jp   z,$027F
0277: cd 48 2d     call $2D48
027a: 3e 00        ld   a,$00
027c: 32 00 80     ld   ($8000),a
027f: 3a 3c 82     ld   a,($823C)
0282: b7           or   a
0283: ca 91 02     jp   z,$0291
0286: cd 23 1d     call $1D23
0289: 3e 00        ld   a,$00
028b: 32 3c 82     ld   ($823C),a
028e: c3 4d 01     jp   $014D
0291: cd 0b 20     call $200B
0294: 3a 54 82     ld   a,($8254)
0297: b7           or   a
0298: ca d3 02     jp   z,$02D3
029b: 3a b5 82     ld   a,($82B5)
029e: b7           or   a
029f: c2 c6 03     jp   nz,$03C6
02a2: cd df 16     call $16DF
02a5: 3a b7 82     ld   a,($82B7)
02a8: cb 47        bit  0,a
02aa: c2 c0 02     jp   nz,$02C0
02ad: 3a 75 82     ld   a,($8275)
02b0: 3d           dec  a
02b1: 32 75 82     ld   ($8275),a
02b4: cc 00 03     call z,$0300
02b7: cd 7a 29     call $297A
02ba: cd 4f 0b     call $0B4F
02bd: c3 4d 01     jp   $014D
02c0: 3a 76 82     ld   a,($8276)
02c3: 3d           dec  a
02c4: 32 76 82     ld   ($8276),a
02c7: cc 0f 03     call z,$030F
02ca: cd 7a 29     call $297A
02cd: cd 4f 0b     call $0B4F
02d0: c3 4d 01     jp   $014D
02d3: cd 4f 0b     call $0B4F
02d6: cd fe 16     call $16FE
02d9: c3 25 02     jp   $0225
02dc: cd bd 0a     call $0ABD
02df: 3e 13        ld   a,$13
02e1: d3 50        out  ($50),a
02e3: fd 21 00 c8  ld   iy,$C800
02e7: 3e 02        ld   a,$02
02e9: 32 41 86     ld   ($8641),a
02ec: 3e 06        ld   a,$06
02ee: 32 42 86     ld   ($8642),a
02f1: 21 94 05     ld   hl,$0594
02f4: cd df 16     call $16DF
02f7: cd f8 36     call $36F8
02fa: 3e f0        ld   a,$F0
02fc: cd 74 0b     call $0B74
02ff: c9           ret
0300: 21 bc 82     ld   hl,$82BC
0303: 22 94 8a     ld   ($8A94),hl
0306: cd 58 5d     call $5D58
0309: 21 61 05     ld   hl,$0561
030c: c3 1b 03     jp   $031B
030f: 21 c5 82     ld   hl,$82C5
0312: 22 94 8a     ld   ($8A94),hl
0315: cd 58 5d     call $5D58
0318: 21 bc 05     ld   hl,$05BC
031b: e5           push hl
031c: cd bd 0a     call $0ABD
031f: e1           pop  hl
0320: 3e 13        ld   a,$13
0322: d3 50        out  ($50),a
0324: fd 21 00 c9  ld   iy,$C900
0328: cd 84 0b     call $0B84
032b: 3a 75 82     ld   a,($8275)
032e: 47           ld   b,a
032f: 3a 76 82     ld   a,($8276)
0332: 80           add  a,b
0333: b7           or   a
0334: ca 3f 03     jp   z,$033F
0337: 3e eb        ld   a,$EB
0339: 32 01 80     ld   ($8001),a
033c: c3 70 03     jp   $0370
033f: 3e ff        ld   a,$FF
0341: 32 b5 82     ld   ($82B5),a
0344: 3e ff        ld   a,$FF
0346: 32 08 80     ld   ($8008),a
0349: 3e c0        ld   a,$C0
034b: 32 01 80     ld   ($8001),a
034e: 3e 09        ld   a,$09
0350: d3 33        out  ($33),a
0352: 3e 0d        ld   a,$0D
0354: d3 33        out  ($33),a
0356: 3e 0b        ld   a,$0B
0358: d3 33        out  ($33),a
035a: cd 1e 36     call $361E
035d: cd cd 36     call $36CD
0360: cd 70 03     call $0370
0363: 3e 00        ld   a,$00
0365: 32 b7 82     ld   ($82B7),a
0368: 3a 93 82     ld   a,($8293)
036b: b7           or   a
036c: c2 d5 27     jp   nz,$27D5
036f: c9           ret
0370: 3e 03        ld   a,$03
0372: d3 70        out  ($70),a
0374: fd 21 00 d0  ld   iy,$D000
0378: 3e 02        ld   a,$02
037a: 32 41 86     ld   ($8641),a
037d: 3e 03        ld   a,$03
037f: 32 42 86     ld   ($8642),a
0382: 3e 12        ld   a,$12
0384: d3 50        out  ($50),a
0386: 21 a2 05     ld   hl,$05A2
0389: cd df 16     call $16DF
038c: cd f8 36     call $36F8
038f: fd 21 00 d4  ld   iy,$D400
0393: 3e 12        ld   a,$12
0395: d3 50        out  ($50),a
0397: 21 b2 05     ld   hl,$05B2
039a: cd df 16     call $16DF
039d: cd f8 36     call $36F8
03a0: 3e 04        ld   a,$04
03a2: cd 74 0b     call $0B74
03a5: 3a 01 80     ld   a,($8001)
03a8: e6 3f        and  $3F
03aa: ca af 03     jp   z,$03AF
03ad: d3 72        out  ($72),a
03af: 3a 01 80     ld   a,($8001)
03b2: 3c           inc  a
03b3: 32 01 80     ld   ($8001),a
03b6: c2 a0 03     jp   nz,$03A0
03b9: cd bd 0a     call $0ABD
03bc: cd d3 08     call $08D3
03bf: c9           ret
03c0: 00           nop
03c1: 00           nop
03c2: 00           nop
03c3: 00           nop
03c4: 00           nop
03c5: e7           rst  $20
03c6: cd df 16     call $16DF
03c9: 3a 93 82     ld   a,($8293)
03cc: b7           or   a
03cd: c2 d5 27     jp   nz,$27D5
03d0: 3a 08 80     ld   a,($8008)
03d3: 3c           inc  a
03d4: e6 03        and  $03
03d6: 32 08 80     ld   ($8008),a
03d9: fe 00        cp   $00
03db: ca 05 04     jp   z,$0405
03de: fe 01        cp   $01
03e0: ca 0b 04     jp   z,$040B
03e3: fe 02        cp   $02
03e5: ca 11 04     jp   z,$0411
03e8: 3e 00        ld   a,$00
03ea: 32 3a 81     ld   ($813A),a
03ed: 3e 00        ld   a,$00
03ef: 32 3b 81     ld   ($813B),a
03f2: 3e 00        ld   a,$00
03f4: 32 8b 82     ld   ($828B),a
03f7: 3e 00        ld   a,$00
03f9: 32 b7 82     ld   ($82B7),a
03fc: cd 35 3a     call $3A35
03ff: cd 32 19     call $1932
0402: c3 4d 01     jp   $014D
0405: cd dc 02     call $02DC
0408: c3 c6 03     jp   $03C6
040b: cd 17 04     call $0417
040e: c3 c6 03     jp   $03C6
0411: cd e2 5a     call $5AE2
0414: c3 c6 03     jp   $03C6
0417: cd bd 0a     call $0ABD
041a: fd 21 00 c4  ld   iy,$C400
041e: 3e 01        ld   a,$01
0420: d3 50        out  ($50),a
0422: 3e 04        ld   a,$04
0424: 32 41 86     ld   ($8641),a
0427: 3e 0f        ld   a,$0F
0429: 32 42 86     ld   ($8642),a
042c: 21 80 04     ld   hl,$0480
042f: cd df 16     call $16DF
0432: cd f8 36     call $36F8
0435: 3e 27        ld   a,$27
0437: d3 50        out  ($50),a
0439: 21 87 04     ld   hl,$0487
043c: fd 21 00 dc  ld   iy,$DC00
0440: cd 84 0b     call $0B84
0443: 3e 1e        ld   a,$1E
0445: 32 01 80     ld   ($8001),a
0448: 3e 30        ld   a,$30
044a: d3 70        out  ($70),a
044c: 3e 03        ld   a,$03
044e: d3 71        out  ($71),a
0450: 3e 04        ld   a,$04
0452: cd 74 0b     call $0B74
0455: 3e 30        ld   a,$30
0457: d3 71        out  ($71),a
0459: 3e 03        ld   a,$03
045b: d3 70        out  ($70),a
045d: 3e 02        ld   a,$02
045f: cd 74 0b     call $0B74
0462: 3a 93 82     ld   a,($8293)
0465: b7           or   a
0466: c2 d5 27     jp   nz,$27D5
0469: 3a 01 80     ld   a,($8001)
046c: 3d           dec  a
046d: 32 01 80     ld   ($8001),a
0470: c2 48 04     jp   nz,$0448
0473: cd f1 08     call $08F1
0476: cd bd 0a     call $0ABD
0479: cd 4f 0b     call $0B4F
047c: cd d3 08     call $08D3
047f: c9           ret
0480: 20 54        jr   nz,$04D6
0482: 48           ld   c,b
0483: 49           ld   c,c
0484: 45           ld   b,l
0485: 46           ld   b,(hl)
0486: 00           nop
0487: 20 40        jr   nz,$04C9
0489: 31 39 38     ld   sp,$3839
048c: 31 20 50     ld   sp,$5020
048f: 41           ld   b,c
0490: 43           ld   b,e
0491: 49           ld   c,c
0492: 46           ld   b,(hl)
0493: 49           ld   c,c
0494: 43           ld   b,e
0495: 20 4e        jr   nz,$04E5
0497: 4f           ld   c,a
0498: 56           ld   d,(hl)
0499: 45           ld   b,l
049a: 4c           ld   c,h
049b: 54           ld   d,h
049c: 59           ld   e,c
049d: 20 4d        jr   nz,$04EC
049f: 46           ld   b,(hl)
04a0: 47           ld   b,a
04a1: 20 49        jr   nz,$04EC
04a3: 4e           ld   c,(hl)
04a4: 43           ld   b,e
04a5: 00           nop
04a6: 3a b5 82     ld   a,($82B5)
04a9: b7           or   a
04aa: c0           ret  nz
04ab: 3e 09        ld   a,$09
04ad: d3 33        out  ($33),a
04af: cd bd 0a     call $0ABD
04b2: cd 4f 0b     call $0B4F
04b5: 3e 20        ld   a,$20
04b7: d3 70        out  ($70),a
04b9: cd 06 2a     call $2A06
04bc: cd a6 2a     call $2AA6
04bf: 3a b7 82     ld   a,($82B7)
04c2: cb 47        bit  0,a
04c4: c2 cd 04     jp   nz,$04CD
04c7: 21 0d 06     ld   hl,$060D
04ca: c3 d0 04     jp   $04D0
04cd: 21 27 06     ld   hl,$0627
04d0: 3e 27        ld   a,$27
04d2: d3 50        out  ($50),a
04d4: fd 21 00 c9  ld   iy,$C900
04d8: cd 84 0b     call $0B84
04db: 3a b7 82     ld   a,($82B7)
04de: cb 47        bit  0,a
04e0: c2 e9 04     jp   nz,$04E9
04e3: 3a 75 82     ld   a,($8275)
04e6: c3 ec 04     jp   $04EC
04e9: 3a 76 82     ld   a,($8276)
04ec: c6 30        add  a,$30
04ee: 32 04 80     ld   ($8004),a
04f1: 3e 00        ld   a,$00
04f3: 32 05 80     ld   ($8005),a
04f6: fd 22 06 80  ld   ($8006),iy
04fa: 3a 04 80     ld   a,($8004)
04fd: fe 31        cp   $31
04ff: c2 0c 05     jp   nz,$050C
0502: 3e 26        ld   a,$26
0504: d3 50        out  ($50),a
0506: 21 ed 05     ld   hl,$05ED
0509: cd 84 0b     call $0B84
050c: cd d8 38     call $38D8
050f: fd 22 06 80  ld   ($8006),iy
0513: 3e 08        ld   a,$08
0515: 32 01 80     ld   ($8001),a
0518: fd 2a 06 80  ld   iy,($8006)
051c: 3e 01        ld   a,$01
051e: d3 50        out  ($50),a
0520: 21 41 06     ld   hl,$0641
0523: cd 7c 0b     call $0B7C
0526: 3e 15        ld   a,$15
0528: cd 74 0b     call $0B74
052b: 3a 01 80     ld   a,($8001)
052e: 3d           dec  a
052f: 32 01 80     ld   ($8001),a
0532: c2 18 05     jp   nz,$0518
0535: cd bd 0a     call $0ABD
0538: cd 4f 0b     call $0B4F
053b: cd d3 08     call $08D3
053e: 3e 0a        ld   a,$0A
0540: d3 33        out  ($33),a
0542: 3e 08        ld   a,$08
0544: d3 33        out  ($33),a
0546: 3e 0d        ld   a,$0D
0548: d3 33        out  ($33),a
054a: c9           ret
054b: 3a b7 82     ld   a,($82B7)
054e: cb 47        bit  0,a
0550: c2 5a 05     jp   nz,$055A
0553: 3a 3a 81     ld   a,($813A)
0556: 32 8b 82     ld   ($828B),a
0559: c9           ret
055a: 3a 3b 81     ld   a,($813B)
055d: 32 8b 82     ld   ($828B),a
0560: c9           ret
0561: 20 20        jr   nz,$0583
0563: 20 20        jr   nz,$0585
0565: 20 20        jr   nz,$0587
0567: 20 20        jr   nz,$0589
0569: 20 20        jr   nz,$058B
056b: 50           ld   d,b
056c: 4c           ld   c,h
056d: 41           ld   b,c
056e: 59           ld   e,c
056f: 45           ld   b,l
0570: 52           ld   d,d
0571: 20 31        jr   nz,$05A4
0573: 3a 0d 0a     ld   a,($0A0D)
0576: 0d           dec  c
0577: 0a           ld   a,(bc)
0578: 20 20        jr   nz,$059A
057a: 20 20        jr   nz,$059C
057c: 20 20        jr   nz,$059E
057e: 20 20        jr   nz,$05A0
0580: 20 3c        jr   nz,$05BE
0582: 47           ld   b,a
0583: 41           ld   b,c
0584: 4d           ld   c,l
0585: 45           ld   b,l
0586: 20 4f        jr   nz,$05D7
0588: 56           ld   d,(hl)
0589: 45           ld   b,l
058a: 52           ld   d,d
058b: 3e 0d        ld   a,$0D
058d: 0a           ld   a,(bc)
058e: 20 20        jr   nz,$05B0
0590: 20 20        jr   nz,$05B2
0592: 20 00        jr   nz,$0594
0594: 20 20        jr   nz,$05B6
0596: 3c           inc  a
0597: 47           ld   b,a
0598: 41           ld   b,c
0599: 4d           ld   c,l
059a: 45           ld   b,l
059b: 20 4f        jr   nz,$05EC
059d: 56           ld   d,(hl)
059e: 45           ld   b,l
059f: 52           ld   d,d
05a0: 3e 00        ld   a,$00
05a2: 20 43        jr   nz,$05E7
05a4: 52           ld   d,d
05a5: 49           ld   c,c
05a6: 4d           ld   c,l
05a7: 45           ld   b,l
05a8: 20 44        jr   nz,$05EE
05aa: 4f           ld   c,a
05ab: 45           ld   b,l
05ac: 53           ld   d,e
05ad: 4e           ld   c,(hl)
05ae: 27           daa
05af: 54           ld   d,h
05b0: 20 00        jr   nz,$05B2
05b2: 20 20        jr   nz,$05D4
05b4: 20 20        jr   nz,$05D6
05b6: 20 50        jr   nz,$0608
05b8: 41           ld   b,c
05b9: 59           ld   e,c
05ba: 21 00 20     ld   hl,$2000
05bd: 20 20        jr   nz,$05DF
05bf: 20 20        jr   nz,$05E1
05c1: 20 20        jr   nz,$05E3
05c3: 20 20        jr   nz,$05E5
05c5: 20 50        jr   nz,$0617
05c7: 4c           ld   c,h
05c8: 41           ld   b,c
05c9: 59           ld   e,c
05ca: 45           ld   b,l
05cb: 52           ld   d,d
05cc: 20 32        jr   nz,$0600
05ce: 3a 0d 0a     ld   a,($0A0D)
05d1: 0d           dec  c
05d2: 0a           ld   a,(bc)
05d3: 20 20        jr   nz,$05F5
05d5: 20 20        jr   nz,$05F7
05d7: 20 20        jr   nz,$05F9
05d9: 20 20        jr   nz,$05FB
05db: 20 3c        jr   nz,$0619
05dd: 47           ld   b,a
05de: 41           ld   b,c
05df: 4d           ld   c,l
05e0: 45           ld   b,l
05e1: 20 4f        jr   nz,$0632
05e3: 56           ld   d,(hl)
05e4: 45           ld   b,l
05e5: 52           ld   d,d
05e6: 3e 0d        ld   a,$0D
05e8: 0a           ld   a,(bc)
05e9: 20 20        jr   nz,$060B
05eb: 20 00        jr   nz,$05ED
05ed: 20 20        jr   nz,$060F
05ef: 54           ld   d,h
05f0: 48           ld   c,b
05f1: 49           ld   c,c
05f2: 53           ld   d,e
05f3: 20 49        jr   nz,$063E
05f5: 53           ld   d,e
05f6: 20 59        jr   nz,$0651
05f8: 4f           ld   c,a
05f9: 55           ld   d,l
05fa: 52           ld   d,d
05fb: 20 4c        jr   nz,$0649
05fd: 41           ld   b,c
05fe: 53           ld   d,e
05ff: 54           ld   d,h
0600: 20 43        jr   nz,$0645
0602: 48           ld   c,b
0603: 41           ld   b,c
0604: 4e           ld   c,(hl)
0605: 43           ld   b,e
0606: 45           ld   b,l
0607: 21 0d 0a     ld   hl,$0A0D
060a: 0d           dec  c
060b: 0a           ld   a,(bc)
060c: 00           nop
060d: 20 20        jr   nz,$062F
060f: 20 20        jr   nz,$0631
0611: 20 20        jr   nz,$0633
0613: 20 20        jr   nz,$0635
0615: 20 20        jr   nz,$0637
0617: 20 50        jr   nz,$0669
0619: 4c           ld   c,h
061a: 41           ld   b,c
061b: 59           ld   e,c
061c: 45           ld   b,l
061d: 52           ld   d,d
061e: 20 3c        jr   nz,$065C
0620: 31 3e 0d     ld   sp,$0D3E
0623: 0a           ld   a,(bc)
0624: 0d           dec  c
0625: 0a           ld   a,(bc)
0626: 00           nop
0627: 20 20        jr   nz,$0649
0629: 20 20        jr   nz,$064B
062b: 20 20        jr   nz,$064D
062d: 20 20        jr   nz,$064F
062f: 20 20        jr   nz,$0651
0631: 20 50        jr   nz,$0683
0633: 4c           ld   c,h
0634: 41           ld   b,c
0635: 59           ld   e,c
0636: 45           ld   b,l
0637: 52           ld   d,d
0638: 20 3c        jr   nz,$0676
063a: 32 3e 0d     ld   ($0D3E),a
063d: 0a           ld   a,(bc)
063e: 0d           dec  c
063f: 0a           ld   a,(bc)
0640: 00           nop
0641: 20 20        jr   nz,$0663
0643: 20 20        jr   nz,$0665
0645: 20 20        jr   nz,$0667
0647: 20 20        jr   nz,$0669
0649: 2d           dec  l
064a: 3e 20        ld   a,$20
064c: 47           ld   b,a
064d: 45           ld   b,l
064e: 54           ld   d,h
064f: 20 52        jr   nz,$06A3
0651: 45           ld   b,l
0652: 41           ld   b,c
0653: 44           ld   b,h
0654: 59           ld   e,c
0655: 20 3c        jr   nz,$0693
0657: 2d           dec  l
0658: 00           nop
0659: 20 20        jr   nz,$067B
065b: 20 20        jr   nz,$067D
065d: 20 20        jr   nz,$067F
065f: 54           ld   d,h
0660: 20 48        jr   nz,$06AA
0662: 20 49        jr   nz,$06AD
0664: 20 45        jr   nz,$06AB
0666: 20 46        jr   nz,$06AE
0668: 20 2d        jr   nz,$0697
066a: 0d           dec  c
066b: 0a           ld   a,(bc)
066c: 0d           dec  c
066d: 0a           ld   a,(bc)
066e: 0d           dec  c
066f: 0a           ld   a,(bc)
0670: 20 20        jr   nz,$0692
0672: 57           ld   d,a
0673: 52           ld   d,d
0674: 49           ld   c,c
0675: 54           ld   d,h
0676: 54           ld   d,h
0677: 45           ld   b,l
0678: 4e           ld   c,(hl)
0679: 20 42        jr   nz,$06BD
067b: 59           ld   e,c
067c: 20 50        jr   nz,$06CE
067e: 48           ld   c,b
067f: 49           ld   c,c
0680: 4c           ld   c,h
0681: 49           ld   c,c
0682: 50           ld   d,b
0683: 20 4c        jr   nz,$06D1
0685: 49           ld   c,c
0686: 45           ld   b,l
0687: 42           ld   b,d
0688: 45           ld   b,l
0689: 52           ld   d,d
068a: 4d           ld   c,l
068b: 41           ld   b,c
068c: 4e           ld   c,(hl)
068d: 0d           dec  c
068e: 0a           ld   a,(bc)
068f: 0d           dec  c
0690: 0a           ld   a,(bc)
0691: 20 43        jr   nz,$06D6
0693: 4f           ld   c,a
0694: 50           ld   d,b
0695: 59           ld   e,c
0696: 52           ld   d,d
0697: 49           ld   c,c
0698: 47           ld   b,a
0699: 48           ld   c,b
069a: 54           ld   d,h
069b: 20 31        jr   nz,$06CE
069d: 39           add  hl,sp
069e: 38 31        jr   c,$06D1
06a0: 0d           dec  c
06a1: 0a           ld   a,(bc)
06a2: 20 50        jr   nz,$06F4
06a4: 41           ld   b,c
06a5: 43           ld   b,e
06a6: 49           ld   c,c
06a7: 46           ld   b,(hl)
06a8: 49           ld   c,c
06a9: 43           ld   b,e
06aa: 20 4e        jr   nz,$06FA
06ac: 4f           ld   c,a
06ad: 56           ld   d,(hl)
06ae: 45           ld   b,l
06af: 4c           ld   c,h
06b0: 54           ld   d,h
06b1: 59           ld   e,c
06b2: 20 4d        jr   nz,$0701
06b4: 46           ld   b,(hl)
06b5: 47           ld   b,a
06b6: 2e 20        ld   l,$20
06b8: 49           ld   c,c
06b9: 4e           ld   c,(hl)
06ba: 43           ld   b,e
06bb: 2e 0d        ld   l,$0D
06bd: 0a           ld   a,(bc)
06be: 0d           dec  c
06bf: 0a           ld   a,(bc)
06c0: 20 41        jr   nz,$0703
06c2: 4c           ld   c,h
06c3: 4c           ld   c,h
06c4: 20 52        jr   nz,$0718
06c6: 49           ld   c,c
06c7: 47           ld   b,a
06c8: 48           ld   c,b
06c9: 54           ld   d,h
06ca: 53           ld   d,e
06cb: 20 52        jr   nz,$071F
06cd: 45           ld   b,l
06ce: 53           ld   d,e
06cf: 45           ld   b,l
06d0: 52           ld   d,d
06d1: 56           ld   d,(hl)
06d2: 45           ld   b,l
06d3: 44           ld   b,h
06d4: 20 0d        jr   nz,$06E3
06d6: 0a           ld   a,(bc)
06d7: 0d           dec  c
06d8: 0a           ld   a,(bc)
06d9: 0d           dec  c
06da: 0a           ld   a,(bc)
06db: 0d           dec  c
06dc: 0a           ld   a,(bc)
06dd: 20 20        jr   nz,$06FF
06df: 20 20        jr   nz,$0701
06e1: 20 55        jr   nz,$0738
06e3: 50           ld   d,b
06e4: 52           ld   d,d
06e5: 49           ld   c,c
06e6: 47           ld   b,a
06e7: 48           ld   c,b
06e8: 54           ld   d,h
06e9: 2f           cpl
06ea: 43           ld   b,e
06eb: 4f           ld   c,a
06ec: 43           ld   b,e
06ed: 4b           ld   c,e
06ee: 54           ld   d,h
06ef: 41           ld   b,c
06f0: 49           ld   c,c
06f1: 4c           ld   c,h
06f2: 0d           dec  c
06f3: 0a           ld   a,(bc)
06f4: 20 20        jr   nz,$0716
06f6: 20 20        jr   nz,$0718
06f8: 20 56        jr   nz,$0750
06fa: 45           ld   b,l
06fb: 52           ld   d,d
06fc: 53           ld   d,e
06fd: 49           ld   c,c
06fe: 4f           ld   c,a
06ff: 4e           ld   c,(hl)
0700: 23           inc  hl
0701: 20 30        jr   nz,$0733
0703: 31 31 30     ld   sp,$3031
0706: 38 32        jr   c,$073A
0708: 00           nop
0709: d3 00        out  ($00),a
070b: 3e 00        ld   a,$00
070d: d3 10        out  ($10),a
070f: 3e 00        ld   a,$00
0711: 32 9f 80     ld   ($809F),a
0714: cd 25 17     call $1725
0717: 3e 82        ld   a,$82
0719: d3 33        out  ($33),a
071b: 3e 00        ld   a,$00
071d: d3 30        out  ($30),a
071f: 3e ff        ld   a,$FF
0721: d3 32        out  ($32),a
0723: cd 0f 09     call $090F
0726: 3e 09        ld   a,$09
0728: d3 33        out  ($33),a
072a: 3e 0d        ld   a,$0D
072c: d3 33        out  ($33),a
072e: 3e 0b        ld   a,$0B
0730: d3 33        out  ($33),a
0732: cd 96 08     call $0896
0735: 3e 00        ld   a,$00
0737: 32 75 82     ld   ($8275),a
073a: 3e 00        ld   a,$00
073c: 32 76 82     ld   ($8276),a
073f: af           xor  a
0740: 32 93 82     ld   ($8293),a
0743: 32 92 82     ld   ($8292),a
0746: 32 94 82     ld   ($8294),a
0749: cd 0e 08     call $080E
074c: cd 63 08     call $0863
074f: cd 06 26     call $2606
0752: cd 08 19     call $1908
0755: 3e 00        ld   a,$00
0757: 32 b7 82     ld   ($82B7),a
075a: cd 32 19     call $1932
075d: 3e 01        ld   a,$01
075f: 32 b7 82     ld   ($82B7),a
0762: cd 32 19     call $1932
0765: 3e ff        ld   a,$FF
0767: 32 b5 82     ld   ($82B5),a
076a: 3e 00        ld   a,$00
076c: 32 b7 82     ld   ($82B7),a
076f: cd bd 0a     call $0ABD
0772: cd 0e 08     call $080E
0775: c9           ret
0776: d3 00        out  ($00),a
0778: f3           di
0779: 31 00 8c     ld   sp,$8C00
077c: cd d3 08     call $08D3
077f: cd bd 0a     call $0ABD
0782: 3e 00        ld   a,$00
0784: 32 b7 82     ld   ($82B7),a
0787: cd 0e 08     call $080E
078a: cd 4f 08     call $084F
078d: 32 75 82     ld   ($8275),a
0790: 3e 00        ld   a,$00
0792: 32 76 82     ld   ($8276),a
0795: cd 63 08     call $0863
0798: cd 06 26     call $2606
079b: cd 08 19     call $1908
079e: 3e 00        ld   a,$00
07a0: 32 b7 82     ld   ($82B7),a
07a3: cd 32 19     call $1932
07a6: 3e 01        ld   a,$01
07a8: 32 b7 82     ld   ($82B7),a
07ab: cd 32 19     call $1932
07ae: 3e 00        ld   a,$00
07b0: 32 b7 82     ld   ($82B7),a
07b3: 3e 00        ld   a,$00
07b5: 32 b5 82     ld   ($82B5),a
07b8: 3e 00        ld   a,$00
07ba: 32 9f 80     ld   ($809F),a
07bd: cd 25 17     call $1725
07c0: c3 4d 01     jp   $014D
07c3: d3 00        out  ($00),a
07c5: f3           di
07c6: 31 00 8c     ld   sp,$8C00
07c9: cd d3 08     call $08D3
07cc: cd bd 0a     call $0ABD
07cf: cd 0e 08     call $080E
07d2: 3e 02        ld   a,$02
07d4: 32 b7 82     ld   ($82B7),a
07d7: cd 4f 08     call $084F
07da: 32 75 82     ld   ($8275),a
07dd: 32 76 82     ld   ($8276),a
07e0: cd 63 08     call $0863
07e3: cd 06 26     call $2606
07e6: cd 08 19     call $1908
07e9: 3e 00        ld   a,$00
07eb: 32 b7 82     ld   ($82B7),a
07ee: cd 32 19     call $1932
07f1: 3e 01        ld   a,$01
07f3: 32 b7 82     ld   ($82B7),a
07f6: cd 32 19     call $1932
07f9: 3e 02        ld   a,$02
07fb: 32 b7 82     ld   ($82B7),a
07fe: 3e 00        ld   a,$00
0800: 32 b5 82     ld   ($82B5),a
0803: 3e 00        ld   a,$00
0805: 32 9f 80     ld   ($809F),a
0808: cd 25 17     call $1725
080b: c3 4d 01     jp   $014D
080e: af           xor  a
080f: 32 50 80     ld   ($8050),a
0812: 32 b6 82     ld   ($82B6),a
0815: cd 34 09     call $0934
0818: 3e 00        ld   a,$00
081a: 32 3a 81     ld   ($813A),a
081d: 3e 00        ld   a,$00
081f: 32 3b 81     ld   ($813B),a
0822: 3e 00        ld   a,$00
0824: 32 8b 82     ld   ($828B),a
0827: cd cd 36     call $36CD
082a: cd bf 35     call $35BF
082d: cd 1e 36     call $361E
0830: cd 9b 39     call $399B
0833: cd 37 08     call $0837
0836: c9           ret
0837: 3e 00        ld   a,$00
0839: 32 50 80     ld   ($8050),a
083c: 3e 3d        ld   a,$3D
083e: d3 66        out  ($66),a
0840: 3e 11        ld   a,$11
0842: d3 61        out  ($61),a
0844: 3a 9f 80     ld   a,($809F)
0847: e6 fe        and  $FE
0849: 32 9f 80     ld   ($809F),a
084c: d3 10        out  ($10),a
084e: c9           ret
084f: 11 5f 08     ld   de,$085F
0852: 3a 09 80     ld   a,($8009)
0855: 1f           rra
0856: 1f           rra
0857: e6 03        and  $03
0859: 6f           ld   l,a
085a: 26 00        ld   h,$00
085c: 19           add  hl,de
085d: 7e           ld   a,(hl)
085e: c9           ret
085f: 03           inc  bc
0860: 04           inc  b
0861: 05           dec  b
0862: 07           rlca
0863: 3e 00        ld   a,$00
0865: 32 c0 e0     ld   ($E0C0),a
0868: 3e ff        ld   a,$FF
086a: 32 aa e0     ld   ($E0AA),a
086d: 3e 01        ld   a,$01
086f: 32 c0 e0     ld   ($E0C0),a
0872: 3e ff        ld   a,$FF
0874: 32 aa e0     ld   ($E0AA),a
0877: 3e 02        ld   a,$02
0879: 32 c0 e0     ld   ($E0C0),a
087c: 3e ff        ld   a,$FF
087e: 32 aa e0     ld   ($E0AA),a
0881: 3e 03        ld   a,$03
0883: 32 c0 e0     ld   ($E0C0),a
0886: 3e ff        ld   a,$FF
0888: 32 aa e0     ld   ($E0AA),a
088b: 3e 04        ld   a,$04
088d: 32 c0 e0     ld   ($E0C0),a
0890: 3e ff        ld   a,$FF
0892: 32 aa e0     ld   ($E0AA),a
0895: c9           ret
0896: 3e 00        ld   a,$00
0898: d3 50        out  ($50),a
089a: cd b3 08     call $08B3
089d: cd d3 08     call $08D3
08a0: cd a7 08     call $08A7
08a3: cd b3 08     call $08B3
08a6: c9           ret
08a7: 21 00 30     ld   hl,$3000
08aa: d3 00        out  ($00),a
08ac: 23           inc  hl
08ad: 7c           ld   a,h
08ae: b5           or   l
08af: c2 aa 08     jp   nz,$08AA
08b2: c9           ret
08b3: 21 bf 08     ld   hl,$08BF
08b6: 06 14        ld   b,$14
08b8: 4e           ld   c,(hl)
08b9: 23           inc  hl
08ba: ed a3        outi
08bc: 10 fa        djnz $08B8
08be: c9           ret
08bf: 6a           ld   l,d
08c0: 00           nop
08c1: 60           ld   h,b
08c2: 27           daa
08c3: 61           ld   h,c
08c4: 11 62 19     ld   de,$1962
08c7: 63           ld   h,e
08c8: bf           cp   a
08c9: 64           ld   h,h
08ca: 08           ex   af,af'
08cb: 65           ld   h,l
08cc: 10 66        djnz $0934
08ce: 3d           dec  a
08cf: 6c           ld   l,h
08d0: 00           nop
08d1: 6e           ld   l,(hl)
08d2: 00           nop
08d3: 21 e1 08     ld   hl,$08E1
08d6: 06 10        ld   b,$10
08d8: 0e 6f        ld   c,$6F
08da: 0c           inc  c
08db: ed a3        outi
08dd: 04           inc  b
08de: 10 fa        djnz $08DA
08e0: c9           ret
08e1: 00           nop
08e2: 03           inc  bc
08e3: 3c           inc  a
08e4: 0f           rrca
08e5: 30 33        jr   nc,$091A
08e7: 3c           inc  a
08e8: 3f           ccf
08e9: 08           ex   af,af'
08ea: 03           inc  bc
08eb: 3c           inc  a
08ec: 0f           rrca
08ed: 30 33        jr   nc,$0922
08ef: 3c           inc  a
08f0: 3f           ccf
08f1: 21 ff 08     ld   hl,$08FF
08f4: 06 10        ld   b,$10
08f6: 0e 6f        ld   c,$6F
08f8: 0c           inc  c
08f9: ed a3        outi
08fb: 04           inc  b
08fc: 10 fa        djnz $08F8
08fe: c9           ret
08ff: 00           nop
0900: 00           nop
0901: 00           nop
0902: 00           nop
0903: 00           nop
0904: 00           nop
0905: 00           nop
0906: 00           nop
0907: 00           nop
0908: 00           nop
0909: 00           nop
090a: 00           nop
090b: 00           nop
090c: 00           nop
090d: 00           nop
090e: 00           nop
090f: 3e 01        ld   a,$01
0911: d3 30        out  ($30),a
0913: db 31        in   a,($31)
0915: 32 09 80     ld   ($8009),a
0918: 3e 02        ld   a,$02
091a: d3 30        out  ($30),a
091c: db 31        in   a,($31)
091e: 32 0a 80     ld   ($800A),a
0921: 3e 04        ld   a,$04
0923: d3 30        out  ($30),a
0925: db 31        in   a,($31)
0927: 32 0b 80     ld   ($800B),a
092a: 3e 08        ld   a,$08
092c: d3 30        out  ($30),a
092e: db 31        in   a,($31)
0930: 32 0c 80     ld   ($800C),a
0933: c9           ret
0934: 21 4b 09     ld   hl,$094B
0937: 11 bc 82     ld   de,$82BC
093a: 01 07 00     ld   bc,$0007
093d: ed b0        ldir
093f: 21 4b 09     ld   hl,$094B
0942: 11 c5 82     ld   de,$82C5
0945: 01 07 00     ld   bc,$0007
0948: ed b0        ldir
094a: c9           ret
094b: 30 30        jr   nc,$097D
094d: 30 30        jr   nc,$097F
094f: 30 30        jr   nc,$0981
0951: 00           nop
0952: ed 73 0e 80  ld   ($800E),sp
0956: 31 50 80     ld   sp,$8050
0959: d9           exx
095a: 08           ex   af,af'
095b: dd e5        push ix
095d: fd e5        push iy
095f: cd 0f 09     call $090F
0962: cd 27 36     call $3627
0965: 3a b6 82     ld   a,($82B6)
0968: b7           or   a
0969: ca 73 09     jp   z,$0973
096c: 3d           dec  a
096d: 32 b6 82     ld   ($82B6),a
0970: c3 78 09     jp   $0978
0973: 3e 3c        ld   a,$3C
0975: 32 b6 82     ld   ($82B6),a
0978: 3a 09 80     ld   a,($8009)
097b: cb 77        bit  6,a
097d: ca c6 09     jp   z,$09C6
0980: 3a b7 82     ld   a,($82B7)
0983: e6 01        and  $01
0985: 47           ld   b,a
0986: 3a 50 80     ld   a,($8050)
0989: a8           xor  b
098a: c2 90 09     jp   nz,$0990
098d: c3 c6 09     jp   $09C6
0990: cb 40        bit  0,b
0992: c2 af 09     jp   nz,$09AF
0995: 3e 00        ld   a,$00
0997: 32 50 80     ld   ($8050),a
099a: 3e 3d        ld   a,$3D
099c: d3 66        out  ($66),a
099e: 3e 11        ld   a,$11
09a0: d3 61        out  ($61),a
09a2: 3a 9f 80     ld   a,($809F)
09a5: e6 fe        and  $FE
09a7: 32 9f 80     ld   ($809F),a
09aa: d3 10        out  ($10),a
09ac: c3 c6 09     jp   $09C6
09af: 3e 01        ld   a,$01
09b1: 32 50 80     ld   ($8050),a
09b4: 3e 02        ld   a,$02
09b6: d3 66        out  ($66),a
09b8: 3e 21        ld   a,$21
09ba: d3 61        out  ($61),a
09bc: 3a 9f 80     ld   a,($809F)
09bf: f6 01        or   $01
09c1: 32 9f 80     ld   ($809F),a
09c4: d3 10        out  ($10),a
09c6: 3a 0c 80     ld   a,($800C)
09c9: 4f           ld   c,a
09ca: 3a 92 82     ld   a,($8292)
09cd: 47           ld   b,a
09ce: cb 68        bit  5,b
09d0: c2 db 09     jp   nz,$09DB
09d3: cb 69        bit  5,c
09d5: ca e8 09     jp   z,$09E8
09d8: c3 ea 09     jp   $09EA
09db: cb 69        bit  5,c
09dd: ca ea 09     jp   z,$09EA
09e0: cb a8        res  5,b
09e2: cd f1 09     call $09F1
09e5: c3 ea 09     jp   $09EA
09e8: cb e8        set  5,b
09ea: 78           ld   a,b
09eb: 32 92 82     ld   ($8292),a
09ee: c3 28 0a     jp   $0A28
09f1: c5           push bc
09f2: cd 73 36     call $3673
09f5: 3a 09 80     ld   a,($8009)
09f8: e6 03        and  $03
09fa: 5f           ld   e,a
09fb: 21 24 0a     ld   hl,$0A24
09fe: 16 00        ld   d,$00
0a00: 19           add  hl,de
0a01: 46           ld   b,(hl)
0a02: 3a 93 82     ld   a,($8293)
0a05: 80           add  a,b
0a06: fe 1e        cp   $1E
0a08: f4 19 0a     call p,$0A19
0a0b: 32 93 82     ld   ($8293),a
0a0e: 3e 0a        ld   a,$0A
0a10: 32 94 82     ld   ($8294),a
0a13: 3e 02        ld   a,$02
0a15: d3 33        out  ($33),a
0a17: c1           pop  bc
0a18: c9           ret
0a19: cb 40        bit  0,b
0a1b: c2 21 0a     jp   nz,$0A21
0a1e: 3e 1e        ld   a,$1E
0a20: c9           ret
0a21: 3e 1d        ld   a,$1D
0a23: c9           ret
0a24: 02           ld   (bc),a
0a25: 01 04 03     ld   bc,$0304
0a28: 3a 94 82     ld   a,($8294)
0a2b: b7           or   a
0a2c: 28 06        jr   z,$0A34
0a2e: 3d           dec  a
0a2f: 32 94 82     ld   ($8294),a
0a32: 18 04        jr   $0A38
0a34: 3e 03        ld   a,$03
0a36: d3 33        out  ($33),a
0a38: 3a b5 82     ld   a,($82B5)
0a3b: b7           or   a
0a3c: 28 2b        jr   z,$0A69
0a3e: 3a 0b 80     ld   a,($800B)
0a41: 47           ld   b,a
0a42: cb 6f        bit  5,a
0a44: 28 07        jr   z,$0A4D
0a46: cb 67        bit  4,a
0a48: 28 11        jr   z,$0A5B
0a4a: c3 69 0a     jp   $0A69
0a4d: 3a 93 82     ld   a,($8293)
0a50: de 04        sbc  a,$04
0a52: fa 69 0a     jp   m,$0A69
0a55: 32 93 82     ld   ($8293),a
0a58: c3 c3 07     jp   $07C3
0a5b: 3a 93 82     ld   a,($8293)
0a5e: de 02        sbc  a,$02
0a60: fa 69 0a     jp   m,$0A69
0a63: 32 93 82     ld   ($8293),a
0a66: c3 76 07     jp   $0776
0a69: cd 25 27     call $2725
0a6c: 3e 01        ld   a,$01
0a6e: 32 bb 82     ld   ($82BB),a
0a71: fd e1        pop  iy
0a73: dd e1        pop  ix
0a75: 08           ex   af,af'
0a76: d9           exx
0a77: ed 7b 0e 80  ld   sp,($800E)
0a7b: fb           ei
0a7c: ed 4d        reti
0a7e: d3 00        out  ($00),a
0a80: f5           push af
0a81: c5           push bc
0a82: d5           push de
0a83: e5           push hl
0a84: 36 30        ld   (hl),$30
0a86: 23           inc  hl
0a87: eb           ex   de,hl
0a88: 01 f0 d8     ld   bc,$D8F0
0a8b: cd ac 0a     call $0AAC
0a8e: 01 18 fc     ld   bc,$FC18
0a91: cd ac 0a     call $0AAC
0a94: 01 9c ff     ld   bc,$FF9C
0a97: cd ac 0a     call $0AAC
0a9a: 01 f6 ff     ld   bc,$FFF6
0a9d: cd ac 0a     call $0AAC
0aa0: 7d           ld   a,l
0aa1: c6 30        add  a,$30
0aa3: 12           ld   (de),a
0aa4: 13           inc  de
0aa5: af           xor  a
0aa6: 12           ld   (de),a
0aa7: e1           pop  hl
0aa8: d1           pop  de
0aa9: c1           pop  bc
0aaa: f1           pop  af
0aab: c9           ret
0aac: 3e 30        ld   a,$30
0aae: d5           push de
0aaf: 5d           ld   e,l
0ab0: 54           ld   d,h
0ab1: 3c           inc  a
0ab2: 09           add  hl,bc
0ab3: da af 0a     jp   c,$0AAF
0ab6: 3d           dec  a
0ab7: 6b           ld   l,e
0ab8: 62           ld   h,d
0ab9: d1           pop  de
0aba: 12           ld   (de),a
0abb: 13           inc  de
0abc: c9           ret
0abd: cd d5 16     call $16D5
0ac0: cd ca 0a     call $0ACA
0ac3: cd df 16     call $16DF
0ac6: cd ca 0a     call $0ACA
0ac9: c9           ret
0aca: 21 00 c0     ld   hl,$C000
0acd: 3e 0f        ld   a,$0F
0acf: d3 50        out  ($50),a
0ad1: 06 00        ld   b,$00
0ad3: 70           ld   (hl),b
0ad4: 23           inc  hl
0ad5: d3 00        out  ($00),a
0ad7: 7c           ld   a,h
0ad8: fe e0        cp   $E0
0ada: c2 d3 0a     jp   nz,$0AD3
0add: c9           ret
0ade: 3e 0f        ld   a,$0F
0ae0: d3 50        out  ($50),a
0ae2: 21 60 c3     ld   hl,$C360
0ae5: 36 00        ld   (hl),$00
0ae7: d3 00        out  ($00),a
0ae9: 23           inc  hl
0aea: 7c           ld   a,h
0aeb: fe d7        cp   $D7
0aed: c2 e5 0a     jp   nz,$0AE5
0af0: c9           ret
0af1: c9           ret
0af2: 00           nop
0af3: 00           nop
0af4: 7e           ld   a,(hl)
0af5: e6 02        and  $02
0af7: c8           ret  z
0af8: 21 02 fe     ld   hl,$FE02
0afb: 7e           ld   a,(hl)
0afc: fe 60        cp   $60
0afe: da 03 0b     jp   c,$0B03
0b01: d6 20        sub  $20
0b03: fe 44        cp   $44
0b05: ca 25 0b     jp   z,$0B25
0b08: fe 42        cp   $42
0b0a: ca 2b 0b     jp   z,$0B2B
0b0d: fe 54        cp   $54
0b0f: ca 38 0b     jp   z,$0B38
0b12: fe 57        cp   $57
0b14: ca 41 0b     jp   z,$0B41
0b17: fe 53        cp   $53
0b19: ca 1d 0b     jp   z,$0B1D
0b1c: c9           ret
0b1d: ed 73 4d 0b  ld   ($0B4D),sp
0b21: 31 00 8c     ld   sp,$8C00
0b24: f7           rst  $30
0b25: f3           di
0b26: ed 7b 02 80  ld   sp,($8002)
0b2a: f7           rst  $30
0b2b: f3           di
0b2c: 3e c9        ld   a,$C9
0b2e: 32 38 00     ld   ($0038),a
0b31: ed 7b 02 80  ld   sp,($8002)
0b35: c3 00 00     jp   $0000
0b38: f3           di
0b39: 3e c9        ld   a,$C9
0b3b: 32 38 00     ld   ($0038),a
0b3e: c3 00 01     jp   $0100
0b41: 21 0a fe     ld   hl,$FE0A
0b44: 7e           ld   a,(hl)
0b45: e6 02        and  $02
0b47: ca 41 0b     jp   z,$0B41
0b4a: c3 f8 0a     jp   $0AF8
0b4d: ff           rst  $38
0b4e: 00           nop
0b4f: d3 00        out  ($00),a
0b51: f5           push af
0b52: c5           push bc
0b53: d5           push de
0b54: e5           push hl
0b55: dd e5        push ix
0b57: fd e5        push iy
0b59: fb           ei
0b5a: cd f1 0a     call $0AF1
0b5d: 3a bb 82     ld   a,($82BB)
0b60: e6 01        and  $01
0b62: ca 5a 0b     jp   z,$0B5A
0b65: 3e 00        ld   a,$00
0b67: 32 bb 82     ld   ($82BB),a
0b6a: fd e1        pop  iy
0b6c: dd e1        pop  ix
0b6e: e1           pop  hl
0b6f: d1           pop  de
0b70: c1           pop  bc
0b71: f1           pop  af
0b72: fb           ei
0b73: c9           ret
0b74: b7           or   a
0b75: c8           ret  z
0b76: 3d           dec  a
0b77: cd 4f 0b     call $0B4F
0b7a: 18 f8        jr   $0B74
0b7c: 3e ff        ld   a,$FF
0b7e: 32 51 80     ld   ($8051),a
0b81: c3 89 0b     jp   $0B89
0b84: 3e 00        ld   a,$00
0b86: 32 51 80     ld   ($8051),a
0b89: 7e           ld   a,(hl)
0b8a: b7           or   a
0b8b: c8           ret  z
0b8c: fe 0d        cp   $0D
0b8e: ca 9b 0b     jp   z,$0B9B
0b91: fe 0a        cp   $0A
0b93: ca ab 0b     jp   z,$0BAB
0b96: cd b6 0b     call $0BB6
0b99: 18 47        jr   $0BE2
0b9b: e5           push hl
0b9c: fd e5        push iy
0b9e: e1           pop  hl
0b9f: 7d           ld   a,l
0ba0: e6 e0        and  $E0
0ba2: 6f           ld   l,a
0ba3: e5           push hl
0ba4: fd e1        pop  iy
0ba6: e1           pop  hl
0ba7: 23           inc  hl
0ba8: c3 84 0b     jp   $0B84
0bab: d5           push de
0bac: 11 20 01     ld   de,$0120
0baf: fd 19        add  iy,de
0bb1: d1           pop  de
0bb2: 23           inc  hl
0bb3: c3 84 0b     jp   $0B84
0bb6: 11 54 0c     ld   de,$0C54
0bb9: 47           ld   b,a
0bba: 78           ld   a,b
0bbb: e6 40        and  $40
0bbd: 20 06        jr   nz,$0BC5
0bbf: 78           ld   a,b
0bc0: e6 20        and  $20
0bc2: 20 11        jr   nz,$0BD5
0bc4: c9           ret
0bc5: 78           ld   a,b
0bc6: d6 40        sub  $40
0bc8: 17           rla
0bc9: 17           rla
0bca: 17           rla
0bcb: 47           ld   b,a
0bcc: 3e 00        ld   a,$00
0bce: 8a           adc  a,d
0bcf: 57           ld   d,a
0bd0: 78           ld   a,b
0bd1: e6 f8        and  $F8
0bd3: 18 03        jr   $0BD8
0bd5: 78           ld   a,b
0bd6: 18 f0        jr   $0BC8
0bd8: 83           add  a,e
0bd9: 5f           ld   e,a
0bda: 3e 00        ld   a,$00
0bdc: 8a           adc  a,d
0bdd: 57           ld   d,a
0bde: d5           push de
0bdf: dd e1        pop  ix
0be1: c9           ret
0be2: 3a 51 80     ld   a,($8051)
0be5: b7           or   a
0be6: ca 20 0c     jp   z,$0C20
0be9: cd df 16     call $16DF
0bec: e5           push hl
0bed: fd e5        push iy
0bef: dd e5        push ix
0bf1: cd 02 0c     call $0C02
0bf4: dd e1        pop  ix
0bf6: fd e1        pop  iy
0bf8: e1           pop  hl
0bf9: cd d5 16     call $16D5
0bfc: cd 02 0c     call $0C02
0bff: c3 89 0b     jp   $0B89
0c02: fd e5        push iy
0c04: 11 e0 ff     ld   de,$FFE0
0c07: 06 08        ld   b,$08
0c09: dd 7e 07     ld   a,(ix+$07)
0c0c: fd ae 00     xor  (iy+$00)
0c0f: fd 77 00     ld   (iy+$00),a
0c12: fd 19        add  iy,de
0c14: dd 2b        dec  ix
0c16: 05           dec  b
0c17: c2 09 0c     jp   nz,$0C09
0c1a: fd e1        pop  iy
0c1c: fd 23        inc  iy
0c1e: 23           inc  hl
0c1f: c9           ret
0c20: cd df 16     call $16DF
0c23: e5           push hl
0c24: fd e5        push iy
0c26: dd e5        push ix
0c28: cd 39 0c     call $0C39
0c2b: dd e1        pop  ix
0c2d: fd e1        pop  iy
0c2f: e1           pop  hl
0c30: cd d5 16     call $16D5
0c33: cd 39 0c     call $0C39
0c36: c3 89 0b     jp   $0B89
0c39: fd e5        push iy
0c3b: 11 e0 ff     ld   de,$FFE0
0c3e: 06 08        ld   b,$08
0c40: dd 7e 07     ld   a,(ix+$07)
0c43: fd 77 00     ld   (iy+$00),a
0c46: fd 19        add  iy,de
0c48: dd 2b        dec  ix
0c4a: 05           dec  b
0c4b: c2 40 0c     jp   nz,$0C40
0c4e: fd e1        pop  iy
0c50: fd 23        inc  iy
0c52: 23           inc  hl
0c53: c9           ret
0c54: 3e 41        ld   a,$41
0c56: 4d           ld   c,l
0c57: 51           ld   d,c
0c58: 51           ld   d,c
0c59: 4d           ld   c,l
0c5a: 41           ld   b,c
0c5b: 3e 00        ld   a,$00
0c5d: 0c           inc  c
0c5e: 1f           rra
0c5f: 33           inc  sp
0c60: 33           inc  sp
0c61: 3f           ccf
0c62: 33           inc  sp
0c63: 33           inc  sp
0c64: 00           nop
0c65: 3e 33        ld   a,$33
0c67: 33           inc  sp
0c68: 3e 33        ld   a,$33
0c6a: 33           inc  sp
0c6b: 3e 00        ld   a,$00
0c6d: 1e 3c        ld   e,$3C
0c6f: 30 30        jr   nc,$0CA1
0c71: 30 3c        jr   nc,$0CAF
0c73: 1e 00        ld   e,$00
0c75: 7e           ld   a,(hl)
0c76: 33           inc  sp
0c77: 33           inc  sp
0c78: 33           inc  sp
0c79: 33           inc  sp
0c7a: 33           inc  sp
0c7b: 7e           ld   a,(hl)
0c7c: 00           nop
0c7d: 3f           ccf
0c7e: 39           add  hl,sp
0c7f: 38 3e        jr   c,$0CBF
0c81: 38 39        jr   c,$0CBC
0c83: 3f           ccf
0c84: 00           nop
0c85: 3f           ccf
0c86: 3f           ccf
0c87: 38 3e        jr   c,$0CC7
0c89: 3e 38        ld   a,$38
0c8b: 38 00        jr   c,$0C8D
0c8d: 1f           rra
0c8e: 3f           ccf
0c8f: 30 37        jr   nc,$0CC8
0c91: 33           inc  sp
0c92: 3f           ccf
0c93: 1f           rra
0c94: 00           nop
0c95: 33           inc  sp
0c96: 33           inc  sp
0c97: 33           inc  sp
0c98: 3f           ccf
0c99: 3f           ccf
0c9a: 33           inc  sp
0c9b: 33           inc  sp
0c9c: 00           nop
0c9d: 3f           ccf
0c9e: 3f           ccf
0c9f: 0c           inc  c
0ca0: 0c           inc  c
0ca1: 0c           inc  c
0ca2: 3f           ccf
0ca3: 3f           ccf
0ca4: 00           nop
0ca5: 03           inc  bc
0ca6: 03           inc  bc
0ca7: 03           inc  bc
0ca8: 03           inc  bc
0ca9: 33           inc  sp
0caa: 3f           ccf
0cab: 1f           rra
0cac: 00           nop
0cad: 31 33 3e     ld   sp,$3E33
0cb0: 3c           inc  a
0cb1: 3e 33        ld   a,$33
0cb3: 31 00 30     ld   sp,$3000
0cb6: 30 30        jr   nc,$0CE8
0cb8: 30 30        jr   nc,$0CEA
0cba: 3f           ccf
0cbb: 3f           ccf
0cbc: 00           nop
0cbd: 63           ld   h,e
0cbe: 77           ld   (hl),a
0cbf: 7f           ld   a,a
0cc0: 6b           ld   l,e
0cc1: 6b           ld   l,e
0cc2: 63           ld   h,e
0cc3: 63           ld   h,e
0cc4: 00           nop
0cc5: 33           inc  sp
0cc6: 33           inc  sp
0cc7: 3b           dec  sp
0cc8: 3f           ccf
0cc9: 3f           ccf
0cca: 37           scf
0ccb: 33           inc  sp
0ccc: 00           nop
0ccd: 3e 7f        ld   a,$7F
0ccf: 63           ld   h,e
0cd0: 63           ld   h,e
0cd1: 63           ld   h,e
0cd2: 7f           ld   a,a
0cd3: 3e 00        ld   a,$00
0cd5: 3e 33        ld   a,$33
0cd7: 33           inc  sp
0cd8: 3f           ccf
0cd9: 3e 30        ld   a,$30
0cdb: 30 00        jr   nc,$0CDD
0cdd: 1e 63        ld   e,$63
0cdf: 63           ld   h,e
0ce0: 63           ld   h,e
0ce1: 6b           ld   l,e
0ce2: 67           ld   h,a
0ce3: 3e 00        ld   a,$00
0ce5: 3e 33        ld   a,$33
0ce7: 33           inc  sp
0ce8: 3e 3c        ld   a,$3C
0cea: 36 33        ld   (hl),$33
0cec: 00           nop
0ced: 3f           ccf
0cee: 33           inc  sp
0cef: 30 3f        jr   nc,$0D30
0cf1: 03           inc  bc
0cf2: 33           inc  sp
0cf3: 3e 00        ld   a,$00
0cf5: 3f           ccf
0cf6: 2d           dec  l
0cf7: 0c           inc  c
0cf8: 0c           inc  c
0cf9: 0c           inc  c
0cfa: 0c           inc  c
0cfb: 0c           inc  c
0cfc: 00           nop
0cfd: 33           inc  sp
0cfe: 33           inc  sp
0cff: 33           inc  sp
0d00: 33           inc  sp
0d01: 33           inc  sp
0d02: 3f           ccf
0d03: 1e 00        ld   e,$00
0d05: 33           inc  sp
0d06: 33           inc  sp
0d07: 33           inc  sp
0d08: 33           inc  sp
0d09: 33           inc  sp
0d0a: 1e 0c        ld   e,$0C
0d0c: 00           nop
0d0d: 63           ld   h,e
0d0e: 63           ld   h,e
0d0f: 63           ld   h,e
0d10: 6b           ld   l,e
0d11: 6b           ld   l,e
0d12: 77           ld   (hl),a
0d13: 63           ld   h,e
0d14: 00           nop
0d15: 77           ld   (hl),a
0d16: 36 1c        ld   (hl),$1C
0d18: 08           ex   af,af'
0d19: 1c           inc  e
0d1a: 36 77        ld   (hl),$77
0d1c: 00           nop
0d1d: 63           ld   h,e
0d1e: 63           ld   h,e
0d1f: 36 1c        ld   (hl),$1C
0d21: 1c           inc  e
0d22: 1c           inc  e
0d23: 1c           inc  e
0d24: 00           nop
0d25: 3f           ccf
0d26: 3f           ccf
0d27: 02           ld   (bc),a
0d28: 04           inc  b
0d29: 08           ex   af,af'
0d2a: 1f           rra
0d2b: 3f           ccf
0d2c: 00           nop
0d2d: 1f           rra
0d2e: 18 18        jr   $0D48
0d30: 18 18        jr   $0D4A
0d32: 18 1f        jr   $0D53
0d34: 00           nop
0d35: 00           nop
0d36: 10 08        djnz $0D40
0d38: 04           inc  b
0d39: 02           ld   (bc),a
0d3a: 01 00 00     ld   bc,$0000
0d3d: 1f           rra
0d3e: 03           inc  bc
0d3f: 03           inc  bc
0d40: 03           inc  bc
0d41: 03           inc  bc
0d42: 03           inc  bc
0d43: 1f           rra
0d44: 00           nop
0d45: 08           ex   af,af'
0d46: 1c           inc  e
0d47: 2a 08 08     ld   hl,($0808)
0d4a: 08           ex   af,af'
0d4b: 08           ex   af,af'
0d4c: 00           nop
0d4d: 08           ex   af,af'
0d4e: 08           ex   af,af'
0d4f: 08           ex   af,af'
0d50: 08           ex   af,af'
0d51: 2a 1c 08     ld   hl,($081C)
0d54: 00           nop
0d55: 00           nop
0d56: 00           nop
0d57: 00           nop
0d58: 00           nop
0d59: 00           nop
0d5a: 00           nop
0d5b: 00           nop
0d5c: 00           nop
0d5d: 10 38        djnz $0D97
0d5f: 38 38        jr   c,$0D99
0d61: 10 00        djnz $0D63
0d63: 10 00        djnz $0D65
0d65: 0a           ld   a,(bc)
0d66: 0a           ld   a,(bc)
0d67: 0a           ld   a,(bc)
0d68: 00           nop
0d69: 00           nop
0d6a: 00           nop
0d6b: 00           nop
0d6c: 00           nop
0d6d: 0a           ld   a,(bc)
0d6e: 0a           ld   a,(bc)
0d6f: 1f           rra
0d70: 0a           ld   a,(bc)
0d71: 1f           rra
0d72: 0a           ld   a,(bc)
0d73: 0a           ld   a,(bc)
0d74: 00           nop
0d75: 14           inc  d
0d76: 3f           ccf
0d77: 54           ld   d,h
0d78: 3e 15        ld   a,$15
0d7a: 7e           ld   a,(hl)
0d7b: 14           inc  d
0d7c: 00           nop
0d7d: 18 19        jr   $0D98
0d7f: 02           ld   (bc),a
0d80: 04           inc  b
0d81: 08           ex   af,af'
0d82: 13           inc  de
0d83: 03           inc  bc
0d84: 00           nop
0d85: 08           ex   af,af'
0d86: 14           inc  d
0d87: 14           inc  d
0d88: 08           ex   af,af'
0d89: 15           dec  d
0d8a: 12           ld   (de),a
0d8b: 0d           dec  c
0d8c: 00           nop
0d8d: 04           inc  b
0d8e: 04           inc  b
0d8f: 04           inc  b
0d90: 00           nop
0d91: 00           nop
0d92: 00           nop
0d93: 00           nop
0d94: 00           nop
0d95: 04           inc  b
0d96: 08           ex   af,af'
0d97: 10 10        djnz $0DA9
0d99: 10 08        djnz $0DA3
0d9b: 04           inc  b
0d9c: 00           nop
0d9d: 04           inc  b
0d9e: 02           ld   (bc),a
0d9f: 01 01 01     ld   bc,$0101
0da2: 02           ld   (bc),a
0da3: 04           inc  b
0da4: 00           nop
0da5: 49           ld   c,c
0da6: 2a 1c 7f     ld   hl,($7F1C)
0da9: 1c           inc  e
0daa: 2a 49 00     ld   hl,($0049)
0dad: 00           nop
0dae: 04           inc  b
0daf: 04           inc  b
0db0: 1f           rra
0db1: 04           inc  b
0db2: 04           inc  b
0db3: 00           nop
0db4: 00           nop
0db5: 00           nop
0db6: 00           nop
0db7: 00           nop
0db8: 00           nop
0db9: 04           inc  b
0dba: 04           inc  b
0dbb: 08           ex   af,af'
0dbc: 00           nop
0dbd: 00           nop
0dbe: 00           nop
0dbf: 00           nop
0dc0: 1f           rra
0dc1: 00           nop
0dc2: 00           nop
0dc3: 00           nop
0dc4: 00           nop
0dc5: 00           nop
0dc6: 00           nop
0dc7: 00           nop
0dc8: 00           nop
0dc9: 00           nop
0dca: 00           nop
0dcb: 04           inc  b
0dcc: 00           nop
0dcd: 00           nop
0dce: 01 02 04     ld   bc,$0402
0dd1: 08           ex   af,af'
0dd2: 10 00        djnz $0DD4
0dd4: 00           nop
0dd5: 1e 33        ld   e,$33
0dd7: 33           inc  sp
0dd8: 33           inc  sp
0dd9: 33           inc  sp
0dda: 33           inc  sp
0ddb: 1e 00        ld   e,$00
0ddd: 0c           inc  c
0dde: 1c           inc  e
0ddf: 0c           inc  c
0de0: 0c           inc  c
0de1: 0c           inc  c
0de2: 0c           inc  c
0de3: 1e 00        ld   e,$00
0de5: 1e 1f        ld   e,$1F
0de7: 03           inc  bc
0de8: 06 08        ld   b,$08
0dea: 1f           rra
0deb: 1f           rra
0dec: 00           nop
0ded: 1f           rra
0dee: 1f           rra
0def: 02           ld   (bc),a
0df0: 06 01        ld   b,$01
0df2: 1f           rra
0df3: 0e 00        ld   c,$00
0df5: 06 0e        ld   b,$0E
0df7: 16 36        ld   d,$36
0df9: 3f           ccf
0dfa: 3f           ccf
0dfb: 06 00        ld   b,$00
0dfd: 1f           rra
0dfe: 1e 10        ld   e,$10
0e00: 1e 01        ld   e,$01
0e02: 1f           rra
0e03: 0e 00        ld   c,$00
0e05: 0e 18        ld   c,$18
0e07: 30 3e        jr   nc,$0E47
0e09: 33           inc  sp
0e0a: 33           inc  sp
0e0b: 1e 00        ld   e,$00
0e0d: 3f           ccf
0e0e: 3f           ccf
0e0f: 06 0c        ld   b,$0C
0e11: 18 18        jr   $0E2B
0e13: 18 00        jr   $0E15
0e15: 3e 73        ld   a,$73
0e17: 73           ld   (hl),e
0e18: 1e 73        ld   e,$73
0e1a: 73           ld   (hl),e
0e1b: 3e 00        ld   a,$00
0e1d: 1e 33        ld   e,$33
0e1f: 33           inc  sp
0e20: 1f           rra
0e21: 03           inc  bc
0e22: 02           ld   (bc),a
0e23: 1c           inc  e
0e24: 00           nop
0e25: 00           nop
0e26: 00           nop
0e27: 04           inc  b
0e28: 00           nop
0e29: 04           inc  b
0e2a: 00           nop
0e2b: 00           nop
0e2c: 82           add  a,d
0e2d: fe 92        cp   $92
0e2f: fe fe        cp   $FE
0e31: 92           sub  d
0e32: fe 82        cp   $82
0e34: 02           ld   (bc),a
0e35: 06 0e        ld   b,$0E
0e37: 1e 3e        ld   e,$3E
0e39: 1e 0e        ld   e,$0E
0e3b: 06 00        ld   b,$00
0e3d: 00           nop
0e3e: 00           nop
0e3f: 1f           rra
0e40: 00           nop
0e41: 1f           rra
0e42: 00           nop
0e43: 00           nop
0e44: 10 18        djnz $0E5E
0e46: 1c           inc  e
0e47: 1e 1f        ld   e,$1F
0e49: 1e 1c        ld   e,$1C
0e4b: 18 00        jr   $0E4D
0e4d: 0e 11        ld   c,$11
0e4f: 02           ld   (bc),a
0e50: 04           inc  b
0e51: 04           inc  b
0e52: 00           nop
0e53: 04           inc  b
0e54: 3e 00        ld   a,$00
0e56: 32 c0 e0     ld   ($E0C0),a
0e59: 3a aa e0     ld   a,($E0AA)
0e5c: b7           or   a
0e5d: ca 68 0e     jp   z,$0E68
0e60: cd 69 0e     call $0E69
0e63: 3e 00        ld   a,$00
0e65: 32 aa e0     ld   ($E0AA),a
0e68: c9           ret
0e69: dd 21 87 0e  ld   ix,$0E87
0e6d: cd d1 0e     call $0ED1
0e70: dd 21 b5 0e  ld   ix,$0EB5
0e74: cd e7 0e     call $0EE7
0e77: 3e 09        ld   a,$09
0e79: 32 8b e0     ld   ($E08B),a
0e7c: 3a b5 82     ld   a,($82B5)
0e7f: b7           or   a
0e80: c8           ret  z
0e81: 3e 02        ld   a,$02
0e83: 32 a3 e0     ld   ($E0A3),a
0e86: c9           ret
0e87: 8c           adc  a,h
0e88: e0           ret  po
0e89: 40           ld   b,b
0e8a: 8d           adc  a,l
0e8b: e0           ret  po
0e8c: 80           add  a,b
0e8d: 97           sub  a
0e8e: e0           ret  po
0e8f: 00           nop
0e90: 98           sbc  a,b
0e91: e0           ret  po
0e92: 00           nop
0e93: 9e           sbc  a,(hl)
0e94: e0           ret  po
0e95: 08           ex   af,af'
0e96: 9f           sbc  a,a
0e97: e0           ret  po
0e98: 08           ex   af,af'
0e99: a2           and  d
0e9a: e0           ret  po
0e9b: 00           nop
0e9c: a1           and  c
0e9d: e0           ret  po
0e9e: 00           nop
0e9f: a0           and  b
0ea0: e0           ret  po
0ea1: 00           nop
0ea2: a3           and  e
0ea3: e0           ret  po
0ea4: 00           nop
0ea5: 99           sbc  a,c
0ea6: e0           ret  po
0ea7: 04           inc  b
0ea8: 9a           sbc  a,d
0ea9: e0           ret  po
0eaa: 04           inc  b
0eab: a9           xor  c
0eac: e0           ret  po
0ead: 00           nop
0eae: a8           xor  b
0eaf: e0           ret  po
0eb0: 00           nop
0eb1: 00           nop
0eb2: 00           nop
0eb3: 00           nop
0eb4: 00           nop
0eb5: 80           add  a,b
0eb6: e0           ret  po
0eb7: 00           nop
0eb8: 40           ld   b,b
0eb9: 82           add  a,d
0eba: e0           ret  po
0ebb: 00           nop
0ebc: 80           add  a,b
0ebd: 89           adc  a,c
0ebe: e0           ret  po
0ebf: 00           nop
0ec0: 00           nop
0ec1: 87           add  a,a
0ec2: e0           ret  po
0ec3: 00           nop
0ec4: 00           nop
0ec5: a4           and  h
0ec6: e0           ret  po
0ec7: 56           ld   d,(hl)
0ec8: 56           ld   d,(hl)
0ec9: a6           and  (hl)
0eca: e0           ret  po
0ecb: 00           nop
0ecc: 00           nop
0ecd: 00           nop
0ece: 00           nop
0ecf: 00           nop
0ed0: 00           nop
0ed1: dd 6e 00     ld   l,(ix+$00)
0ed4: dd 66 01     ld   h,(ix+$01)
0ed7: dd 4e 02     ld   c,(ix+$02)
0eda: 7d           ld   a,l
0edb: b4           or   h
0edc: c8           ret  z
0edd: 71           ld   (hl),c
0ede: dd 23        inc  ix
0ee0: dd 23        inc  ix
0ee2: dd 23        inc  ix
0ee4: c3 d1 0e     jp   $0ED1
0ee7: dd 6e 00     ld   l,(ix+$00)
0eea: dd 66 01     ld   h,(ix+$01)
0eed: dd 4e 02     ld   c,(ix+$02)
0ef0: dd 46 03     ld   b,(ix+$03)
0ef3: 7d           ld   a,l
0ef4: b4           or   h
0ef5: c8           ret  z
0ef6: 71           ld   (hl),c
0ef7: 23           inc  hl
0ef8: 70           ld   (hl),b
0ef9: dd 23        inc  ix
0efb: dd 23        inc  ix
0efd: dd 23        inc  ix
0eff: dd 23        inc  ix
0f01: c3 e7 0e     jp   $0EE7
0f04: 3a aa e0     ld   a,($E0AA)
0f07: b7           or   a
0f08: ca 13 0f     jp   z,$0F13
0f0b: cd 14 0f     call $0F14
0f0e: 3e 00        ld   a,$00
0f10: 32 aa e0     ld   ($E0AA),a
0f13: c9           ret
0f14: dd 21 28 0f  ld   ix,$0F28
0f18: cd d1 0e     call $0ED1
0f1b: dd 21 50 0f  ld   ix,$0F50
0f1f: cd e7 0e     call $0EE7
0f22: 3e 09        ld   a,$09
0f24: 32 8b e0     ld   ($E08B),a
0f27: c9           ret
0f28: 97           sub  a
0f29: e0           ret  po
0f2a: 00           nop
0f2b: 98           sbc  a,b
0f2c: e0           ret  po
0f2d: 00           nop
0f2e: 9e           sbc  a,(hl)
0f2f: e0           ret  po
0f30: 08           ex   af,af'
0f31: 9f           sbc  a,a
0f32: e0           ret  po
0f33: 08           ex   af,af'
0f34: a2           and  d
0f35: e0           ret  po
0f36: 00           nop
0f37: a1           and  c
0f38: e0           ret  po
0f39: 00           nop
0f3a: a0           and  b
0f3b: e0           ret  po
0f3c: 00           nop
0f3d: a3           and  e
0f3e: e0           ret  po
0f3f: 0f           rrca
0f40: 99           sbc  a,c
0f41: e0           ret  po
0f42: 04           inc  b
0f43: 9a           sbc  a,d
0f44: e0           ret  po
0f45: 04           inc  b
0f46: a8           xor  b
0f47: e0           ret  po
0f48: 00           nop
0f49: a9           xor  c
0f4a: e0           ret  po
0f4b: 00           nop
0f4c: 00           nop
0f4d: 00           nop
0f4e: 00           nop
0f4f: 00           nop
0f50: 89           adc  a,c
0f51: e0           ret  po
0f52: 00           nop
0f53: 00           nop
0f54: 87           add  a,a
0f55: e0           ret  po
0f56: 00           nop
0f57: 00           nop
0f58: a6           and  (hl)
0f59: e0           ret  po
0f5a: 00           nop
0f5b: 00           nop
0f5c: 00           nop
0f5d: 00           nop
0f5e: 00           nop
0f5f: 00           nop
0f60: 3a 8b e0     ld   a,($E08B)
0f63: fe 09        cp   $09
0f65: ca c5 0f     jp   z,$0FC5
0f68: fe ff        cp   $FF
0f6a: ca b6 0f     jp   z,$0FB6
0f6d: cd d5 16     call $16D5
0f70: cd 78 17     call $1778
0f73: 2a 8e e0     ld   hl,($E08E)
0f76: 22 90 e0     ld   ($E090),hl
0f79: 2a 92 e0     ld   hl,($E092)
0f7c: 22 94 e0     ld   ($E094),hl
0f7f: 3a 86 e0     ld   a,($E086)
0f82: 32 96 e0     ld   ($E096),a
0f85: cd 6e 16     call $166E
0f88: cd af 10     call $10AF
0f8b: cd 22 10     call $1022
0f8e: cd d5 16     call $16D5
0f91: cd a9 17     call $17A9
0f94: 3a 81 e0     ld   a,($E081)
0f97: 32 8e e0     ld   ($E08E),a
0f9a: 3a 83 e0     ld   a,($E083)
0f9d: 32 8f e0     ld   ($E08F),a
0fa0: 2a 84 e0     ld   hl,($E084)
0fa3: 22 92 e0     ld   ($E092),hl
0fa6: 3a a9 e0     ld   a,($E0A9)
0fa9: 32 86 e0     ld   ($E086),a
0fac: 3a 99 e0     ld   a,($E099)
0faf: 3d           dec  a
0fb0: 32 99 e0     ld   ($E099),a
0fb3: ca b7 0f     jp   z,$0FB7
0fb6: c9           ret
0fb7: 3a 9a e0     ld   a,($E09A)
0fba: 32 99 e0     ld   ($E099),a
0fbd: 3a 98 e0     ld   a,($E098)
0fc0: 3d           dec  a
0fc1: 32 98 e0     ld   ($E098),a
0fc4: c9           ret
0fc5: cd af 10     call $10AF
0fc8: 3e 00        ld   a,$00
0fca: 32 a9 e0     ld   ($E0A9),a
0fcd: 3e 00        ld   a,$00
0fcf: 32 86 e0     ld   ($E086),a
0fd2: 3e 00        ld   a,$00
0fd4: 32 96 e0     ld   ($E096),a
0fd7: cd df 16     call $16DF
0fda: cd a9 17     call $17A9
0fdd: cd d5 16     call $16D5
0fe0: cd a9 17     call $17A9
0fe3: 3a 81 e0     ld   a,($E081)
0fe6: 32 8e e0     ld   ($E08E),a
0fe9: 3a 83 e0     ld   a,($E083)
0fec: 32 8f e0     ld   ($E08F),a
0fef: 3a 81 e0     ld   a,($E081)
0ff2: 32 8c e0     ld   ($E08C),a
0ff5: 3a 83 e0     ld   a,($E083)
0ff8: 32 8d e0     ld   ($E08D),a
0ffb: 2a 8e e0     ld   hl,($E08E)
0ffe: 22 90 e0     ld   ($E090),hl
1001: 2a 84 e0     ld   hl,($E084)
1004: 22 92 e0     ld   ($E092),hl
1007: 2a 92 e0     ld   hl,($E092)
100a: 22 94 e0     ld   ($E094),hl
100d: 3e 00        ld   a,$00
100f: 32 a9 e0     ld   ($E0A9),a
1012: 3e 00        ld   a,$00
1014: 32 86 e0     ld   ($E086),a
1017: 3e 00        ld   a,$00
1019: 32 96 e0     ld   ($E096),a
101c: 3e 00        ld   a,$00
101e: 32 8b e0     ld   ($E08B),a
1021: c9           ret
1022: 2a 80 e0     ld   hl,($E080)
1025: 22 53 80     ld   ($8053),hl
1028: 2a 82 e0     ld   hl,($E082)
102b: 22 55 80     ld   ($8055),hl
102e: 2a 87 e0     ld   hl,($E087)
1031: 7c           ld   a,h
1032: b5           or   l
1033: ca 68 10     jp   z,$1068
1036: 3a 88 e0     ld   a,($E088)
1039: b7           or   a
103a: fa 58 10     jp   m,$1058
103d: 2a 53 80     ld   hl,($8053)
1040: 24           inc  h
1041: 22 53 80     ld   ($8053),hl
1044: 7c           ld   a,h
1045: e6 07        and  $07
1047: ca 62 10     jp   z,$1062
104a: 2a 80 e0     ld   hl,($E080)
104d: ed 5b 87 e0  ld   de,($E087)
1051: 19           add  hl,de
1052: 22 80 e0     ld   ($E080),hl
1055: c3 68 10     jp   $1068
1058: 2a 53 80     ld   hl,($8053)
105b: 25           dec  h
105c: 22 53 80     ld   ($8053),hl
105f: c3 44 10     jp   $1044
1062: 3a 54 80     ld   a,($8054)
1065: 32 81 e0     ld   ($E081),a
1068: 2a 89 e0     ld   hl,($E089)
106b: 7c           ld   a,h
106c: b5           or   l
106d: ca a2 10     jp   z,$10A2
1070: 3a 8a e0     ld   a,($E08A)
1073: b7           or   a
1074: fa 92 10     jp   m,$1092
1077: 2a 55 80     ld   hl,($8055)
107a: 24           inc  h
107b: 22 55 80     ld   ($8055),hl
107e: 7c           ld   a,h
107f: e6 07        and  $07
1081: ca 9c 10     jp   z,$109C
1084: 2a 82 e0     ld   hl,($E082)
1087: ed 5b 89 e0  ld   de,($E089)
108b: 19           add  hl,de
108c: 22 82 e0     ld   ($E082),hl
108f: c3 a2 10     jp   $10A2
1092: 2a 55 80     ld   hl,($8055)
1095: 25           dec  h
1096: 22 55 80     ld   ($8055),hl
1099: c3 7e 10     jp   $107E
109c: 3a 56 80     ld   a,($8056)
109f: 32 83 e0     ld   ($E083),a
10a2: 3a 81 e0     ld   a,($E081)
10a5: 32 8c e0     ld   ($E08C),a
10a8: 3a 83 e0     ld   a,($E083)
10ab: 32 8d e0     ld   ($E08D),a
10ae: c9           ret
10af: 3a a3 e0     ld   a,($E0A3)
10b2: cb 4f        bit  1,a
10b4: ca 0c 11     jp   z,$110C
10b7: 3a a2 e0     ld   a,($E0A2)
10ba: b7           or   a
10bb: ca c5 10     jp   z,$10C5
10be: 3d           dec  a
10bf: 32 a2 e0     ld   ($E0A2),a
10c2: c3 06 11     jp   $1106
10c5: 3a 81 e0     ld   a,($E081)
10c8: e6 07        and  $07
10ca: c2 06 11     jp   nz,$1106
10cd: 3a 83 e0     ld   a,($E083)
10d0: e6 07        and  $07
10d2: c2 06 11     jp   nz,$1106
10d5: 2a a4 e0     ld   hl,($E0A4)
10d8: 22 5e 82     ld   ($825E),hl
10db: 3a 9e e0     ld   a,($E09E)
10de: 32 5b 82     ld   ($825B),a
10e1: 3a 81 e0     ld   a,($E081)
10e4: 32 5c 82     ld   ($825C),a
10e7: 3a 83 e0     ld   a,($E083)
10ea: 32 5d 82     ld   ($825D),a
10ed: cd c0 24     call $24C0
10f0: 3a 5b 82     ld   a,($825B)
10f3: 47           ld   b,a
10f4: 3a 9e e0     ld   a,($E09E)
10f7: 90           sub  b
10f8: ca 06 11     jp   z,$1106
10fb: 3e 08        ld   a,$08
10fd: 32 a2 e0     ld   ($E0A2),a
1100: 3a 5b 82     ld   a,($825B)
1103: 32 9e e0     ld   ($E09E),a
1106: 3a 9e e0     ld   a,($E09E)
1109: c3 2b 11     jp   $112B
110c: 3a 09 80     ld   a,($8009)
110f: cb 77        bit  6,a
1111: ca 22 11     jp   z,$1122
1114: 3a b7 82     ld   a,($82B7)
1117: cb 47        bit  0,a
1119: ca 22 11     jp   z,$1122
111c: 3a 0c 80     ld   a,($800C)
111f: c3 25 11     jp   $1125
1122: 3a 0b 80     ld   a,($800B)
1125: 2f           cpl
1126: e6 0f        and  $0F
1128: ca 54 11     jp   z,$1154
112b: 21 78 11     ld   hl,$1178
112e: cb 27        sla  a
1130: 5f           ld   e,a
1131: 16 00        ld   d,$00
1133: 19           add  hl,de
1134: 7e           ld   a,(hl)
1135: 37           scf
1136: 3f           ccf
1137: 17           rla
1138: 32 a0 e0     ld   ($E0A0),a
113b: 23           inc  hl
113c: 7e           ld   a,(hl)
113d: fe ff        cp   $FF
113f: ca 48 11     jp   z,$1148
1142: 32 9e e0     ld   ($E09E),a
1145: c3 54 11     jp   $1154
1148: 3a 9f e0     ld   a,($E09F)
114b: 32 9e e0     ld   ($E09E),a
114e: 3a a1 e0     ld   a,($E0A1)
1151: 32 a0 e0     ld   ($E0A0),a
1154: 3a a0 e0     ld   a,($E0A0)
1157: 32 a1 e0     ld   ($E0A1),a
115a: 3a 9e e0     ld   a,($E09E)
115d: 32 9f e0     ld   ($E09F),a
1160: 3a 97 e0     ld   a,($E097)
1163: fe 00        cp   $00
1165: ca 98 11     jp   z,$1198
1168: fe 08        cp   $08
116a: ca c7 12     jp   z,$12C7
116d: fe 04        cp   $04
116f: ca f6 13     jp   z,$13F6
1172: fe 0c        cp   $0C
1174: ca 25 15     jp   z,$1525
1177: c9           ret
1178: ff           rst  $38
1179: ff           rst  $38
117a: 02           ld   (bc),a
117b: 01 06 02     ld   bc,$0206
117e: 06 02        ld   b,$02
1180: 04           inc  b
1181: 04           inc  b
1182: 04           inc  b
1183: 04           inc  b
1184: 04           inc  b
1185: 04           inc  b
1186: 04           inc  b
1187: 04           inc  b
1188: 00           nop
1189: 08           ex   af,af'
118a: 00           nop
118b: 08           ex   af,af'
118c: 00           nop
118d: 08           ex   af,af'
118e: 00           nop
118f: 08           ex   af,af'
1190: 00           nop
1191: 08           ex   af,af'
1192: 00           nop
1193: 08           ex   af,af'
1194: 00           nop
1195: 08           ex   af,af'
1196: 00           nop
1197: 08           ex   af,af'
1198: 3a 8c e0     ld   a,($E08C)
119b: e6 07        and  $07
119d: c2 22 12     jp   nz,$1222
11a0: 3a 8d e0     ld   a,($E08D)
11a3: e6 07        and  $07
11a5: c2 22 12     jp   nz,$1222
11a8: cd 54 16     call $1654
11ab: ed 5b 8c e0  ld   de,($E08C)
11af: cd 98 1c     call $1C98
11b2: 32 9d e0     ld   ($E09D),a
11b5: e6 08        and  $08
11b7: ca f3 11     jp   z,$11F3
11ba: 47           ld   b,a
11bb: 3a 9e e0     ld   a,($E09E)
11be: a0           and  b
11bf: c2 dc 11     jp   nz,$11DC
11c2: 3a 9d e0     ld   a,($E09D)
11c5: e6 04        and  $04
11c7: 47           ld   b,a
11c8: 3a 9e e0     ld   a,($E09E)
11cb: a0           and  b
11cc: c2 dc 11     jp   nz,$11DC
11cf: 3a 9e e0     ld   a,($E09E)
11d2: 47           ld   b,a
11d3: 3a 9d e0     ld   a,($E09D)
11d6: a0           and  b
11d7: e6 03        and  $03
11d9: ca e6 11     jp   z,$11E6
11dc: 3a a0 e0     ld   a,($E0A0)
11df: 32 97 e0     ld   ($E097),a
11e2: cd 6e 16     call $166E
11e5: c9           ret
11e6: 3a 81 e0     ld   a,($E081)
11e9: 32 8c e0     ld   ($E08C),a
11ec: 3a 83 e0     ld   a,($E083)
11ef: 32 8d e0     ld   ($E08D),a
11f2: c9           ret
11f3: 3e 00        ld   a,$00
11f5: 32 80 e0     ld   ($E080),a
11f8: 3e 00        ld   a,$00
11fa: 32 82 e0     ld   ($E082),a
11fd: 3a 81 e0     ld   a,($E081)
1200: e6 f8        and  $F8
1202: 32 81 e0     ld   ($E081),a
1205: 32 8c e0     ld   ($E08C),a
1208: 3a 83 e0     ld   a,($E083)
120b: e6 f8        and  $F8
120d: 32 83 e0     ld   ($E083),a
1210: 32 8d e0     ld   ($E08D),a
1213: 21 00 00     ld   hl,$0000
1216: 22 87 e0     ld   ($E087),hl
1219: 21 00 00     ld   hl,$0000
121c: 22 89 e0     ld   ($E089),hl
121f: c3 c2 11     jp   $11C2
1222: ed 5b 8c e0  ld   de,($E08C)
1226: cd 98 1c     call $1C98
1229: 32 9d e0     ld   ($E09D),a
122c: e6 08        and  $08
122e: 47           ld   b,a
122f: 3a 9e e0     ld   a,($E09E)
1232: a0           and  b
1233: c2 dc 11     jp   nz,$11DC
1236: 3a 9d e0     ld   a,($E09D)
1239: e6 04        and  $04
123b: 47           ld   b,a
123c: 3a 9e e0     ld   a,($E09E)
123f: a0           and  b
1240: c2 dc 11     jp   nz,$11DC
1243: 3a a3 e0     ld   a,($E0A3)
1246: e6 01        and  $01
1248: c0           ret  nz
1249: 3a 8c e0     ld   a,($E08C)
124c: e6 07        and  $07
124e: fe 01        cp   $01
1250: ca 59 12     jp   z,$1259
1253: fe 07        cp   $07
1255: ca 87 12     jp   z,$1287
1258: c9           ret
1259: 3a 9d e0     ld   a,($E09D)
125c: e6 03        and  $03
125e: 47           ld   b,a
125f: 3a 9e e0     ld   a,($E09E)
1262: a0           and  b
1263: c8           ret  z
1264: 3a 8c e0     ld   a,($E08C)
1267: 3d           dec  a
1268: 32 8c e0     ld   ($E08C),a
126b: 3a 8c e0     ld   a,($E08C)
126e: 32 81 e0     ld   ($E081),a
1271: 3a 8d e0     ld   a,($E08D)
1274: 32 83 e0     ld   ($E083),a
1277: 3e 00        ld   a,$00
1279: 32 82 e0     ld   ($E082),a
127c: 3e 00        ld   a,$00
127e: 32 80 e0     ld   ($E080),a
1281: cd 54 16     call $1654
1284: c3 dc 11     jp   $11DC
1287: 3a 8c e0     ld   a,($E08C)
128a: 3c           inc  a
128b: 32 8c e0     ld   ($E08C),a
128e: ed 5b 8c e0  ld   de,($E08C)
1292: cd 98 1c     call $1C98
1295: e6 03        and  $03
1297: 47           ld   b,a
1298: 3a 9e e0     ld   a,($E09E)
129b: a0           and  b
129c: ca a2 12     jp   z,$12A2
129f: c3 6b 12     jp   $126B
12a2: 3a 81 e0     ld   a,($E081)
12a5: 32 8c e0     ld   ($E08C),a
12a8: 3a 83 e0     ld   a,($E083)
12ab: 32 8d e0     ld   ($E08D),a
12ae: c9           ret
12af: ed 5b 8c e0  ld   de,($E08C)
12b3: cd 98 1c     call $1C98
12b6: 32 9d e0     ld   ($E09D),a
12b9: e6 04        and  $04
12bb: 47           ld   b,a
12bc: 3a 9e e0     ld   a,($E09E)
12bf: a0           and  b
12c0: c2 dc 11     jp   nz,$11DC
12c3: cd 6e 16     call $166E
12c6: c9           ret
12c7: 3a 8c e0     ld   a,($E08C)
12ca: e6 07        and  $07
12cc: c2 51 13     jp   nz,$1351
12cf: 3a 8d e0     ld   a,($E08D)
12d2: e6 07        and  $07
12d4: c2 51 13     jp   nz,$1351
12d7: cd 54 16     call $1654
12da: ed 5b 8c e0  ld   de,($E08C)
12de: cd 98 1c     call $1C98
12e1: 32 9d e0     ld   ($E09D),a
12e4: e6 04        and  $04
12e6: ca 22 13     jp   z,$1322
12e9: 47           ld   b,a
12ea: 3a 9e e0     ld   a,($E09E)
12ed: a0           and  b
12ee: c2 0b 13     jp   nz,$130B
12f1: 3a 9d e0     ld   a,($E09D)
12f4: e6 08        and  $08
12f6: 47           ld   b,a
12f7: 3a 9e e0     ld   a,($E09E)
12fa: a0           and  b
12fb: c2 0b 13     jp   nz,$130B
12fe: 3a 9e e0     ld   a,($E09E)
1301: 47           ld   b,a
1302: 3a 9d e0     ld   a,($E09D)
1305: a0           and  b
1306: e6 03        and  $03
1308: ca 15 13     jp   z,$1315
130b: 3a a0 e0     ld   a,($E0A0)
130e: 32 97 e0     ld   ($E097),a
1311: cd 6e 16     call $166E
1314: c9           ret
1315: 3a 81 e0     ld   a,($E081)
1318: 32 8c e0     ld   ($E08C),a
131b: 3a 83 e0     ld   a,($E083)
131e: 32 8d e0     ld   ($E08D),a
1321: c9           ret
1322: 3e 00        ld   a,$00
1324: 32 80 e0     ld   ($E080),a
1327: 3e 00        ld   a,$00
1329: 32 82 e0     ld   ($E082),a
132c: 3a 81 e0     ld   a,($E081)
132f: e6 f8        and  $F8
1331: 32 81 e0     ld   ($E081),a
1334: 32 8c e0     ld   ($E08C),a
1337: 3a 83 e0     ld   a,($E083)
133a: e6 f8        and  $F8
133c: 32 83 e0     ld   ($E083),a
133f: 32 8d e0     ld   ($E08D),a
1342: 21 00 00     ld   hl,$0000
1345: 22 87 e0     ld   ($E087),hl
1348: 21 00 00     ld   hl,$0000
134b: 22 89 e0     ld   ($E089),hl
134e: c3 f1 12     jp   $12F1
1351: ed 5b 8c e0  ld   de,($E08C)
1355: cd 98 1c     call $1C98
1358: 32 9d e0     ld   ($E09D),a
135b: e6 04        and  $04
135d: 47           ld   b,a
135e: 3a 9e e0     ld   a,($E09E)
1361: a0           and  b
1362: c2 0b 13     jp   nz,$130B
1365: 3a 9d e0     ld   a,($E09D)
1368: e6 08        and  $08
136a: 47           ld   b,a
136b: 3a 9e e0     ld   a,($E09E)
136e: a0           and  b
136f: c2 0b 13     jp   nz,$130B
1372: 3a a3 e0     ld   a,($E0A3)
1375: e6 01        and  $01
1377: c0           ret  nz
1378: 3a 8c e0     ld   a,($E08C)
137b: e6 07        and  $07
137d: fe 01        cp   $01
137f: ca 88 13     jp   z,$1388
1382: fe 07        cp   $07
1384: ca b6 13     jp   z,$13B6
1387: c9           ret
1388: 3a 9d e0     ld   a,($E09D)
138b: e6 03        and  $03
138d: 47           ld   b,a
138e: 3a 9e e0     ld   a,($E09E)
1391: a0           and  b
1392: c8           ret  z
1393: 3a 8c e0     ld   a,($E08C)
1396: 3d           dec  a
1397: 32 8c e0     ld   ($E08C),a
139a: 3a 8c e0     ld   a,($E08C)
139d: 32 81 e0     ld   ($E081),a
13a0: 3a 8d e0     ld   a,($E08D)
13a3: 32 83 e0     ld   ($E083),a
13a6: 3e 00        ld   a,$00
13a8: 32 82 e0     ld   ($E082),a
13ab: 3e 00        ld   a,$00
13ad: 32 80 e0     ld   ($E080),a
13b0: cd 54 16     call $1654
13b3: c3 0b 13     jp   $130B
13b6: 3a 8c e0     ld   a,($E08C)
13b9: 3c           inc  a
13ba: 32 8c e0     ld   ($E08C),a
13bd: ed 5b 8c e0  ld   de,($E08C)
13c1: cd 98 1c     call $1C98
13c4: e6 03        and  $03
13c6: 47           ld   b,a
13c7: 3a 9e e0     ld   a,($E09E)
13ca: a0           and  b
13cb: ca d1 13     jp   z,$13D1
13ce: c3 9a 13     jp   $139A
13d1: 3a 81 e0     ld   a,($E081)
13d4: 32 8c e0     ld   ($E08C),a
13d7: 3a 83 e0     ld   a,($E083)
13da: 32 8d e0     ld   ($E08D),a
13dd: c9           ret
13de: ed 5b 8c e0  ld   de,($E08C)
13e2: cd 98 1c     call $1C98
13e5: 32 9d e0     ld   ($E09D),a
13e8: e6 08        and  $08
13ea: 47           ld   b,a
13eb: 3a 9e e0     ld   a,($E09E)
13ee: a0           and  b
13ef: c2 0b 13     jp   nz,$130B
13f2: cd 6e 16     call $166E
13f5: c9           ret
13f6: 3a 8c e0     ld   a,($E08C)
13f9: e6 07        and  $07
13fb: c2 80 14     jp   nz,$1480
13fe: 3a 8d e0     ld   a,($E08D)
1401: e6 07        and  $07
1403: c2 80 14     jp   nz,$1480
1406: cd 54 16     call $1654
1409: ed 5b 8c e0  ld   de,($E08C)
140d: cd 98 1c     call $1C98
1410: 32 9d e0     ld   ($E09D),a
1413: e6 01        and  $01
1415: ca 51 14     jp   z,$1451
1418: 47           ld   b,a
1419: 3a 9e e0     ld   a,($E09E)
141c: a0           and  b
141d: c2 3a 14     jp   nz,$143A
1420: 3a 9d e0     ld   a,($E09D)
1423: e6 02        and  $02
1425: 47           ld   b,a
1426: 3a 9e e0     ld   a,($E09E)
1429: a0           and  b
142a: c2 3a 14     jp   nz,$143A
142d: 3a 9e e0     ld   a,($E09E)
1430: 47           ld   b,a
1431: 3a 9d e0     ld   a,($E09D)
1434: a0           and  b
1435: e6 0c        and  $0C
1437: ca 44 14     jp   z,$1444
143a: 3a a0 e0     ld   a,($E0A0)
143d: 32 97 e0     ld   ($E097),a
1440: cd 6e 16     call $166E
1443: c9           ret
1444: 3a 81 e0     ld   a,($E081)
1447: 32 8c e0     ld   ($E08C),a
144a: 3a 83 e0     ld   a,($E083)
144d: 32 8d e0     ld   ($E08D),a
1450: c9           ret
1451: 3e 00        ld   a,$00
1453: 32 80 e0     ld   ($E080),a
1456: 3e 00        ld   a,$00
1458: 32 82 e0     ld   ($E082),a
145b: 3a 81 e0     ld   a,($E081)
145e: e6 f8        and  $F8
1460: 32 81 e0     ld   ($E081),a
1463: 32 8c e0     ld   ($E08C),a
1466: 3a 83 e0     ld   a,($E083)
1469: e6 f8        and  $F8
146b: 32 83 e0     ld   ($E083),a
146e: 32 8d e0     ld   ($E08D),a
1471: 21 00 00     ld   hl,$0000
1474: 22 87 e0     ld   ($E087),hl
1477: 21 00 00     ld   hl,$0000
147a: 22 89 e0     ld   ($E089),hl
147d: c3 20 14     jp   $1420
1480: ed 5b 8c e0  ld   de,($E08C)
1484: cd 98 1c     call $1C98
1487: 32 9d e0     ld   ($E09D),a
148a: e6 01        and  $01
148c: 47           ld   b,a
148d: 3a 9e e0     ld   a,($E09E)
1490: a0           and  b
1491: c2 3a 14     jp   nz,$143A
1494: 3a 9d e0     ld   a,($E09D)
1497: e6 02        and  $02
1499: 47           ld   b,a
149a: 3a 9e e0     ld   a,($E09E)
149d: a0           and  b
149e: c2 3a 14     jp   nz,$143A
14a1: 3a a3 e0     ld   a,($E0A3)
14a4: e6 01        and  $01
14a6: c0           ret  nz
14a7: 3a 8d e0     ld   a,($E08D)
14aa: e6 07        and  $07
14ac: fe 01        cp   $01
14ae: ca b7 14     jp   z,$14B7
14b1: fe 07        cp   $07
14b3: ca e5 14     jp   z,$14E5
14b6: c9           ret
14b7: 3a 9d e0     ld   a,($E09D)
14ba: e6 0c        and  $0C
14bc: 47           ld   b,a
14bd: 3a 9e e0     ld   a,($E09E)
14c0: a0           and  b
14c1: c8           ret  z
14c2: 3a 8d e0     ld   a,($E08D)
14c5: 3d           dec  a
14c6: 32 8d e0     ld   ($E08D),a
14c9: 3a 8c e0     ld   a,($E08C)
14cc: 32 81 e0     ld   ($E081),a
14cf: 3a 8d e0     ld   a,($E08D)
14d2: 32 83 e0     ld   ($E083),a
14d5: 3e 00        ld   a,$00
14d7: 32 82 e0     ld   ($E082),a
14da: 3e 00        ld   a,$00
14dc: 32 80 e0     ld   ($E080),a
14df: cd 54 16     call $1654
14e2: c3 3a 14     jp   $143A
14e5: 3a 8d e0     ld   a,($E08D)
14e8: 3c           inc  a
14e9: 32 8d e0     ld   ($E08D),a
14ec: ed 5b 8c e0  ld   de,($E08C)
14f0: cd 98 1c     call $1C98
14f3: e6 0c        and  $0C
14f5: 47           ld   b,a
14f6: 3a 9e e0     ld   a,($E09E)
14f9: a0           and  b
14fa: ca 00 15     jp   z,$1500
14fd: c3 c9 14     jp   $14C9
1500: 3a 81 e0     ld   a,($E081)
1503: 32 8c e0     ld   ($E08C),a
1506: 3a 83 e0     ld   a,($E083)
1509: 32 8d e0     ld   ($E08D),a
150c: c9           ret
150d: ed 5b 8c e0  ld   de,($E08C)
1511: cd 98 1c     call $1C98
1514: 32 9d e0     ld   ($E09D),a
1517: e6 02        and  $02
1519: 47           ld   b,a
151a: 3a 9e e0     ld   a,($E09E)
151d: a0           and  b
151e: c2 3a 14     jp   nz,$143A
1521: cd 6e 16     call $166E
1524: c9           ret
1525: 3a 8c e0     ld   a,($E08C)
1528: e6 07        and  $07
152a: c2 af 15     jp   nz,$15AF
152d: 3a 8d e0     ld   a,($E08D)
1530: e6 07        and  $07
1532: c2 af 15     jp   nz,$15AF
1535: cd 54 16     call $1654
1538: ed 5b 8c e0  ld   de,($E08C)
153c: cd 98 1c     call $1C98
153f: 32 9d e0     ld   ($E09D),a
1542: e6 02        and  $02
1544: ca 80 15     jp   z,$1580
1547: 47           ld   b,a
1548: 3a 9e e0     ld   a,($E09E)
154b: a0           and  b
154c: c2 69 15     jp   nz,$1569
154f: 3a 9d e0     ld   a,($E09D)
1552: e6 01        and  $01
1554: 47           ld   b,a
1555: 3a 9e e0     ld   a,($E09E)
1558: a0           and  b
1559: c2 69 15     jp   nz,$1569
155c: 3a 9e e0     ld   a,($E09E)
155f: 47           ld   b,a
1560: 3a 9d e0     ld   a,($E09D)
1563: a0           and  b
1564: e6 0c        and  $0C
1566: ca 73 15     jp   z,$1573
1569: 3a a0 e0     ld   a,($E0A0)
156c: 32 97 e0     ld   ($E097),a
156f: cd 6e 16     call $166E
1572: c9           ret
1573: 3a 81 e0     ld   a,($E081)
1576: 32 8c e0     ld   ($E08C),a
1579: 3a 83 e0     ld   a,($E083)
157c: 32 8d e0     ld   ($E08D),a
157f: c9           ret
1580: 3e 00        ld   a,$00
1582: 32 80 e0     ld   ($E080),a
1585: 3e 00        ld   a,$00
1587: 32 82 e0     ld   ($E082),a
158a: 3a 81 e0     ld   a,($E081)
158d: e6 f8        and  $F8
158f: 32 81 e0     ld   ($E081),a
1592: 32 8c e0     ld   ($E08C),a
1595: 3a 83 e0     ld   a,($E083)
1598: e6 f8        and  $F8
159a: 32 83 e0     ld   ($E083),a
159d: 32 8d e0     ld   ($E08D),a
15a0: 21 00 00     ld   hl,$0000
15a3: 22 87 e0     ld   ($E087),hl
15a6: 21 00 00     ld   hl,$0000
15a9: 22 89 e0     ld   ($E089),hl
15ac: c3 4f 15     jp   $154F
15af: ed 5b 8c e0  ld   de,($E08C)
15b3: cd 98 1c     call $1C98
15b6: 32 9d e0     ld   ($E09D),a
15b9: e6 02        and  $02
15bb: 47           ld   b,a
15bc: 3a 9e e0     ld   a,($E09E)
15bf: a0           and  b
15c0: c2 69 15     jp   nz,$1569
15c3: 3a 9d e0     ld   a,($E09D)
15c6: e6 01        and  $01
15c8: 47           ld   b,a
15c9: 3a 9e e0     ld   a,($E09E)
15cc: a0           and  b
15cd: c2 69 15     jp   nz,$1569
15d0: 3a a3 e0     ld   a,($E0A3)
15d3: e6 01        and  $01
15d5: c0           ret  nz
15d6: 3a 8d e0     ld   a,($E08D)
15d9: e6 07        and  $07
15db: fe 01        cp   $01
15dd: ca e6 15     jp   z,$15E6
15e0: fe 07        cp   $07
15e2: ca 14 16     jp   z,$1614
15e5: c9           ret
15e6: 3a 9d e0     ld   a,($E09D)
15e9: e6 0c        and  $0C
15eb: 47           ld   b,a
15ec: 3a 9e e0     ld   a,($E09E)
15ef: a0           and  b
15f0: c8           ret  z
15f1: 3a 8d e0     ld   a,($E08D)
15f4: 3d           dec  a
15f5: 32 8d e0     ld   ($E08D),a
15f8: 3a 8c e0     ld   a,($E08C)
15fb: 32 81 e0     ld   ($E081),a
15fe: 3a 8d e0     ld   a,($E08D)
1601: 32 83 e0     ld   ($E083),a
1604: 3e 00        ld   a,$00
1606: 32 82 e0     ld   ($E082),a
1609: 3e 00        ld   a,$00
160b: 32 80 e0     ld   ($E080),a
160e: cd 54 16     call $1654
1611: c3 69 15     jp   $1569
1614: 3a 8d e0     ld   a,($E08D)
1617: 3c           inc  a
1618: 32 8d e0     ld   ($E08D),a
161b: ed 5b 8c e0  ld   de,($E08C)
161f: cd 98 1c     call $1C98
1622: e6 0c        and  $0C
1624: 47           ld   b,a
1625: 3a 9e e0     ld   a,($E09E)
1628: a0           and  b
1629: ca 2f 16     jp   z,$162F
162c: c3 f8 15     jp   $15F8
162f: 3a 81 e0     ld   a,($E081)
1632: 32 8c e0     ld   ($E08C),a
1635: 3a 83 e0     ld   a,($E083)
1638: 32 8d e0     ld   ($E08D),a
163b: c9           ret
163c: ed 5b 8c e0  ld   de,($E08C)
1640: cd 98 1c     call $1C98
1643: 32 9d e0     ld   ($E09D),a
1646: e6 01        and  $01
1648: 47           ld   b,a
1649: 3a 9e e0     ld   a,($E09E)
164c: a0           and  b
164d: c2 69 15     jp   nz,$1569
1650: cd 6e 16     call $166E
1653: c9           ret
1654: 3e 00        ld   a,$00
1656: 32 52 80     ld   ($8052),a
1659: 3a a3 e0     ld   a,($E0A3)
165c: cb 47        bit  0,a
165e: c0           ret  nz
165f: 2a 8c e0     ld   hl,($E08C)
1662: 22 a1 80     ld   ($80A1),hl
1665: 3e ff        ld   a,$FF
1667: 32 52 80     ld   ($8052),a
166a: cd e8 1c     call $1CE8
166d: c9           ret
166e: 3a 97 e0     ld   a,($E097)
1671: 1f           rra
1672: e6 0f        and  $0F
1674: 6f           ld   l,a
1675: 26 00        ld   h,$00
1677: 11 cd 16     ld   de,$16CD
167a: 19           add  hl,de
167b: 7e           ld   a,(hl)
167c: e5           push hl
167d: b7           or   a
167e: ca 9d 16     jp   z,$169D
1681: fa 8d 16     jp   m,$168D
1684: 2a 9b e0     ld   hl,($E09B)
1687: 22 87 e0     ld   ($E087),hl
168a: c3 a3 16     jp   $16A3
168d: af           xor  a
168e: 21 00 00     ld   hl,$0000
1691: ed 5b 9b e0  ld   de,($E09B)
1695: ed 52        sbc  hl,de
1697: 22 87 e0     ld   ($E087),hl
169a: c3 a3 16     jp   $16A3
169d: 21 00 00     ld   hl,$0000
16a0: 22 87 e0     ld   ($E087),hl
16a3: e1           pop  hl
16a4: 23           inc  hl
16a5: 7e           ld   a,(hl)
16a6: b7           or   a
16a7: ca c6 16     jp   z,$16C6
16aa: fa b6 16     jp   m,$16B6
16ad: 2a 9b e0     ld   hl,($E09B)
16b0: 22 89 e0     ld   ($E089),hl
16b3: c3 cc 16     jp   $16CC
16b6: af           xor  a
16b7: 21 00 00     ld   hl,$0000
16ba: ed 5b 9b e0  ld   de,($E09B)
16be: ed 52        sbc  hl,de
16c0: 22 89 e0     ld   ($E089),hl
16c3: c3 cc 16     jp   $16CC
16c6: 21 00 00     ld   hl,$0000
16c9: 22 89 e0     ld   ($E089),hl
16cc: c9           ret
16cd: 01 00 00     ld   bc,$0000
16d0: 01 ff 00     ld   bc,$00FF
16d3: 00           nop
16d4: ff           rst  $38
16d5: 3a a0 80     ld   a,($80A0)
16d8: b7           or   a
16d9: c2 e6 16     jp   nz,$16E6
16dc: c3 f1 16     jp   $16F1
16df: 3a a0 80     ld   a,($80A0)
16e2: b7           or   a
16e3: c2 f1 16     jp   nz,$16F1
16e6: 3a 9f 80     ld   a,($809F)
16e9: e6 15        and  $15
16eb: 32 9f 80     ld   ($809F),a
16ee: d3 10        out  ($10),a
16f0: c9           ret
16f1: 3a 9f 80     ld   a,($809F)
16f4: e6 15        and  $15
16f6: f6 0a        or   $0A
16f8: 32 9f 80     ld   ($809F),a
16fb: d3 10        out  ($10),a
16fd: c9           ret
16fe: 3a a0 80     ld   a,($80A0)
1701: ee ff        xor  $FF
1703: 32 a0 80     ld   ($80A0),a
1706: 3a a0 80     ld   a,($80A0)
1709: b7           or   a
170a: c2 18 17     jp   nz,$1718
170d: 3a 9f 80     ld   a,($809F)
1710: e6 01        and  $01
1712: 32 9f 80     ld   ($809F),a
1715: d3 10        out  ($10),a
1717: c9           ret
1718: 3a 9f 80     ld   a,($809F)
171b: e6 01        and  $01
171d: f6 1e        or   $1E
171f: 32 9f 80     ld   ($809F),a
1722: d3 10        out  ($10),a
1724: c9           ret
1725: 3e ff        ld   a,$FF
1727: 32 a0 80     ld   ($80A0),a
172a: 3e 1e        ld   a,$1E
172c: 32 9f 80     ld   ($809F),a
172f: d3 10        out  ($10),a
1731: c9           ret
1732: 3e da        ld   a,$DA
1734: 32 08 e0     ld   ($E008),a
1737: 7e           ld   a,(hl)
1738: b7           or   a
1739: c8           ret  z
173a: e5           push hl
173b: d6 20        sub  $20
173d: 6f           ld   l,a
173e: 26 00        ld   h,$00
1740: 29           add  hl,hl
1741: 29           add  hl,hl
1742: 29           add  hl,hl
1743: 11 a0 26     ld   de,$26A0
1746: 19           add  hl,de
1747: 22 9d 80     ld   ($809D),hl
174a: fd e5        push iy
174c: cd df 16     call $16DF
174f: cd 67 17     call $1767
1752: fd e1        pop  iy
1754: cd d5 16     call $16D5
1757: 2a 9d 80     ld   hl,($809D)
175a: cd 67 17     call $1767
175d: e1           pop  hl
175e: 23           inc  hl
175f: 11 08 00     ld   de,$0008
1762: fd 19        add  iy,de
1764: c3 37 17     jp   $1737
1767: 22 00 e0     ld   ($E000),hl
176a: 21 00 07     ld   hl,$0700
176d: 22 04 e0     ld   ($E004),hl
1770: fd 22 02 e0  ld   ($E002),iy
1774: cd 1b e0     call $E01B
1777: c9           ret
1778: 3e ca        ld   a,$CA
177a: 32 08 e0     ld   ($E008),a
177d: 3a 96 e0     ld   a,($E096)
1780: b7           or   a
1781: ca 99 17     jp   z,$1799
1784: 2a 94 e0     ld   hl,($E094)
1787: 22 00 e0     ld   ($E000),hl
178a: 2a 90 e0     ld   hl,($E090)
178d: 22 9b 80     ld   ($809B),hl
1790: cd 8d 18     call $188D
1793: 3e 00        ld   a,$00
1795: 32 96 e0     ld   ($E096),a
1798: c9           ret
1799: 2a 94 e0     ld   hl,($E094)
179c: 22 00 e0     ld   ($E000),hl
179f: 2a 90 e0     ld   hl,($E090)
17a2: 22 9b 80     ld   ($809B),hl
17a5: cd 37 18     call $1837
17a8: c9           ret
17a9: 3e ca        ld   a,$CA
17ab: 32 08 e0     ld   ($E008),a
17ae: 3e 00        ld   a,$00
17b0: 32 a9 e0     ld   ($E0A9),a
17b3: 3a a8 e0     ld   a,($E0A8)
17b6: b7           or   a
17b7: ca 1e 18     jp   z,$181E
17ba: 2a a6 e0     ld   hl,($E0A6)
17bd: 29           add  hl,hl
17be: 7c           ld   a,h
17bf: b5           or   l
17c0: ca f2 17     jp   z,$17F2
17c3: 7c           ld   a,h
17c4: b7           or   a
17c5: c2 cd 17     jp   nz,$17CD
17c8: cb 6d        bit  5,l
17ca: c2 12 18     jp   nz,$1812
17cd: 3e ff        ld   a,$FF
17cf: 32 a9 e0     ld   ($E0A9),a
17d2: 2a a6 e0     ld   hl,($E0A6)
17d5: 2b           dec  hl
17d6: 22 a6 e0     ld   ($E0A6),hl
17d9: cd c0 18     call $18C0
17dc: 2a 84 e0     ld   hl,($E084)
17df: 22 00 e0     ld   ($E000),hl
17e2: 3a 81 e0     ld   a,($E081)
17e5: 32 9b 80     ld   ($809B),a
17e8: 3a 83 e0     ld   a,($E083)
17eb: 32 9c 80     ld   ($809C),a
17ee: cd 8d 18     call $188D
17f1: c9           ret
17f2: 3e 00        ld   a,$00
17f4: 32 a9 e0     ld   ($E0A9),a
17f7: 3e 00        ld   a,$00
17f9: 32 a8 e0     ld   ($E0A8),a
17fc: 21 00 00     ld   hl,$0000
17ff: 22 a6 e0     ld   ($E0A6),hl
1802: 3e 00        ld   a,$00
1804: 32 8d 82     ld   ($828D),a
1807: 3e ff        ld   a,$FF
1809: 32 00 80     ld   ($8000),a
180c: cd 1e 36     call $361E
180f: c3 1e 18     jp   $181E
1812: 2a a6 e0     ld   hl,($E0A6)
1815: 2b           dec  hl
1816: 22 a6 e0     ld   ($E0A6),hl
1819: 3e 00        ld   a,$00
181b: 32 a9 e0     ld   ($E0A9),a
181e: cd c0 18     call $18C0
1821: 2a 84 e0     ld   hl,($E084)
1824: 22 00 e0     ld   ($E000),hl
1827: 3a 81 e0     ld   a,($E081)
182a: 32 9b 80     ld   ($809B),a
182d: 3a 83 e0     ld   a,($E083)
1830: 32 9c 80     ld   ($809C),a
1833: cd 37 18     call $1837
1836: c9           ret
1837: 3a 06 e0     ld   a,($E006)
183a: 32 04 e0     ld   ($E004),a
183d: 32 97 80     ld   ($8097),a
1840: 3a 06 e0     ld   a,($E006)
1843: 32 05 e0     ld   ($E005),a
1846: 32 98 80     ld   ($8098),a
1849: 2a 9b 80     ld   hl,($809B)
184c: 22 02 e0     ld   ($E002),hl
184f: 3a a3 e0     ld   a,($E0A3)
1852: cb 47        bit  0,a
1854: ca 72 18     jp   z,$1872
1857: 3e 01        ld   a,$01
1859: d3 50        out  ($50),a
185b: cd 10 e0     call $E010
185e: 2a 97 80     ld   hl,($8097)
1861: 22 04 e0     ld   ($E004),hl
1864: 2a 9b 80     ld   hl,($809B)
1867: 22 02 e0     ld   ($E002),hl
186a: 3e 12        ld   a,$12
186c: d3 50        out  ($50),a
186e: cd 10 e0     call $E010
1871: c9           ret
1872: 3e 12        ld   a,$12
1874: d3 50        out  ($50),a
1876: cd 10 e0     call $E010
1879: 2a 97 80     ld   hl,($8097)
187c: 22 04 e0     ld   ($E004),hl
187f: 2a 9b 80     ld   hl,($809B)
1882: 22 02 e0     ld   ($E002),hl
1885: 3e 24        ld   a,$24
1887: d3 50        out  ($50),a
1889: cd 10 e0     call $E010
188c: c9           ret
188d: 3a 06 e0     ld   a,($E006)
1890: 32 04 e0     ld   ($E004),a
1893: 32 97 80     ld   ($8097),a
1896: 3a 06 e0     ld   a,($E006)
1899: 32 05 e0     ld   ($E005),a
189c: 32 98 80     ld   ($8098),a
189f: 2a 9b 80     ld   hl,($809B)
18a2: 22 02 e0     ld   ($E002),hl
18a5: 3e 24        ld   a,$24
18a7: d3 50        out  ($50),a
18a9: cd 10 e0     call $E010
18ac: 2a 97 80     ld   hl,($8097)
18af: 22 04 e0     ld   ($E004),hl
18b2: 2a 9b 80     ld   hl,($809B)
18b5: 22 02 e0     ld   ($E002),hl
18b8: 3e 01        ld   a,$01
18ba: d3 50        out  ($50),a
18bc: cd 10 e0     call $E010
18bf: c9           ret
18c0: 3a a3 e0     ld   a,($E0A3)
18c3: cb 47        bit  0,a
18c5: ca e8 18     jp   z,$18E8
18c8: 11 57 80     ld   de,$8057
18cb: 3a 97 e0     ld   a,($E097)
18ce: 6f           ld   l,a
18cf: 26 00        ld   h,$00
18d1: 29           add  hl,hl
18d2: 19           add  hl,de
18d3: eb           ex   de,hl
18d4: 3a 98 e0     ld   a,($E098)
18d7: e6 03        and  $03
18d9: 6f           ld   l,a
18da: 26 00        ld   h,$00
18dc: 29           add  hl,hl
18dd: 19           add  hl,de
18de: 7e           ld   a,(hl)
18df: 32 84 e0     ld   ($E084),a
18e2: 23           inc  hl
18e3: 7e           ld   a,(hl)
18e4: 32 85 e0     ld   ($E085),a
18e7: c9           ret
18e8: 11 77 80     ld   de,$8077
18eb: 3a 97 e0     ld   a,($E097)
18ee: 6f           ld   l,a
18ef: 26 00        ld   h,$00
18f1: 29           add  hl,hl
18f2: 19           add  hl,de
18f3: eb           ex   de,hl
18f4: 3a 98 e0     ld   a,($E098)
18f7: e6 03        and  $03
18f9: 6f           ld   l,a
18fa: 26 00        ld   h,$00
18fc: 29           add  hl,hl
18fd: 19           add  hl,de
18fe: 7e           ld   a,(hl)
18ff: 32 84 e0     ld   ($E084),a
1902: 23           inc  hl
1903: 7e           ld   a,(hl)
1904: 32 85 e0     ld   ($E085),a
1907: c9           ret
1908: 3e ca        ld   a,$CA
190a: 32 08 e0     ld   ($E008),a
190d: 21 00 20     ld   hl,$2000
1910: 22 00 e0     ld   ($E000),hl
1913: 01 20 00     ld   bc,$0020
1916: 11 06 e0     ld   de,$E006
1919: 21 57 80     ld   hl,$8057
191c: cd 28 19     call $1928
191f: 01 20 00     ld   bc,$0020
1922: 11 06 e0     ld   de,$E006
1925: 21 77 80     ld   hl,$8077
1928: 1a           ld   a,(de)
1929: 77           ld   (hl),a
192a: 23           inc  hl
192b: 0b           dec  bc
192c: 79           ld   a,c
192d: b0           or   b
192e: c2 28 19     jp   nz,$1928
1931: c9           ret
1932: 3a b7 82     ld   a,($82B7)
1935: cb 47        bit  0,a
1937: c2 4c 19     jp   nz,$194C
193a: 21 aa 80     ld   hl,$80AA
193d: 06 48        ld   b,$48
193f: 36 00        ld   (hl),$00
1941: 23           inc  hl
1942: 10 fb        djnz $193F
1944: dd 21 aa 80  ld   ix,$80AA
1948: cd 5e 19     call $195E
194b: c9           ret
194c: 21 f2 80     ld   hl,$80F2
194f: 06 48        ld   b,$48
1951: 36 00        ld   (hl),$00
1953: 23           inc  hl
1954: 10 fb        djnz $1951
1956: dd 21 f2 80  ld   ix,$80F2
195a: cd 5e 19     call $195E
195d: c9           ret
195e: cd 35 3a     call $3A35
1961: 3e 00        ld   a,$00
1963: 32 a1 80     ld   ($80A1),a
1966: 3e 00        ld   a,$00
1968: 32 a2 80     ld   ($80A2),a
196b: ed 5b a1 80  ld   de,($80A1)
196f: cd 98 1c     call $1C98
1972: 32 9d e0     ld   ($E09D),a
1975: e6 b0        and  $B0
1977: cb 7f        bit  7,a
1979: c2 aa 19     jp   nz,$19AA
197c: fe 30        cp   $30
197e: ca ad 19     jp   z,$19AD
1981: fe 20        cp   $20
1983: ca e3 19     jp   z,$19E3
1986: fe 10        cp   $10
1988: ca 19 1a     jp   z,$1A19
198b: 3e 00        ld   a,$00
198d: cd 86 1c     call $1C86
1990: 3a a1 80     ld   a,($80A1)
1993: c6 08        add  a,$08
1995: 32 a1 80     ld   ($80A1),a
1998: da 9e 19     jp   c,$199E
199b: c3 6b 19     jp   $196B
199e: 3a a2 80     ld   a,($80A2)
19a1: c6 08        add  a,$08
19a3: 32 a2 80     ld   ($80A2),a
19a6: d8           ret  c
19a7: c3 6b 19     jp   $196B
19aa: c3 8b 19     jp   $198B
19ad: dd 6e 04     ld   l,(ix+$04)
19b0: dd 66 05     ld   h,(ix+$05)
19b3: 23           inc  hl
19b4: dd 75 04     ld   (ix+$04),l
19b7: dd 74 05     ld   (ix+$05),h
19ba: af           xor  a
19bb: dd 7e 06     ld   a,(ix+$06)
19be: 17           rla
19bf: 5f           ld   e,a
19c0: 16 00        ld   d,$00
19c2: 21 07 00     ld   hl,$0007
19c5: 19           add  hl,de
19c6: eb           ex   de,hl
19c7: dd e5        push ix
19c9: dd 19        add  ix,de
19cb: dd e5        push ix
19cd: d1           pop  de
19ce: dd e1        pop  ix
19d0: 3a a1 80     ld   a,($80A1)
19d3: 12           ld   (de),a
19d4: 13           inc  de
19d5: 3a a2 80     ld   a,($80A2)
19d8: 12           ld   (de),a
19d9: dd 7e 06     ld   a,(ix+$06)
19dc: 3c           inc  a
19dd: dd 77 06     ld   (ix+$06),a
19e0: c3 19 1a     jp   $1A19
19e3: dd 6e 02     ld   l,(ix+$02)
19e6: dd 66 03     ld   h,(ix+$03)
19e9: 23           inc  hl
19ea: dd 75 02     ld   (ix+$02),l
19ed: dd 74 03     ld   (ix+$03),h
19f0: af           xor  a
19f1: dd 7e 27     ld   a,(ix+$27)
19f4: 17           rla
19f5: 5f           ld   e,a
19f6: 16 00        ld   d,$00
19f8: 21 28 00     ld   hl,$0028
19fb: 19           add  hl,de
19fc: eb           ex   de,hl
19fd: dd e5        push ix
19ff: dd 19        add  ix,de
1a01: dd e5        push ix
1a03: d1           pop  de
1a04: dd e1        pop  ix
1a06: 3a a1 80     ld   a,($80A1)
1a09: 12           ld   (de),a
1a0a: 13           inc  de
1a0b: 3a a2 80     ld   a,($80A2)
1a0e: 12           ld   (de),a
1a0f: dd 7e 27     ld   a,(ix+$27)
1a12: 3c           inc  a
1a13: dd 77 27     ld   (ix+$27),a
1a16: c3 19 1a     jp   $1A19
1a19: dd 6e 00     ld   l,(ix+$00)
1a1c: dd 66 01     ld   h,(ix+$01)
1a1f: 23           inc  hl
1a20: dd 75 00     ld   (ix+$00),l
1a23: dd 74 01     ld   (ix+$01),h
1a26: c3 29 1a     jp   $1A29
1a29: 3e ff        ld   a,$FF
1a2b: cd 86 1c     call $1C86
1a2e: c3 90 19     jp   $1990
1a31: cd d7 1b     call $1BD7
1a34: 3e 00        ld   a,$00
1a36: 32 a1 80     ld   ($80A1),a
1a39: 3e 08        ld   a,$08
1a3b: 32 a2 80     ld   ($80A2),a
1a3e: ed 5b a1 80  ld   de,($80A1)
1a42: cd 98 1c     call $1C98
1a45: 32 9d e0     ld   ($E09D),a
1a48: cb 7f        bit  7,a
1a4a: c2 55 1a     jp   nz,$1A55
1a4d: cd af 1c     call $1CAF
1a50: 7b           ld   a,e
1a51: a1           and  c
1a52: ca 60 1a     jp   z,$1A60
1a55: 3a 9d e0     ld   a,($E09D)
1a58: 47           ld   b,a
1a59: ed 5b a1 80  ld   de,($80A1)
1a5d: cd 7a 1a     call $1A7A
1a60: 3a a1 80     ld   a,($80A1)
1a63: c6 08        add  a,$08
1a65: 32 a1 80     ld   ($80A1),a
1a68: da 6e 1a     jp   c,$1A6E
1a6b: c3 3e 1a     jp   $1A3E
1a6e: 3a a2 80     ld   a,($80A2)
1a71: c6 08        add  a,$08
1a73: 32 a2 80     ld   ($80A2),a
1a76: d8           ret  c
1a77: c3 3e 1a     jp   $1A3E
1a7a: 3e ca        ld   a,$CA
1a7c: 32 08 e0     ld   ($E008),a
1a7f: ed 53 02 e0  ld   ($E002),de
1a83: fd 2a 02 e0  ld   iy,($E002)
1a87: 78           ld   a,b
1a88: e6 b0        and  $B0
1a8a: cb 7f        bit  7,a
1a8c: c2 35 1b     jp   nz,$1B35
1a8f: fe 30        cp   $30
1a91: ca 25 1b     jp   z,$1B25
1a94: fe 20        cp   $20
1a96: ca 05 1b     jp   z,$1B05
1a99: fe 10        cp   $10
1a9b: ca 9f 1a     jp   z,$1A9F
1a9e: c9           ret
1a9f: 3e 38        ld   a,$38
1aa1: d3 50        out  ($50),a
1aa3: d5           push de
1aa4: 11 60 ff     ld   de,$FF60
1aa7: fd 19        add  iy,de
1aa9: d1           pop  de
1aaa: f5           push af
1aab: cd df 16     call $16DF
1aae: f1           pop  af
1aaf: 3e c6        ld   a,$C6
1ab1: fd ae 00     xor  (iy+$00)
1ab4: fd 77 00     ld   (iy+$00),a
1ab7: 06 ee        ld   b,$EE
1ab9: 78           ld   a,b
1aba: fd ae 20     xor  (iy+$20)
1abd: fd 77 20     ld   (iy+$20),a
1ac0: 78           ld   a,b
1ac1: fd ae e0     xor  (iy-$20)
1ac4: fd 77 e0     ld   (iy-$20),a
1ac7: 06 fe        ld   b,$FE
1ac9: 78           ld   a,b
1aca: fd ae 40     xor  (iy+$40)
1acd: fd 77 40     ld   (iy+$40),a
1ad0: 78           ld   a,b
1ad1: fd ae c0     xor  (iy-$40)
1ad4: fd 77 c0     ld   (iy-$40),a
1ad7: f5           push af
1ad8: cd d5 16     call $16D5
1adb: f1           pop  af
1adc: 3e c6        ld   a,$C6
1ade: fd ae 00     xor  (iy+$00)
1ae1: fd 77 00     ld   (iy+$00),a
1ae4: 06 ee        ld   b,$EE
1ae6: 78           ld   a,b
1ae7: fd ae 20     xor  (iy+$20)
1aea: fd 77 20     ld   (iy+$20),a
1aed: 78           ld   a,b
1aee: fd ae e0     xor  (iy-$20)
1af1: fd 77 e0     ld   (iy-$20),a
1af4: 06 fe        ld   b,$FE
1af6: 78           ld   a,b
1af7: fd ae 40     xor  (iy+$40)
1afa: fd 77 40     ld   (iy+$40),a
1afd: 78           ld   a,b
1afe: fd ae c0     xor  (iy-$40)
1b01: fd 77 c0     ld   (iy-$40),a
1b04: c9           ret
1b05: 11 c0 ff     ld   de,$FFC0
1b08: fd 19        add  iy,de
1b0a: fd e5        push iy
1b0c: 21 23 1b     ld   hl,$1B23
1b0f: 3e 01        ld   a,$01
1b11: d3 50        out  ($50),a
1b13: cd 7c 0b     call $0B7C
1b16: fd e1        pop  iy
1b18: 21 23 1b     ld   hl,$1B23
1b1b: 3e 12        ld   a,$12
1b1d: d3 50        out  ($50),a
1b1f: cd 7c 0b     call $0B7C
1b22: c9           ret
1b23: 24           inc  h
1b24: 00           nop
1b25: c3 9f 1a     jp   $1A9F
1b28: 21 33 1b     ld   hl,$1B33
1b2b: 3e 24        ld   a,$24
1b2d: d3 50        out  ($50),a
1b2f: cd 7c 0b     call $0B7C
1b32: c9           ret
1b33: 2a 00 e5     ld   hl,($E500)
1b36: dd e1        pop  ix
1b38: 21 a3 80     ld   hl,$80A3
1b3b: 36 00        ld   (hl),$00
1b3d: dd cb e0 7e  bit  7,(ix-$20)
1b41: c2 49 1b     jp   nz,$1B49
1b44: cb 9e        res  3,(hl)
1b46: c3 4b 1b     jp   $1B4B
1b49: cb de        set  3,(hl)
1b4b: dd cb 20 7e  bit  7,(ix+$20)
1b4f: c2 57 1b     jp   nz,$1B57
1b52: cb 96        res  2,(hl)
1b54: c3 59 1b     jp   $1B59
1b57: cb d6        set  2,(hl)
1b59: dd cb ff 7e  bit  7,(ix-$01)
1b5d: c2 65 1b     jp   nz,$1B65
1b60: cb 8e        res  1,(hl)
1b62: c3 67 1b     jp   $1B67
1b65: cb ce        set  1,(hl)
1b67: dd cb 01 7e  bit  7,(ix+$01)
1b6b: c2 73 1b     jp   nz,$1B73
1b6e: cb 86        res  0,(hl)
1b70: c3 75 1b     jp   $1B75
1b73: cb c6        set  0,(hl)
1b75: 3a a3 80     ld   a,($80A3)
1b78: 6f           ld   l,a
1b79: 26 00        ld   h,$00
1b7b: 29           add  hl,hl
1b7c: 11 66 1c     ld   de,$1C66
1b7f: 19           add  hl,de
1b80: 5e           ld   e,(hl)
1b81: 23           inc  hl
1b82: 56           ld   d,(hl)
1b83: eb           ex   de,hl
1b84: 22 a4 80     ld   ($80A4),hl
1b87: 3a a8 80     ld   a,($80A8)
1b8a: d3 50        out  ($50),a
1b8c: cd 9a 1b     call $1B9A
1b8f: 3a a9 80     ld   a,($80A9)
1b92: b7           or   a
1b93: c8           ret  z
1b94: d3 50        out  ($50),a
1b96: cd 9a 1b     call $1B9A
1b99: c9           ret
1b9a: e5           push hl
1b9b: fd e5        push iy
1b9d: 06 08        ld   b,$08
1b9f: 11 e0 ff     ld   de,$FFE0
1ba2: 3a a6 80     ld   a,($80A6)
1ba5: fe 00        cp   $00
1ba7: ca b7 1b     jp   z,$1BB7
1baa: ed 5f        ld   a,r
1bac: 00           nop
1bad: 87           add  a,a
1bae: 87           add  a,a
1baf: 87           add  a,a
1bb0: 4f           ld   c,a
1bb1: ed 5f        ld   a,r
1bb3: b1           or   c
1bb4: c3 ba 1b     jp   $1BBA
1bb7: 3a a7 80     ld   a,($80A7)
1bba: f5           push af
1bbb: f5           push af
1bbc: cd df 16     call $16DF
1bbf: f1           pop  af
1bc0: a6           and  (hl)
1bc1: fd 77 00     ld   (iy+$00),a
1bc4: f5           push af
1bc5: cd d5 16     call $16D5
1bc8: f1           pop  af
1bc9: f1           pop  af
1bca: a6           and  (hl)
1bcb: fd 77 00     ld   (iy+$00),a
1bce: 23           inc  hl
1bcf: fd 19        add  iy,de
1bd1: 10 cf        djnz $1BA2
1bd3: fd e1        pop  iy
1bd5: e1           pop  hl
1bd6: c9           ret
1bd7: 3a 8b 82     ld   a,($828B)
1bda: e6 07        and  $07
1bdc: 6f           ld   l,a
1bdd: 26 00        ld   h,$00
1bdf: 29           add  hl,hl
1be0: 29           add  hl,hl
1be1: 11 ee 1b     ld   de,$1BEE
1be4: 19           add  hl,de
1be5: 11 a6 80     ld   de,$80A6
1be8: 01 04 00     ld   bc,$0004
1beb: ed b0        ldir
1bed: c9           ret
1bee: ff           rst  $38
1bef: 00           nop
1bf0: 01 12 00     ld   bc,$0012
1bf3: ff           rst  $38
1bf4: 26 00        ld   h,$00
1bf6: ff           rst  $38
1bf7: 00           nop
1bf8: 24           inc  h
1bf9: 00           nop
1bfa: ff           rst  $38
1bfb: 00           nop
1bfc: 26 00        ld   h,$00
1bfe: ff           rst  $38
1bff: 00           nop
1c00: 01 00 00     ld   bc,$0000
1c03: aa           xor  d
1c04: 24           inc  h
1c05: 00           nop
1c06: 00           nop
1c07: ff           rst  $38
1c08: 27           daa
1c09: 00           nop
1c0a: 00           nop
1c0b: ff           rst  $38
1c0c: 01 00 00     ld   bc,$0000
1c0f: 00           nop
1c10: 00           nop
1c11: 00           nop
1c12: 7e           ld   a,(hl)
1c13: ff           rst  $38
1c14: ff           rst  $38
1c15: 7e           ld   a,(hl)
1c16: 00           nop
1c17: 00           nop
1c18: 00           nop
1c19: 00           nop
1c1a: ff           rst  $38
1c1b: ff           rst  $38
1c1c: ff           rst  $38
1c1d: ff           rst  $38
1c1e: 00           nop
1c1f: 00           nop
1c20: 00           nop
1c21: 00           nop
1c22: 3f           ccf
1c23: ff           rst  $38
1c24: ff           rst  $38
1c25: 3f           ccf
1c26: 00           nop
1c27: 00           nop
1c28: 00           nop
1c29: 00           nop
1c2a: fe ff        cp   $FF
1c2c: ff           rst  $38
1c2d: fe 00        cp   $00
1c2f: 00           nop
1c30: 00           nop
1c31: 00           nop
1c32: 18 7e        jr   $1CB2
1c34: 7e           ld   a,(hl)
1c35: ff           rst  $38
1c36: 00           nop
1c37: 00           nop
1c38: 00           nop
1c39: 00           nop
1c3a: 1f           rra
1c3b: 3f           ccf
1c3c: 7f           ld   a,a
1c3d: ff           rst  $38
1c3e: 00           nop
1c3f: 00           nop
1c40: 00           nop
1c41: 00           nop
1c42: f8           ret  m
1c43: fc fe ff     call m,$FFFE
1c46: ff           rst  $38
1c47: ff           rst  $38
1c48: ff           rst  $38
1c49: ff           rst  $38
1c4a: ff           rst  $38
1c4b: 7e           ld   a,(hl)
1c4c: 7e           ld   a,(hl)
1c4d: 18 ff        jr   $1C4E
1c4f: ff           rst  $38
1c50: ff           rst  $38
1c51: ff           rst  $38
1c52: ff           rst  $38
1c53: 7f           ld   a,a
1c54: 3f           ccf
1c55: 1f           rra
1c56: ff           rst  $38
1c57: ff           rst  $38
1c58: ff           rst  $38
1c59: ff           rst  $38
1c5a: ff           rst  $38
1c5b: fe fc        cp   $FC
1c5d: f8           ret  m
1c5e: ff           rst  $38
1c5f: ff           rst  $38
1c60: ff           rst  $38
1c61: ff           rst  $38
1c62: ff           rst  $38
1c63: ff           rst  $38
1c64: ff           rst  $38
1c65: ff           rst  $38
1c66: 0e 1c        ld   c,$1C
1c68: 1e 1c        ld   e,$1C
1c6a: 26 1c        ld   h,$1C
1c6c: 16 1c        ld   d,$1C
1c6e: 46           ld   b,(hl)
1c6f: 1c           inc  e
1c70: 4e           ld   c,(hl)
1c71: 1c           inc  e
1c72: 56           ld   d,(hl)
1c73: 1c           inc  e
1c74: 5e           ld   e,(hl)
1c75: 1c           inc  e
1c76: 2e 1c        ld   l,$1C
1c78: 36 1c        ld   (hl),$1C
1c7a: 3e 1c        ld   a,$1C
1c7c: 16 1c        ld   d,$1C
1c7e: 5e           ld   e,(hl)
1c7f: 1c           inc  e
1c80: 5e           ld   e,(hl)
1c81: 1c           inc  e
1c82: 5e           ld   e,(hl)
1c83: 1c           inc  e
1c84: 5e           ld   e,(hl)
1c85: 1c           inc  e
1c86: f5           push af
1c87: cd af 1c     call $1CAF
1c8a: f1           pop  af
1c8b: b7           or   a
1c8c: c2 94 1c     jp   nz,$1C94
1c8f: 79           ld   a,c
1c90: 2f           cpl
1c91: a3           and  e
1c92: 77           ld   (hl),a
1c93: c9           ret
1c94: 79           ld   a,c
1c95: b3           or   e
1c96: 77           ld   (hl),a
1c97: c9           ret
1c98: 6a           ld   l,d
1c99: 26 00        ld   h,$00
1c9b: 29           add  hl,hl
1c9c: 29           add  hl,hl
1c9d: cb 3b        srl  e
1c9f: cb 3b        srl  e
1ca1: cb 3b        srl  e
1ca3: 7d           ld   a,l
1ca4: e6 e0        and  $E0
1ca6: b3           or   e
1ca7: 6f           ld   l,a
1ca8: eb           ex   de,hl
1ca9: 21 8e 86     ld   hl,$868E
1cac: 19           add  hl,de
1cad: 7e           ld   a,(hl)
1cae: c9           ret
1caf: ed 5b a1 80  ld   de,($80A1)
1cb3: 7b           ld   a,e
1cb4: 1f           rra
1cb5: 1f           rra
1cb6: 1f           rra
1cb7: 47           ld   b,a
1cb8: e6 07        and  $07
1cba: 4f           ld   c,a
1cbb: 78           ld   a,b
1cbc: 1f           rra
1cbd: 1f           rra
1cbe: 1f           rra
1cbf: e6 03        and  $03
1cc1: 5f           ld   e,a
1cc2: 7a           ld   a,d
1cc3: 1f           rra
1cc4: e6 7c        and  $7C
1cc6: b3           or   e
1cc7: 5f           ld   e,a
1cc8: 16 00        ld   d,$00
1cca: 3a b7 82     ld   a,($82B7)
1ccd: cb 47        bit  0,a
1ccf: c2 d8 1c     jp   nz,$1CD8
1cd2: 21 3c 81     ld   hl,$813C
1cd5: c3 db 1c     jp   $1CDB
1cd8: 21 bc 81     ld   hl,$81BC
1cdb: 19           add  hl,de
1cdc: 5e           ld   e,(hl)
1cdd: 79           ld   a,c
1cde: 47           ld   b,a
1cdf: 0e 01        ld   c,$01
1ce1: b7           or   a
1ce2: c8           ret  z
1ce3: cb 21        sla  c
1ce5: 10 fc        djnz $1CE3
1ce7: c9           ret
1ce8: cd af 1c     call $1CAF
1ceb: 7b           ld   a,e
1cec: a1           and  c
1ced: c8           ret  z
1cee: 79           ld   a,c
1cef: 2f           cpl
1cf0: a3           and  e
1cf1: 77           ld   (hl),a
1cf2: cd 7b 1f     call $1F7B
1cf5: 3a b7 82     ld   a,($82B7)
1cf8: cb 47        bit  0,a
1cfa: c2 04 1d     jp   nz,$1D04
1cfd: dd 21 aa 80  ld   ix,$80AA
1d01: c3 08 1d     jp   $1D08
1d04: dd 21 f2 80  ld   ix,$80F2
1d08: dd 6e 00     ld   l,(ix+$00)
1d0b: dd 66 01     ld   h,(ix+$01)
1d0e: 2b           dec  hl
1d0f: dd 75 00     ld   (ix+$00),l
1d12: dd 74 01     ld   (ix+$01),h
1d15: 3e 00        ld   a,$00
1d17: 32 3c 82     ld   ($823C),a
1d1a: 7d           ld   a,l
1d1b: b4           or   h
1d1c: c0           ret  nz
1d1d: 3e ff        ld   a,$FF
1d1f: 32 3c 82     ld   ($823C),a
1d22: c9           ret
1d23: cd 1e 36     call $361E
1d26: cd 32 1d     call $1D32
1d29: cd 32 19     call $1932
1d2c: 3e 00        ld   a,$00
1d2e: 32 3c 82     ld   ($823C),a
1d31: c9           ret
1d32: cd 69 1d     call $1D69
1d35: 3a b7 82     ld   a,($82B7)
1d38: cb 47        bit  0,a
1d3a: c2 53 1d     jp   nz,$1D53
1d3d: 3a 3a 81     ld   a,($813A)
1d40: 3c           inc  a
1d41: 32 3a 81     ld   ($813A),a
1d44: fe 10        cp   $10
1d46: 32 8b 82     ld   ($828B),a
1d49: c0           ret  nz
1d4a: 3e 08        ld   a,$08
1d4c: 32 3a 81     ld   ($813A),a
1d4f: 32 8b 82     ld   ($828B),a
1d52: c9           ret
1d53: 3a 3b 81     ld   a,($813B)
1d56: 3c           inc  a
1d57: 32 3b 81     ld   ($813B),a
1d5a: fe 10        cp   $10
1d5c: 32 8b 82     ld   ($828B),a
1d5f: c0           ret  nz
1d60: 3e 08        ld   a,$08
1d62: 32 3b 81     ld   ($813B),a
1d65: 32 8b 82     ld   ($828B),a
1d68: c9           ret
1d69: 3e 09        ld   a,$09
1d6b: d3 33        out  ($33),a
1d6d: cd c7 34     call $34C7
1d70: cd bd 0a     call $0ABD
1d73: 3e 30        ld   a,$30
1d75: d3 70        out  ($70),a
1d77: 3e 13        ld   a,$13
1d79: d3 50        out  ($50),a
1d7b: 3a 8b 82     ld   a,($828B)
1d7e: 6f           ld   l,a
1d7f: 26 00        ld   h,$00
1d81: 29           add  hl,hl
1d82: 11 18 1e     ld   de,$1E18
1d85: 19           add  hl,de
1d86: 5e           ld   e,(hl)
1d87: 23           inc  hl
1d88: 56           ld   d,(hl)
1d89: ed 53 3d 82  ld   ($823D),de
1d8d: 3e 00        ld   a,$00
1d8f: 32 3f 82     ld   ($823F),a
1d92: 11 40 82     ld   de,$8240
1d95: 21 46 1e     ld   hl,$1E46
1d98: cd 06 1e     call $1E06
1d9b: 21 3d 82     ld   hl,$823D
1d9e: cd 06 1e     call $1E06
1da1: 3e 02        ld   a,$02
1da3: 32 41 86     ld   ($8641),a
1da6: 3e 02        ld   a,$02
1da8: 32 42 86     ld   ($8642),a
1dab: fd 21 00 c5  ld   iy,$C500
1daf: 21 40 82     ld   hl,$8240
1db2: cd f8 36     call $36F8
1db5: fd 21 00 c9  ld   iy,$C900
1db9: 21 4f 1e     ld   hl,$1E4F
1dbc: cd f8 36     call $36F8
1dbf: fd 21 00 d0  ld   iy,$D000
1dc3: 3e 26        ld   a,$26
1dc5: d3 50        out  ($50),a
1dc7: 21 38 1e     ld   hl,$1E38
1dca: cd f8 36     call $36F8
1dcd: fd 21 04 d5  ld   iy,$D504
1dd1: 3e 01        ld   a,$01
1dd3: 32 41 86     ld   ($8641),a
1dd6: 3e 04        ld   a,$04
1dd8: 32 42 86     ld   ($8642),a
1ddb: 3e 01        ld   a,$01
1ddd: d3 50        out  ($50),a
1ddf: 3a 8b 82     ld   a,($828B)
1de2: 6f           ld   l,a
1de3: 26 00        ld   h,$00
1de5: 29           add  hl,hl
1de6: 11 5c 1e     ld   de,$1E5C
1de9: 19           add  hl,de
1dea: 5e           ld   e,(hl)
1deb: 23           inc  hl
1dec: 56           ld   d,(hl)
1ded: eb           ex   de,hl
1dee: cd f8 36     call $36F8
1df1: 3e 80        ld   a,$80
1df3: d3 71        out  ($71),a
1df5: cd 4f 0b     call $0B4F
1df8: 3d           dec  a
1df9: c2 f3 1d     jp   nz,$1DF3
1dfc: cd d3 08     call $08D3
1dff: cd bd 0a     call $0ABD
1e02: cd e6 34     call $34E6
1e05: c9           ret
1e06: 7e           ld   a,(hl)
1e07: b7           or   a
1e08: ca 11 1e     jp   z,$1E11
1e0b: 12           ld   (de),a
1e0c: 23           inc  hl
1e0d: 13           inc  de
1e0e: c3 06 1e     jp   $1E06
1e11: 3e 00        ld   a,$00
1e13: 12           ld   (de),a
1e14: c9           ret
1e15: 0d           dec  c
1e16: 0a           ld   a,(bc)
1e17: 00           nop
1e18: 20 31        jr   nz,$1E4B
1e1a: 20 32        jr   nz,$1E4E
1e1c: 20 33        jr   nz,$1E51
1e1e: 20 34        jr   nz,$1E54
1e20: 20 35        jr   nz,$1E57
1e22: 20 36        jr   nz,$1E5A
1e24: 20 37        jr   nz,$1E5D
1e26: 20 38        jr   nz,$1E60
1e28: 20 39        jr   nz,$1E63
1e2a: 31 30 31     ld   sp,$3130
1e2d: 31 31 32     ld   sp,$3231
1e30: 31 33 31     ld   sp,$3133
1e33: 34           inc  (hl)
1e34: 31 35 31     ld   sp,$3135
1e37: 36 20        ld   (hl),$20
1e39: 43           ld   b,e
1e3a: 52           ld   d,d
1e3b: 49           ld   c,c
1e3c: 4d           ld   c,l
1e3d: 45           ld   b,l
1e3e: 20 4c        jr   nz,$1E8C
1e40: 45           ld   b,l
1e41: 56           ld   d,(hl)
1e42: 45           ld   b,l
1e43: 4c           ld   c,h
1e44: 3a 00 20     ld   a,($2000)
1e47: 20 4c        jr   nz,$1E95
1e49: 45           ld   b,l
1e4a: 56           ld   d,(hl)
1e4b: 45           ld   b,l
1e4c: 4c           ld   c,h
1e4d: 20 00        jr   nz,$1E4F
1e4f: 20 43        jr   nz,$1E94
1e51: 4f           ld   c,a
1e52: 4d           ld   c,l
1e53: 50           ld   d,b
1e54: 4c           ld   c,h
1e55: 45           ld   b,l
1e56: 54           ld   d,h
1e57: 45           ld   b,l
1e58: 44           ld   b,h
1e59: 20 21        jr   nz,$1E7C
1e5b: 00           nop
1e5c: 7c           ld   a,h
1e5d: 1e 89        ld   e,$89
1e5f: 1e a0        ld   e,$A0
1e61: 1e ad        ld   e,$AD
1e63: 1e c1        ld   e,$C1
1e65: 1e d1        ld   e,$D1
1e67: 1e df        ld   e,$DF
1e69: 1e f2        ld   e,$F2
1e6b: 1e 02        ld   e,$02
1e6d: 1f           rra
1e6e: 17           rla
1e6f: 1f           rra
1e70: 28 1f        jr   z,$1E91
1e72: 37           scf
1e73: 1f           rra
1e74: 44           ld   b,h
1e75: 1f           rra
1e76: 52           ld   d,d
1e77: 1f           rra
1e78: 5e           ld   e,(hl)
1e79: 1f           rra
1e7a: 69           ld   l,c
1e7b: 1f           rra
1e7c: 20 20        jr   nz,$1E9E
1e7e: 20 4c        jr   nz,$1ECC
1e80: 4f           ld   c,a
1e81: 49           ld   c,c
1e82: 54           ld   d,h
1e83: 45           ld   b,l
1e84: 52           ld   d,d
1e85: 49           ld   c,c
1e86: 4e           ld   c,(hl)
1e87: 47           ld   b,a
1e88: 00           nop
1e89: 20 20        jr   nz,$1EAB
1e8b: 44           ld   b,h
1e8c: 49           ld   c,c
1e8d: 53           ld   d,e
1e8e: 54           ld   d,h
1e8f: 55           ld   d,l
1e90: 52           ld   d,d
1e91: 42           ld   b,d
1e92: 49           ld   c,c
1e93: 4e           ld   c,(hl)
1e94: 47           ld   b,a
1e95: 20 54        jr   nz,$1EEB
1e97: 48           ld   c,b
1e98: 45           ld   b,l
1e99: 20 50        jr   nz,$1EEB
1e9b: 45           ld   b,l
1e9c: 41           ld   b,c
1e9d: 43           ld   b,e
1e9e: 45           ld   b,l
1e9f: 00           nop
1ea0: 20 20        jr   nz,$1EC2
1ea2: 20 4a        jr   nz,$1EEE
1ea4: 4f           ld   c,a
1ea5: 59           ld   e,c
1ea6: 52           ld   d,d
1ea7: 49           ld   c,c
1ea8: 44           ld   b,h
1ea9: 49           ld   c,c
1eaa: 4e           ld   c,(hl)
1eab: 47           ld   b,a
1eac: 00           nop
1ead: 20 20        jr   nz,$1ECF
1eaf: 20 44        jr   nz,$1EF5
1eb1: 49           ld   c,c
1eb2: 53           ld   d,e
1eb3: 50           ld   d,b
1eb4: 4c           ld   c,h
1eb5: 41           ld   b,c
1eb6: 59           ld   e,c
1eb7: 20 4f        jr   nz,$1F08
1eb9: 46           ld   b,(hl)
1eba: 20 53        jr   nz,$1F0F
1ebc: 50           ld   d,b
1ebd: 45           ld   b,l
1ebe: 45           ld   b,l
1ebf: 44           ld   b,h
1ec0: 00           nop
1ec1: 20 20        jr   nz,$1EE3
1ec3: 20 20        jr   nz,$1EE5
1ec5: 50           ld   d,b
1ec6: 45           ld   b,l
1ec7: 54           ld   d,h
1ec8: 54           ld   d,h
1ec9: 59           ld   e,c
1eca: 20 54        jr   nz,$1F20
1ecc: 48           ld   c,b
1ecd: 49           ld   c,c
1ece: 45           ld   b,l
1ecf: 46           ld   b,(hl)
1ed0: 00           nop
1ed1: 20 20        jr   nz,$1EF3
1ed3: 20 20        jr   nz,$1EF5
1ed5: 43           ld   b,e
1ed6: 41           ld   b,c
1ed7: 52           ld   d,d
1ed8: 20 54        jr   nz,$1F2E
1eda: 48           ld   c,b
1edb: 45           ld   b,l
1edc: 46           ld   b,(hl)
1edd: 54           ld   d,h
1ede: 00           nop
1edf: 20 20        jr   nz,$1F01
1ee1: 47           ld   b,a
1ee2: 52           ld   d,d
1ee3: 41           ld   b,c
1ee4: 4e           ld   c,(hl)
1ee5: 44           ld   b,h
1ee6: 20 54        jr   nz,$1F3C
1ee8: 48           ld   c,b
1ee9: 45           ld   b,l
1eea: 46           ld   b,(hl)
1eeb: 54           ld   d,h
1eec: 20 41        jr   nz,$1F2F
1eee: 55           ld   d,l
1eef: 54           ld   d,h
1ef0: 4f           ld   c,a
1ef1: 00           nop
1ef2: 20 20        jr   nz,$1F14
1ef4: 41           ld   b,c
1ef5: 4d           ld   c,l
1ef6: 41           ld   b,c
1ef7: 54           ld   d,h
1ef8: 45           ld   b,l
1ef9: 55           ld   d,l
1efa: 52           ld   d,d
1efb: 20 54        jr   nz,$1F51
1efd: 48           ld   c,b
1efe: 49           ld   c,c
1eff: 45           ld   b,l
1f00: 46           ld   b,(hl)
1f01: 00           nop
1f02: 20 20        jr   nz,$1F24
1f04: 50           ld   d,b
1f05: 52           ld   d,d
1f06: 4f           ld   c,a
1f07: 46           ld   b,(hl)
1f08: 45           ld   b,l
1f09: 53           ld   d,e
1f0a: 53           ld   d,e
1f0b: 49           ld   c,c
1f0c: 4f           ld   c,a
1f0d: 4e           ld   c,(hl)
1f0e: 41           ld   b,c
1f0f: 4c           ld   c,h
1f10: 20 54        jr   nz,$1F66
1f12: 48           ld   c,b
1f13: 49           ld   c,c
1f14: 45           ld   b,l
1f15: 46           ld   b,(hl)
1f16: 00           nop
1f17: 20 20        jr   nz,$1F39
1f19: 48           ld   c,b
1f1a: 49           ld   c,c
1f1b: 47           ld   b,a
1f1c: 48           ld   c,b
1f1d: 57           ld   d,a
1f1e: 41           ld   b,c
1f1f: 59           ld   e,c
1f20: 20 52        jr   nz,$1F74
1f22: 4f           ld   c,a
1f23: 42           ld   b,d
1f24: 42           ld   b,d
1f25: 45           ld   b,l
1f26: 52           ld   d,d
1f27: 00           nop
1f28: 20 20        jr   nz,$1F4A
1f2a: 53           ld   d,e
1f2b: 41           ld   b,c
1f2c: 46           ld   b,(hl)
1f2d: 45           ld   b,l
1f2e: 20 43        jr   nz,$1F73
1f30: 52           ld   d,d
1f31: 41           ld   b,c
1f32: 43           ld   b,e
1f33: 4b           ld   c,e
1f34: 45           ld   b,l
1f35: 52           ld   d,d
1f36: 00           nop
1f37: 20 20        jr   nz,$1F59
1f39: 43           ld   b,e
1f3a: 4f           ld   c,a
1f3b: 4e           ld   c,(hl)
1f3c: 20 41        jr   nz,$1F7F
1f3e: 52           ld   d,d
1f3f: 54           ld   d,h
1f40: 49           ld   c,c
1f41: 53           ld   d,e
1f42: 54           ld   d,h
1f43: 00           nop
1f44: 20 20        jr   nz,$1F66
1f46: 4a           ld   c,d
1f47: 45           ld   b,l
1f48: 57           ld   d,a
1f49: 45           ld   b,l
1f4a: 4c           ld   c,h
1f4b: 20 54        jr   nz,$1FA1
1f4d: 48           ld   c,b
1f4e: 49           ld   c,c
1f4f: 45           ld   b,l
1f50: 46           ld   b,(hl)
1f51: 00           nop
1f52: 20 20        jr   nz,$1F74
1f54: 54           ld   d,h
1f55: 48           ld   c,b
1f56: 45           ld   b,l
1f57: 20 54        jr   nz,$1FAD
1f59: 48           ld   c,b
1f5a: 49           ld   c,c
1f5b: 45           ld   b,l
1f5c: 46           ld   b,(hl)
1f5d: 00           nop
1f5e: 20 20        jr   nz,$1F80
1f60: 54           ld   d,h
1f61: 48           ld   c,b
1f62: 45           ld   b,l
1f63: 20 42        jr   nz,$1FA7
1f65: 4f           ld   c,a
1f66: 53           ld   d,e
1f67: 53           ld   d,e
1f68: 00           nop
1f69: 20 20        jr   nz,$1F8B
1f6b: 50           ld   d,b
1f6c: 55           ld   d,l
1f6d: 42           ld   b,d
1f6e: 4c           ld   c,h
1f6f: 49           ld   c,c
1f70: 43           ld   b,e
1f71: 20 45        jr   nz,$1FB8
1f73: 4e           ld   c,(hl)
1f74: 45           ld   b,l
1f75: 4d           ld   c,l
1f76: 59           ld   e,c
1f77: 20 23        jr   nz,$1F9C
1f79: 31 00 ed     ld   sp,$ED00
1f7c: 5b           ld   e,e
1f7d: a1           and  c
1f7e: 80           add  a,b
1f7f: cd 98 1c     call $1C98
1f82: 47           ld   b,a
1f83: ed 5b a1 80  ld   de,($80A1)
1f87: cd 8b 1f     call $1F8B
1f8a: c9           ret
1f8b: 3e ca        ld   a,$CA
1f8d: 32 08 e0     ld   ($E008),a
1f90: ed 53 02 e0  ld   ($E002),de
1f94: fd 2a 02 e0  ld   iy,($E002)
1f98: 78           ld   a,b
1f99: e6 b0        and  $B0
1f9b: cb 7f        bit  7,a
1f9d: c2 07 20     jp   nz,$2007
1fa0: fe 30        cp   $30
1fa2: ca 04 20     jp   z,$2004
1fa5: fe 20        cp   $20
1fa7: ca da 1f     jp   z,$1FDA
1faa: fe 10        cp   $10
1fac: ca b0 1f     jp   z,$1FB0
1faf: c9           ret
1fb0: cd 9f 1a     call $1A9F
1fb3: 3a b5 82     ld   a,($82B5)
1fb6: b7           or   a
1fb7: c2 d6 1f     jp   nz,$1FD6
1fba: cd c2 35     call $35C2
1fbd: 3a b7 82     ld   a,($82B7)
1fc0: cb 47        bit  0,a
1fc2: c2 cc 1f     jp   nz,$1FCC
1fc5: dd 21 bc 82  ld   ix,$82BC
1fc9: c3 d0 1f     jp   $1FD0
1fcc: dd 21 c5 82  ld   ix,$82C5
1fd0: 11 0a 00     ld   de,$000A
1fd3: cd 49 39     call $3949
1fd6: cd 31 2a     call $2A31
1fd9: c9           ret
1fda: cd 05 1b     call $1B05
1fdd: 3a b5 82     ld   a,($82B5)
1fe0: b7           or   a
1fe1: c2 00 20     jp   nz,$2000
1fe4: 3a b7 82     ld   a,($82B7)
1fe7: cb 47        bit  0,a
1fe9: c2 f3 1f     jp   nz,$1FF3
1fec: dd 21 bc 82  ld   ix,$82BC
1ff0: c3 f7 1f     jp   $1FF7
1ff3: dd 21 c5 82  ld   ix,$82C5
1ff7: 11 64 00     ld   de,$0064
1ffa: cd 49 39     call $3949
1ffd: cd 31 2a     call $2A31
2000: cd cb 2b     call $2BCB
2003: c9           ret
2004: c3 b0 1f     jp   $1FB0
2007: cd 35 1b     call $1B35
200a: c9           ret
200b: 3e 00        ld   a,$00
200d: 32 54 82     ld   ($8254),a
2010: 3e 00        ld   a,$00
2012: 32 c0 e0     ld   ($E0C0),a
2015: 2a 8c e0     ld   hl,($E08C)
2018: 22 55 82     ld   ($8255),hl
201b: 3e 01        ld   a,$01
201d: 32 c0 e0     ld   ($E0C0),a
2020: 3a 8c e0     ld   a,($E08C)
2023: 6f           ld   l,a
2024: 26 00        ld   h,$00
2026: 3a 55 82     ld   a,($8255)
2029: 5f           ld   e,a
202a: 16 00        ld   d,$00
202c: 37           scf
202d: 3f           ccf
202e: ed 52        sbc  hl,de
2030: cb 7c        bit  7,h
2032: c2 f6 20     jp   nz,$20F6
2035: 7d           ld   a,l
2036: fe 02        cp   $02
2038: d2 0c 21     jp   nc,$210C
203b: 3a 8d e0     ld   a,($E08D)
203e: 6f           ld   l,a
203f: 26 00        ld   h,$00
2041: 3a 56 82     ld   a,($8256)
2044: 5f           ld   e,a
2045: 16 00        ld   d,$00
2047: af           xor  a
2048: ed 52        sbc  hl,de
204a: cb 7c        bit  7,h
204c: c2 01 21     jp   nz,$2101
204f: 7d           ld   a,l
2050: fe 02        cp   $02
2052: d2 0c 21     jp   nc,$210C
2055: 3a b5 82     ld   a,($82B5)
2058: b7           or   a
2059: c2 64 20     jp   nz,$2064
205c: 3e 09        ld   a,$09
205e: d3 33        out  ($33),a
2060: 3e 0c        ld   a,$0C
2062: d3 33        out  ($33),a
2064: 3a a8 e0     ld   a,($E0A8)
2067: b7           or   a
2068: c2 82 20     jp   nz,$2082
206b: cd df 16     call $16DF
206e: 2a 8c e0     ld   hl,($E08C)
2071: 22 ff 83     ld   ($83FF),hl
2074: cd 9b 2e     call $2E9B
2077: 3e 0d        ld   a,$0D
2079: d3 33        out  ($33),a
207b: 3e 09        ld   a,$09
207d: d3 33        out  ($33),a
207f: c3 e0 23     jp   $23E0
2082: cd df 16     call $16DF
2085: cd 78 17     call $1778
2088: 2a 8e e0     ld   hl,($E08E)
208b: 22 90 e0     ld   ($E090),hl
208e: 2a 92 e0     ld   hl,($E092)
2091: 22 94 e0     ld   ($E094),hl
2094: 3a 86 e0     ld   a,($E086)
2097: 32 96 e0     ld   ($E096),a
209a: cd d5 16     call $16D5
209d: cd 78 17     call $1778
20a0: 3e 09        ld   a,$09
20a2: 32 8b e0     ld   ($E08B),a
20a5: 3e 00        ld   a,$00
20a7: 32 c0 e0     ld   ($E0C0),a
20aa: 21 00 00     ld   hl,$0000
20ad: 22 87 e0     ld   ($E087),hl
20b0: 21 00 00     ld   hl,$0000
20b3: 22 89 e0     ld   ($E089),hl
20b6: 3e 01        ld   a,$01
20b8: 32 c0 e0     ld   ($E0C0),a
20bb: cd df 16     call $16DF
20be: cd 8a 33     call $338A
20c1: 2a 8c e0     ld   hl,($E08C)
20c4: 22 ff 83     ld   ($83FF),hl
20c7: cd 8e 2f     call $2F8E
20ca: cd 6a 34     call $346A
20cd: cd e6 23     call $23E6
20d0: 3e 01        ld   a,$01
20d2: 32 c0 e0     ld   ($E0C0),a
20d5: fd 7e 02     ld   a,(iy+$02)
20d8: 32 9b e0     ld   ($E09B),a
20db: fd 7e 03     ld   a,(iy+$03)
20de: 32 9c e0     ld   ($E09C),a
20e1: cd 09 24     call $2409
20e4: 3e 0d        ld   a,$0D
20e6: d3 33        out  ($33),a
20e8: 3a b5 82     ld   a,($82B5)
20eb: b7           or   a
20ec: c2 0c 21     jp   nz,$210C
20ef: 3e 08        ld   a,$08
20f1: d3 33        out  ($33),a
20f3: c3 0c 21     jp   $210C
20f6: 7d           ld   a,l
20f7: ed 44        neg
20f9: fe 02        cp   $02
20fb: d2 0c 21     jp   nc,$210C
20fe: c3 3b 20     jp   $203B
2101: 7d           ld   a,l
2102: ed 44        neg
2104: fe 02        cp   $02
2106: d2 0c 21     jp   nc,$210C
2109: c3 55 20     jp   $2055
210c: 3e 02        ld   a,$02
210e: 32 c0 e0     ld   ($E0C0),a
2111: 3a 8c e0     ld   a,($E08C)
2114: 6f           ld   l,a
2115: 26 00        ld   h,$00
2117: 3a 55 82     ld   a,($8255)
211a: 5f           ld   e,a
211b: 16 00        ld   d,$00
211d: 37           scf
211e: 3f           ccf
211f: ed 52        sbc  hl,de
2121: cb 7c        bit  7,h
2123: c2 e7 21     jp   nz,$21E7
2126: 7d           ld   a,l
2127: fe 02        cp   $02
2129: d2 fd 21     jp   nc,$21FD
212c: 3a 8d e0     ld   a,($E08D)
212f: 6f           ld   l,a
2130: 26 00        ld   h,$00
2132: 3a 56 82     ld   a,($8256)
2135: 5f           ld   e,a
2136: 16 00        ld   d,$00
2138: af           xor  a
2139: ed 52        sbc  hl,de
213b: cb 7c        bit  7,h
213d: c2 f2 21     jp   nz,$21F2
2140: 7d           ld   a,l
2141: fe 02        cp   $02
2143: d2 fd 21     jp   nc,$21FD
2146: 3a b5 82     ld   a,($82B5)
2149: b7           or   a
214a: c2 55 21     jp   nz,$2155
214d: 3e 09        ld   a,$09
214f: d3 33        out  ($33),a
2151: 3e 0c        ld   a,$0C
2153: d3 33        out  ($33),a
2155: 3a a8 e0     ld   a,($E0A8)
2158: b7           or   a
2159: c2 73 21     jp   nz,$2173
215c: cd df 16     call $16DF
215f: 2a 8c e0     ld   hl,($E08C)
2162: 22 ff 83     ld   ($83FF),hl
2165: cd 9b 2e     call $2E9B
2168: 3e 0d        ld   a,$0D
216a: d3 33        out  ($33),a
216c: 3e 09        ld   a,$09
216e: d3 33        out  ($33),a
2170: c3 e0 23     jp   $23E0
2173: cd df 16     call $16DF
2176: cd 78 17     call $1778
2179: 2a 8e e0     ld   hl,($E08E)
217c: 22 90 e0     ld   ($E090),hl
217f: 2a 92 e0     ld   hl,($E092)
2182: 22 94 e0     ld   ($E094),hl
2185: 3a 86 e0     ld   a,($E086)
2188: 32 96 e0     ld   ($E096),a
218b: cd d5 16     call $16D5
218e: cd 78 17     call $1778
2191: 3e 09        ld   a,$09
2193: 32 8b e0     ld   ($E08B),a
2196: 3e 00        ld   a,$00
2198: 32 c0 e0     ld   ($E0C0),a
219b: 21 00 00     ld   hl,$0000
219e: 22 87 e0     ld   ($E087),hl
21a1: 21 00 00     ld   hl,$0000
21a4: 22 89 e0     ld   ($E089),hl
21a7: 3e 02        ld   a,$02
21a9: 32 c0 e0     ld   ($E0C0),a
21ac: cd df 16     call $16DF
21af: cd 8a 33     call $338A
21b2: 2a 8c e0     ld   hl,($E08C)
21b5: 22 ff 83     ld   ($83FF),hl
21b8: cd 8e 2f     call $2F8E
21bb: cd 6a 34     call $346A
21be: cd e6 23     call $23E6
21c1: 3e 02        ld   a,$02
21c3: 32 c0 e0     ld   ($E0C0),a
21c6: fd 7e 04     ld   a,(iy+$04)
21c9: 32 9b e0     ld   ($E09B),a
21cc: fd 7e 05     ld   a,(iy+$05)
21cf: 32 9c e0     ld   ($E09C),a
21d2: cd 09 24     call $2409
21d5: 3e 0d        ld   a,$0D
21d7: d3 33        out  ($33),a
21d9: 3a b5 82     ld   a,($82B5)
21dc: b7           or   a
21dd: c2 fd 21     jp   nz,$21FD
21e0: 3e 08        ld   a,$08
21e2: d3 33        out  ($33),a
21e4: c3 fd 21     jp   $21FD
21e7: 7d           ld   a,l
21e8: ed 44        neg
21ea: fe 02        cp   $02
21ec: d2 fd 21     jp   nc,$21FD
21ef: c3 2c 21     jp   $212C
21f2: 7d           ld   a,l
21f3: ed 44        neg
21f5: fe 02        cp   $02
21f7: d2 fd 21     jp   nc,$21FD
21fa: c3 46 21     jp   $2146
21fd: 3e 03        ld   a,$03
21ff: 32 c0 e0     ld   ($E0C0),a
2202: 3a 8c e0     ld   a,($E08C)
2205: 6f           ld   l,a
2206: 26 00        ld   h,$00
2208: 3a 55 82     ld   a,($8255)
220b: 5f           ld   e,a
220c: 16 00        ld   d,$00
220e: 37           scf
220f: 3f           ccf
2210: ed 52        sbc  hl,de
2212: cb 7c        bit  7,h
2214: c2 d8 22     jp   nz,$22D8
2217: 7d           ld   a,l
2218: fe 02        cp   $02
221a: d2 ee 22     jp   nc,$22EE
221d: 3a 8d e0     ld   a,($E08D)
2220: 6f           ld   l,a
2221: 26 00        ld   h,$00
2223: 3a 56 82     ld   a,($8256)
2226: 5f           ld   e,a
2227: 16 00        ld   d,$00
2229: af           xor  a
222a: ed 52        sbc  hl,de
222c: cb 7c        bit  7,h
222e: c2 e3 22     jp   nz,$22E3
2231: 7d           ld   a,l
2232: fe 02        cp   $02
2234: d2 ee 22     jp   nc,$22EE
2237: 3a b5 82     ld   a,($82B5)
223a: b7           or   a
223b: c2 46 22     jp   nz,$2246
223e: 3e 09        ld   a,$09
2240: d3 33        out  ($33),a
2242: 3e 0c        ld   a,$0C
2244: d3 33        out  ($33),a
2246: 3a a8 e0     ld   a,($E0A8)
2249: b7           or   a
224a: c2 64 22     jp   nz,$2264
224d: cd df 16     call $16DF
2250: 2a 8c e0     ld   hl,($E08C)
2253: 22 ff 83     ld   ($83FF),hl
2256: cd 9b 2e     call $2E9B
2259: 3e 0d        ld   a,$0D
225b: d3 33        out  ($33),a
225d: 3e 09        ld   a,$09
225f: d3 33        out  ($33),a
2261: c3 e0 23     jp   $23E0
2264: cd df 16     call $16DF
2267: cd 78 17     call $1778
226a: 2a 8e e0     ld   hl,($E08E)
226d: 22 90 e0     ld   ($E090),hl
2270: 2a 92 e0     ld   hl,($E092)
2273: 22 94 e0     ld   ($E094),hl
2276: 3a 86 e0     ld   a,($E086)
2279: 32 96 e0     ld   ($E096),a
227c: cd d5 16     call $16D5
227f: cd 78 17     call $1778
2282: 3e 09        ld   a,$09
2284: 32 8b e0     ld   ($E08B),a
2287: 3e 00        ld   a,$00
2289: 32 c0 e0     ld   ($E0C0),a
228c: 21 00 00     ld   hl,$0000
228f: 22 87 e0     ld   ($E087),hl
2292: 21 00 00     ld   hl,$0000
2295: 22 89 e0     ld   ($E089),hl
2298: 3e 03        ld   a,$03
229a: 32 c0 e0     ld   ($E0C0),a
229d: cd df 16     call $16DF
22a0: cd 8a 33     call $338A
22a3: 2a 8c e0     ld   hl,($E08C)
22a6: 22 ff 83     ld   ($83FF),hl
22a9: cd 8e 2f     call $2F8E
22ac: cd 6a 34     call $346A
22af: cd e6 23     call $23E6
22b2: 3e 03        ld   a,$03
22b4: 32 c0 e0     ld   ($E0C0),a
22b7: fd 7e 06     ld   a,(iy+$06)
22ba: 32 9b e0     ld   ($E09B),a
22bd: fd 7e 07     ld   a,(iy+$07)
22c0: 32 9c e0     ld   ($E09C),a
22c3: cd 09 24     call $2409
22c6: 3e 0d        ld   a,$0D
22c8: d3 33        out  ($33),a
22ca: 3a b5 82     ld   a,($82B5)
22cd: b7           or   a
22ce: c2 ee 22     jp   nz,$22EE
22d1: 3e 08        ld   a,$08
22d3: d3 33        out  ($33),a
22d5: c3 ee 22     jp   $22EE
22d8: 7d           ld   a,l
22d9: ed 44        neg
22db: fe 02        cp   $02
22dd: d2 ee 22     jp   nc,$22EE
22e0: c3 1d 22     jp   $221D
22e3: 7d           ld   a,l
22e4: ed 44        neg
22e6: fe 02        cp   $02
22e8: d2 ee 22     jp   nc,$22EE
22eb: c3 37 22     jp   $2237
22ee: 3e 04        ld   a,$04
22f0: 32 c0 e0     ld   ($E0C0),a
22f3: 3a 8c e0     ld   a,($E08C)
22f6: 6f           ld   l,a
22f7: 26 00        ld   h,$00
22f9: 3a 55 82     ld   a,($8255)
22fc: 5f           ld   e,a
22fd: 16 00        ld   d,$00
22ff: 37           scf
2300: 3f           ccf
2301: ed 52        sbc  hl,de
2303: cb 7c        bit  7,h
2305: c2 c9 23     jp   nz,$23C9
2308: 7d           ld   a,l
2309: fe 02        cp   $02
230b: d2 df 23     jp   nc,$23DF
230e: 3a 8d e0     ld   a,($E08D)
2311: 6f           ld   l,a
2312: 26 00        ld   h,$00
2314: 3a 56 82     ld   a,($8256)
2317: 5f           ld   e,a
2318: 16 00        ld   d,$00
231a: af           xor  a
231b: ed 52        sbc  hl,de
231d: cb 7c        bit  7,h
231f: c2 d4 23     jp   nz,$23D4
2322: 7d           ld   a,l
2323: fe 02        cp   $02
2325: d2 df 23     jp   nc,$23DF
2328: 3a b5 82     ld   a,($82B5)
232b: b7           or   a
232c: c2 37 23     jp   nz,$2337
232f: 3e 09        ld   a,$09
2331: d3 33        out  ($33),a
2333: 3e 0c        ld   a,$0C
2335: d3 33        out  ($33),a
2337: 3a a8 e0     ld   a,($E0A8)
233a: b7           or   a
233b: c2 55 23     jp   nz,$2355
233e: cd df 16     call $16DF
2341: 2a 8c e0     ld   hl,($E08C)
2344: 22 ff 83     ld   ($83FF),hl
2347: cd 9b 2e     call $2E9B
234a: 3e 0d        ld   a,$0D
234c: d3 33        out  ($33),a
234e: 3e 09        ld   a,$09
2350: d3 33        out  ($33),a
2352: c3 e0 23     jp   $23E0
2355: cd df 16     call $16DF
2358: cd 78 17     call $1778
235b: 2a 8e e0     ld   hl,($E08E)
235e: 22 90 e0     ld   ($E090),hl
2361: 2a 92 e0     ld   hl,($E092)
2364: 22 94 e0     ld   ($E094),hl
2367: 3a 86 e0     ld   a,($E086)
236a: 32 96 e0     ld   ($E096),a
236d: cd d5 16     call $16D5
2370: cd 78 17     call $1778
2373: 3e 09        ld   a,$09
2375: 32 8b e0     ld   ($E08B),a
2378: 3e 00        ld   a,$00
237a: 32 c0 e0     ld   ($E0C0),a
237d: 21 00 00     ld   hl,$0000
2380: 22 87 e0     ld   ($E087),hl
2383: 21 00 00     ld   hl,$0000
2386: 22 89 e0     ld   ($E089),hl
2389: 3e 04        ld   a,$04
238b: 32 c0 e0     ld   ($E0C0),a
238e: cd df 16     call $16DF
2391: cd 8a 33     call $338A
2394: 2a 8c e0     ld   hl,($E08C)
2397: 22 ff 83     ld   ($83FF),hl
239a: cd 8e 2f     call $2F8E
239d: cd 6a 34     call $346A
23a0: cd e6 23     call $23E6
23a3: 3e 04        ld   a,$04
23a5: 32 c0 e0     ld   ($E0C0),a
23a8: fd 7e 08     ld   a,(iy+$08)
23ab: 32 9b e0     ld   ($E09B),a
23ae: fd 7e 09     ld   a,(iy+$09)
23b1: 32 9c e0     ld   ($E09C),a
23b4: cd 09 24     call $2409
23b7: 3e 0d        ld   a,$0D
23b9: d3 33        out  ($33),a
23bb: 3a b5 82     ld   a,($82B5)
23be: b7           or   a
23bf: c2 df 23     jp   nz,$23DF
23c2: 3e 08        ld   a,$08
23c4: d3 33        out  ($33),a
23c6: c3 df 23     jp   $23DF
23c9: 7d           ld   a,l
23ca: ed 44        neg
23cc: fe 02        cp   $02
23ce: d2 df 23     jp   nc,$23DF
23d1: c3 0e 23     jp   $230E
23d4: 7d           ld   a,l
23d5: ed 44        neg
23d7: fe 02        cp   $02
23d9: d2 df 23     jp   nc,$23DF
23dc: c3 28 23     jp   $2328
23df: c9           ret
23e0: 3e ff        ld   a,$FF
23e2: 32 54 82     ld   ($8254),a
23e5: c9           ret
23e6: 3a 8c 82     ld   a,($828C)
23e9: 3c           inc  a
23ea: 32 8c 82     ld   ($828C),a
23ed: fe 04        cp   $04
23ef: cc f6 23     call z,$23F6
23f2: cd ba 2d     call $2DBA
23f5: c9           ret
23f6: 3e ff        ld   a,$FF
23f8: 32 00 80     ld   ($8000),a
23fb: 3e 00        ld   a,$00
23fd: 32 8d 82     ld   ($828D),a
2400: 3e 00        ld   a,$00
2402: 32 8c 82     ld   ($828C),a
2405: cd 1e 36     call $361E
2408: c9           ret
2409: 3e 00        ld   a,$00
240b: 32 a8 e0     ld   ($E0A8),a
240e: 3e 00        ld   a,$00
2410: 32 a9 e0     ld   ($E0A9),a
2413: 3e 00        ld   a,$00
2415: 32 86 e0     ld   ($E086),a
2418: 3e 00        ld   a,$00
241a: 32 96 e0     ld   ($E096),a
241d: 21 00 00     ld   hl,$0000
2420: 22 a6 e0     ld   ($E0A6),hl
2423: 21 00 00     ld   hl,$0000
2426: 22 57 82     ld   ($8257),hl
2429: 2a 64 82     ld   hl,($8264)
242c: 22 59 82     ld   ($8259),hl
242f: 2a 64 82     ld   hl,($8264)
2432: cd 74 24     call $2474
2435: 2a 66 82     ld   hl,($8266)
2438: cd 74 24     call $2474
243b: 2a 68 82     ld   hl,($8268)
243e: cd 74 24     call $2474
2441: 2a 6a 82     ld   hl,($826A)
2444: cd 74 24     call $2474
2447: 2a 59 82     ld   hl,($8259)
244a: 22 8c e0     ld   ($E08C),hl
244d: 2a 8c e0     ld   hl,($E08C)
2450: 22 8e e0     ld   ($E08E),hl
2453: 3a 8c e0     ld   a,($E08C)
2456: 32 81 e0     ld   ($E081),a
2459: 3a 8d e0     ld   a,($E08D)
245c: 32 83 e0     ld   ($E083),a
245f: 2a 8e e0     ld   hl,($E08E)
2462: 22 90 e0     ld   ($E090),hl
2465: 21 00 00     ld   hl,$0000
2468: 22 87 e0     ld   ($E087),hl
246b: 22 89 e0     ld   ($E089),hl
246e: 3e 09        ld   a,$09
2470: 32 8b e0     ld   ($E08B),a
2473: c9           ret
2474: e5           push hl
2475: 3a 8c e0     ld   a,($E08C)
2478: 5f           ld   e,a
2479: 16 00        ld   d,$00
247b: 26 00        ld   h,$00
247d: af           xor  a
247e: ed 52        sbc  hl,de
2480: cb 7c        bit  7,h
2482: c4 b2 24     call nz,$24B2
2485: 4d           ld   c,l
2486: e1           pop  hl
2487: e5           push hl
2488: 3a 8d e0     ld   a,($E08D)
248b: 5f           ld   e,a
248c: 16 00        ld   d,$00
248e: 6c           ld   l,h
248f: 26 00        ld   h,$00
2491: af           xor  a
2492: ed 52        sbc  hl,de
2494: cb 7c        bit  7,h
2496: c4 b2 24     call nz,$24B2
2499: 45           ld   b,l
249a: 21 00 00     ld   hl,$0000
249d: 11 00 00     ld   de,$0000
24a0: 58           ld   e,b
24a1: 19           add  hl,de
24a2: 59           ld   e,c
24a3: 19           add  hl,de
24a4: eb           ex   de,hl
24a5: 2a 57 82     ld   hl,($8257)
24a8: af           xor  a
24a9: ed 52        sbc  hl,de
24ab: cb 7c        bit  7,h
24ad: c2 b7 24     jp   nz,$24B7
24b0: e1           pop  hl
24b1: c9           ret
24b2: 7d           ld   a,l
24b3: ed 44        neg
24b5: 6f           ld   l,a
24b6: c9           ret
24b7: ed 53 57 82  ld   ($8257),de
24bb: e1           pop  hl
24bc: 22 59 82     ld   ($8259),hl
24bf: c9           ret
24c0: 3a 8d 82     ld   a,($828D)
24c3: b7           or   a
24c4: c2 cf 24     jp   nz,$24CF
24c7: 3e 3f        ld   a,$3F
24c9: 32 61 82     ld   ($8261),a
24cc: c3 d4 24     jp   $24D4
24cf: 3e 00        ld   a,$00
24d1: 32 61 82     ld   ($8261),a
24d4: 2a 5e 82     ld   hl,($825E)
24d7: cb 3c        srl  h
24d9: cb 3c        srl  h
24db: cb 3c        srl  h
24dd: cb 3d        srl  l
24df: cb 3d        srl  l
24e1: cb 3d        srl  l
24e3: 22 5e 82     ld   ($825E),hl
24e6: ed 5b 5c 82  ld   de,($825C)
24ea: cd 98 1c     call $1C98
24ed: 32 60 82     ld   ($8260),a
24f0: 3a 5b 82     ld   a,($825B)
24f3: 47           ld   b,a
24f4: e6 03        and  $03
24f6: c2 ff 24     jp   nz,$24FF
24f9: 78           ld   a,b
24fa: ee 0c        xor  $0C
24fc: c3 01 25     jp   $2501
24ff: ee 03        xor  $03
2501: 32 63 82     ld   ($8263),a
2504: 2f           cpl
2505: 47           ld   b,a
2506: 3a 60 82     ld   a,($8260)
2509: cb 77        bit  6,a
250b: c8           ret  z
250c: e6 0f        and  $0F
250e: a0           and  b
250f: ca cc 25     jp   z,$25CC
2512: ed 4b 5c 82  ld   bc,($825C)
2516: cb 38        srl  b
2518: cb 38        srl  b
251a: cb 38        srl  b
251c: cb 39        srl  c
251e: cb 39        srl  c
2520: cb 39        srl  c
2522: cb 4f        bit  1,a
2524: c4 37 25     call nz,$2537
2527: cb 47        bit  0,a
2529: c4 5d 25     call nz,$255D
252c: cb 57        bit  2,a
252e: c4 a6 25     call nz,$25A6
2531: cb 5f        bit  3,a
2533: c4 83 25     call nz,$2583
2536: c9           ret
2537: f5           push af
2538: c5           push bc
2539: e5           push hl
253a: 11 e0 ff     ld   de,$FFE0
253d: 19           add  hl,de
253e: 05           dec  b
253f: ca 47 25     jp   z,$2547
2542: cb 76        bit  6,(hl)
2544: ca 3d 25     jp   z,$253D
2547: cd d3 25     call $25D3
254a: f2 51 25     jp   p,$2551
254d: e1           pop  hl
254e: c1           pop  bc
254f: f1           pop  af
2550: c9           ret
2551: 78           ld   a,b
2552: 32 61 82     ld   ($8261),a
2555: 3e 02        ld   a,$02
2557: 32 5b 82     ld   ($825B),a
255a: c3 4d 25     jp   $254D
255d: f5           push af
255e: c5           push bc
255f: e5           push hl
2560: 11 20 00     ld   de,$0020
2563: 19           add  hl,de
2564: 04           inc  b
2565: ca 6d 25     jp   z,$256D
2568: cb 76        bit  6,(hl)
256a: ca 63 25     jp   z,$2563
256d: cd d3 25     call $25D3
2570: f2 77 25     jp   p,$2577
2573: e1           pop  hl
2574: c1           pop  bc
2575: f1           pop  af
2576: c9           ret
2577: 78           ld   a,b
2578: 32 61 82     ld   ($8261),a
257b: 3e 01        ld   a,$01
257d: 32 5b 82     ld   ($825B),a
2580: c3 73 25     jp   $2573
2583: f5           push af
2584: c5           push bc
2585: e5           push hl
2586: 23           inc  hl
2587: 0c           inc  c
2588: ca 90 25     jp   z,$2590
258b: cb 76        bit  6,(hl)
258d: ca 86 25     jp   z,$2586
2590: cd d3 25     call $25D3
2593: f2 9a 25     jp   p,$259A
2596: e1           pop  hl
2597: c1           pop  bc
2598: f1           pop  af
2599: c9           ret
259a: 78           ld   a,b
259b: 32 61 82     ld   ($8261),a
259e: 3e 08        ld   a,$08
25a0: 32 5b 82     ld   ($825B),a
25a3: c3 96 25     jp   $2596
25a6: f5           push af
25a7: c5           push bc
25a8: e5           push hl
25a9: 2b           dec  hl
25aa: 0d           dec  c
25ab: ca b3 25     jp   z,$25B3
25ae: cb 76        bit  6,(hl)
25b0: ca a9 25     jp   z,$25A9
25b3: cd d3 25     call $25D3
25b6: f2 bd 25     jp   p,$25BD
25b9: e1           pop  hl
25ba: c1           pop  bc
25bb: f1           pop  af
25bc: c9           ret
25bd: 78           ld   a,b
25be: 32 61 82     ld   ($8261),a
25c1: 3e 04        ld   a,$04
25c3: 32 5b 82     ld   ($825B),a
25c6: c3 b9 25     jp   $25B9
25c9: ed 44        neg
25cb: c9           ret
25cc: 3a 63 82     ld   a,($8263)
25cf: 32 5b 82     ld   ($825B),a
25d2: c9           ret
25d3: 3a 8d 82     ld   a,($828D)
25d6: b7           or   a
25d7: c2 ef 25     jp   nz,$25EF
25da: 2a 5e 82     ld   hl,($825E)
25dd: 7c           ld   a,h
25de: 90           sub  b
25df: fc c9 25     call m,$25C9
25e2: 67           ld   h,a
25e3: 7d           ld   a,l
25e4: 91           sub  c
25e5: fc c9 25     call m,$25C9
25e8: 84           add  a,h
25e9: 47           ld   b,a
25ea: 3a 61 82     ld   a,($8261)
25ed: 90           sub  b
25ee: c9           ret
25ef: 2a 5e 82     ld   hl,($825E)
25f2: 7c           ld   a,h
25f3: 90           sub  b
25f4: fc c9 25     call m,$25C9
25f7: 67           ld   h,a
25f8: 7d           ld   a,l
25f9: 91           sub  c
25fa: fc c9 25     call m,$25C9
25fd: 84           add  a,h
25fe: 47           ld   b,a
25ff: 3a 61 82     ld   a,($8261)
2602: 4f           ld   c,a
2603: 78           ld   a,b
2604: 91           sub  c
2605: c9           ret
2606: cd 0b 27     call $270B
2609: cd 3c 2e     call $2E3C
260c: cd 66 26     call $2666
260f: cd 7a 26     call $267A
2612: cd 30 27     call $2730
2615: 3e 01        ld   a,$01
2617: 32 71 82     ld   ($8271),a
261a: c9           ret
261b: cd 7a 26     call $267A
261e: 2a 6c 82     ld   hl,($826C)
2621: 7d           ld   a,l
2622: b4           or   h
2623: c0           ret  nz
2624: 3a b5 82     ld   a,($82B5)
2627: b7           or   a
2628: ca 4b 26     jp   z,$264B
262b: 3e 00        ld   a,$00
262d: 32 c0 e0     ld   ($E0C0),a
2630: 3a 71 82     ld   a,($8271)
2633: 6f           ld   l,a
2634: 26 00        ld   h,$00
2636: 29           add  hl,hl
2637: 11 64 82     ld   de,$8264
263a: 19           add  hl,de
263b: 5e           ld   e,(hl)
263c: 23           inc  hl
263d: 56           ld   d,(hl)
263e: ed 53 a4 e0  ld   ($E0A4),de
2642: 3a 71 82     ld   a,($8271)
2645: 3c           inc  a
2646: e6 03        and  $03
2648: 32 71 82     ld   ($8271),a
264b: 3a 6f 82     ld   a,($826F)
264e: b7           or   a
264f: c2 66 26     jp   nz,$2666
2652: 3e ff        ld   a,$FF
2654: 32 6f 82     ld   ($826F),a
2657: 2a 8e 82     ld   hl,($828E)
265a: 22 6c 82     ld   ($826C),hl
265d: 3e 0f        ld   a,$0F
265f: 32 6e 82     ld   ($826E),a
2662: cd 7a 26     call $267A
2665: c9           ret
2666: 3e 00        ld   a,$00
2668: 32 6f 82     ld   ($826F),a
266b: 2a 90 82     ld   hl,($8290)
266e: 22 6c 82     ld   ($826C),hl
2671: 3e 00        ld   a,$00
2673: 32 6e 82     ld   ($826E),a
2676: cd 7a 26     call $267A
2679: c9           ret
267a: 3a 6e 82     ld   a,($826E)
267d: 47           ld   b,a
267e: cb 40        bit  0,b
2680: c2 91 26     jp   nz,$2691
2683: 3e 01        ld   a,$01
2685: 32 c0 e0     ld   ($E0C0),a
2688: 2a 64 82     ld   hl,($8264)
268b: 22 a4 e0     ld   ($E0A4),hl
268e: c3 a1 26     jp   $26A1
2691: 3e 00        ld   a,$00
2693: 32 c0 e0     ld   ($E0C0),a
2696: 2a 8c e0     ld   hl,($E08C)
2699: 3e 01        ld   a,$01
269b: 32 c0 e0     ld   ($E0C0),a
269e: 22 a4 e0     ld   ($E0A4),hl
26a1: cb 48        bit  1,b
26a3: c2 b4 26     jp   nz,$26B4
26a6: 3e 02        ld   a,$02
26a8: 32 c0 e0     ld   ($E0C0),a
26ab: 2a 66 82     ld   hl,($8266)
26ae: 22 a4 e0     ld   ($E0A4),hl
26b1: c3 c4 26     jp   $26C4
26b4: 3e 00        ld   a,$00
26b6: 32 c0 e0     ld   ($E0C0),a
26b9: 2a 8c e0     ld   hl,($E08C)
26bc: 3e 02        ld   a,$02
26be: 32 c0 e0     ld   ($E0C0),a
26c1: 22 a4 e0     ld   ($E0A4),hl
26c4: cb 50        bit  2,b
26c6: c2 d7 26     jp   nz,$26D7
26c9: 3e 03        ld   a,$03
26cb: 32 c0 e0     ld   ($E0C0),a
26ce: 2a 68 82     ld   hl,($8268)
26d1: 22 a4 e0     ld   ($E0A4),hl
26d4: c3 e7 26     jp   $26E7
26d7: 3e 00        ld   a,$00
26d9: 32 c0 e0     ld   ($E0C0),a
26dc: 2a 8c e0     ld   hl,($E08C)
26df: 3e 03        ld   a,$03
26e1: 32 c0 e0     ld   ($E0C0),a
26e4: 22 a4 e0     ld   ($E0A4),hl
26e7: cb 58        bit  3,b
26e9: c2 fa 26     jp   nz,$26FA
26ec: 3e 04        ld   a,$04
26ee: 32 c0 e0     ld   ($E0C0),a
26f1: 2a 6a 82     ld   hl,($826A)
26f4: 22 a4 e0     ld   ($E0A4),hl
26f7: c3 0a 27     jp   $270A
26fa: 3e 00        ld   a,$00
26fc: 32 c0 e0     ld   ($E0C0),a
26ff: 2a 8c e0     ld   hl,($E08C)
2702: 3e 04        ld   a,$04
2704: 32 c0 e0     ld   ($E0C0),a
2707: 22 a4 e0     ld   ($E0A4),hl
270a: c9           ret
270b: 3a b7 82     ld   a,($82B7)
270e: cb 47        bit  0,a
2710: c2 19 27     jp   nz,$2719
2713: 21 d2 80     ld   hl,$80D2
2716: c3 1c 27     jp   $271C
2719: 21 1a 81     ld   hl,$811A
271c: 11 64 82     ld   de,$8264
271f: 01 08 00     ld   bc,$0008
2722: ed b0        ldir
2724: c9           ret
2725: 2a 6c 82     ld   hl,($826C)
2728: 7c           ld   a,h
2729: b5           or   l
272a: c8           ret  z
272b: 2b           dec  hl
272c: 22 6c 82     ld   ($826C),hl
272f: c9           ret
2730: 3e 01        ld   a,$01
2732: 32 c0 e0     ld   ($E0C0),a
2735: 2a 64 82     ld   hl,($8264)
2738: 7d           ld   a,l
2739: 32 81 e0     ld   ($E081),a
273c: 32 8c e0     ld   ($E08C),a
273f: 7c           ld   a,h
2740: 32 83 e0     ld   ($E083),a
2743: 32 8d e0     ld   ($E08D),a
2746: af           xor  a
2747: 32 80 e0     ld   ($E080),a
274a: 32 82 e0     ld   ($E082),a
274d: 21 00 00     ld   hl,$0000
2750: 22 87 e0     ld   ($E087),hl
2753: 21 00 00     ld   hl,$0000
2756: 22 89 e0     ld   ($E089),hl
2759: 3e 02        ld   a,$02
275b: 32 c0 e0     ld   ($E0C0),a
275e: 2a 66 82     ld   hl,($8266)
2761: 7d           ld   a,l
2762: 32 81 e0     ld   ($E081),a
2765: 32 8c e0     ld   ($E08C),a
2768: 7c           ld   a,h
2769: 32 83 e0     ld   ($E083),a
276c: 32 8d e0     ld   ($E08D),a
276f: af           xor  a
2770: 32 80 e0     ld   ($E080),a
2773: 32 82 e0     ld   ($E082),a
2776: 21 00 00     ld   hl,$0000
2779: 22 87 e0     ld   ($E087),hl
277c: 21 00 00     ld   hl,$0000
277f: 22 89 e0     ld   ($E089),hl
2782: 3e 03        ld   a,$03
2784: 32 c0 e0     ld   ($E0C0),a
2787: 2a 68 82     ld   hl,($8268)
278a: 7d           ld   a,l
278b: 32 81 e0     ld   ($E081),a
278e: 32 8c e0     ld   ($E08C),a
2791: 7c           ld   a,h
2792: 32 83 e0     ld   ($E083),a
2795: 32 8d e0     ld   ($E08D),a
2798: af           xor  a
2799: 32 80 e0     ld   ($E080),a
279c: 32 82 e0     ld   ($E082),a
279f: 21 00 00     ld   hl,$0000
27a2: 22 87 e0     ld   ($E087),hl
27a5: 21 00 00     ld   hl,$0000
27a8: 22 89 e0     ld   ($E089),hl
27ab: 3e 04        ld   a,$04
27ad: 32 c0 e0     ld   ($E0C0),a
27b0: 2a 6a 82     ld   hl,($826A)
27b3: 7d           ld   a,l
27b4: 32 81 e0     ld   ($E081),a
27b7: 32 8c e0     ld   ($E08C),a
27ba: 7c           ld   a,h
27bb: 32 83 e0     ld   ($E083),a
27be: 32 8d e0     ld   ($E08D),a
27c1: af           xor  a
27c2: 32 80 e0     ld   ($E080),a
27c5: 32 82 e0     ld   ($E082),a
27c8: 21 00 00     ld   hl,$0000
27cb: 22 87 e0     ld   ($E087),hl
27ce: 21 00 00     ld   hl,$0000
27d1: 22 89 e0     ld   ($E089),hl
27d4: c9           ret
27d5: cd bd 0a     call $0ABD
27d8: cd d3 08     call $08D3
27db: cd 37 08     call $0837
27de: f3           di
27df: 3a 93 82     ld   a,($8293)
27e2: 32 80 82     ld   ($8280),a
27e5: fb           ei
27e6: b7           or   a
27e7: c8           ret  z
27e8: fd 21 00 c6  ld   iy,$C600
27ec: 3e 0c        ld   a,$0C
27ee: d3 70        out  ($70),a
27f0: 3e 27        ld   a,$27
27f2: d3 50        out  ($50),a
27f4: 3a 93 82     ld   a,($8293)
27f7: fe 01        cp   $01
27f9: ca 2c 28     jp   z,$282C
27fc: fe 02        cp   $02
27fe: ca 50 28     jp   z,$2850
2801: fe 03        cp   $03
2803: ca 50 28     jp   z,$2850
2806: 21 4e 29     ld   hl,$294E
2809: cd 84 0b     call $0B84
280c: 21 14 29     ld   hl,$2914
280f: cd 84 0b     call $0B84
2812: 21 e8 28     ld   hl,$28E8
2815: cd 84 0b     call $0B84
2818: 21 31 29     ld   hl,$2931
281b: cd 84 0b     call $0B84
281e: cd 7e 28     call $287E
2821: 3e 06        ld   a,$06
2823: d3 33        out  ($33),a
2825: 3e 04        ld   a,$04
2827: d3 33        out  ($33),a
2829: c3 b9 28     jp   $28B9
282c: 21 ca 28     ld   hl,$28CA
282f: cd 84 0b     call $0B84
2832: 21 fe 28     ld   hl,$28FE
2835: cd 84 0b     call $0B84
2838: 21 14 29     ld   hl,$2914
283b: cd 84 0b     call $0B84
283e: 21 e8 28     ld   hl,$28E8
2841: cd 84 0b     call $0B84
2844: 21 31 29     ld   hl,$2931
2847: cd 84 0b     call $0B84
284a: cd 7e 28     call $287E
284d: c3 b9 28     jp   $28B9
2850: 21 4e 29     ld   hl,$294E
2853: cd 84 0b     call $0B84
2856: 21 14 29     ld   hl,$2914
2859: cd 84 0b     call $0B84
285c: 21 e8 28     ld   hl,$28E8
285f: cd 84 0b     call $0B84
2862: 21 ca 28     ld   hl,$28CA
2865: cd 84 0b     call $0B84
2868: 21 fe 28     ld   hl,$28FE
286b: cd 84 0b     call $0B84
286e: 21 31 29     ld   hl,$2931
2871: cd 84 0b     call $0B84
2874: cd 7e 28     call $287E
2877: 3e 04        ld   a,$04
2879: d3 33        out  ($33),a
287b: c3 b9 28     jp   $28B9
287e: fd 21 00 d8  ld   iy,$D800
2882: 21 67 29     ld   hl,$2967
2885: cd 84 0b     call $0B84
2888: 3a 93 82     ld   a,($8293)
288b: 1f           rra
288c: e6 7f        and  $7F
288e: 5f           ld   e,a
288f: 16 00        ld   d,$00
2891: 21 81 82     ld   hl,$8281
2894: cd 7e 0a     call $0A7E
2897: 21 82 82     ld   hl,$8282
289a: 7e           ld   a,(hl)
289b: fe 30        cp   $30
289d: ca a6 28     jp   z,$28A6
28a0: cd 84 0b     call $0B84
28a3: c3 aa 28     jp   $28AA
28a6: 23           inc  hl
28a7: c3 9a 28     jp   $289A
28aa: 3a 93 82     ld   a,($8293)
28ad: cb 47        bit  0,a
28af: ca b8 28     jp   z,$28B8
28b2: 21 75 29     ld   hl,$2975
28b5: cd 84 0b     call $0B84
28b8: c9           ret
28b9: 3a 93 82     ld   a,($8293)
28bc: 47           ld   b,a
28bd: 3a 80 82     ld   a,($8280)
28c0: 90           sub  b
28c1: c2 d5 27     jp   nz,$27D5
28c4: cd 4f 0b     call $0B4F
28c7: c3 b9 28     jp   $28B9
28ca: 20 20        jr   nz,$28EC
28cc: 20 20        jr   nz,$28EE
28ce: 20 20        jr   nz,$28F0
28d0: 20 20        jr   nz,$28F2
28d2: 49           ld   c,c
28d3: 4e           ld   c,(hl)
28d4: 53           ld   d,e
28d5: 45           ld   b,l
28d6: 52           ld   d,d
28d7: 54           ld   d,h
28d8: 20 4d        jr   nz,$2927
28da: 4f           ld   c,a
28db: 52           ld   d,d
28dc: 45           ld   b,l
28dd: 20 43        jr   nz,$2922
28df: 4f           ld   c,a
28e0: 49           ld   c,c
28e1: 4e           ld   c,(hl)
28e2: 53           ld   d,e
28e3: 0a           ld   a,(bc)
28e4: 0d           dec  c
28e5: 0a           ld   a,(bc)
28e6: 0d           dec  c
28e7: 00           nop
28e8: 20 20        jr   nz,$290A
28ea: 20 20        jr   nz,$290C
28ec: 20 20        jr   nz,$290E
28ee: 20 20        jr   nz,$2910
28f0: 20 20        jr   nz,$2912
28f2: 20 20        jr   nz,$2914
28f4: 20 20        jr   nz,$2916
28f6: 20 4f        jr   nz,$2947
28f8: 52           ld   d,d
28f9: 0a           ld   a,(bc)
28fa: 0d           dec  c
28fb: 0a           ld   a,(bc)
28fc: 0d           dec  c
28fd: 00           nop
28fe: 20 20        jr   nz,$2920
2900: 20 20        jr   nz,$2922
2902: 20 20        jr   nz,$2924
2904: 20 20        jr   nz,$2926
2906: 20 20        jr   nz,$2928
2908: 20 20        jr   nz,$292A
290a: 20 20        jr   nz,$292C
290c: 46           ld   b,(hl)
290d: 4f           ld   c,a
290e: 52           ld   d,d
290f: 0a           ld   a,(bc)
2910: 0d           dec  c
2911: 0a           ld   a,(bc)
2912: 0d           dec  c
2913: 00           nop
2914: 20 20        jr   nz,$2936
2916: 20 20        jr   nz,$2938
2918: 20 20        jr   nz,$293A
291a: 20 20        jr   nz,$293C
291c: 4f           ld   c,a
291d: 4e           ld   c,(hl)
291e: 45           ld   b,l
291f: 20 50        jr   nz,$2971
2921: 4c           ld   c,h
2922: 41           ld   b,c
2923: 59           ld   e,c
2924: 45           ld   b,l
2925: 52           ld   d,d
2926: 20 53        jr   nz,$297B
2928: 54           ld   d,h
2929: 41           ld   b,c
292a: 52           ld   d,d
292b: 54           ld   d,h
292c: 0a           ld   a,(bc)
292d: 0d           dec  c
292e: 0a           ld   a,(bc)
292f: 0d           dec  c
2930: 00           nop
2931: 20 20        jr   nz,$2953
2933: 20 20        jr   nz,$2955
2935: 20 20        jr   nz,$2957
2937: 20 20        jr   nz,$2959
2939: 54           ld   d,h
293a: 57           ld   d,a
293b: 4f           ld   c,a
293c: 20 50        jr   nz,$298E
293e: 4c           ld   c,h
293f: 41           ld   b,c
2940: 59           ld   e,c
2941: 45           ld   b,l
2942: 52           ld   d,d
2943: 20 53        jr   nz,$2998
2945: 54           ld   d,h
2946: 41           ld   b,c
2947: 52           ld   d,d
2948: 54           ld   d,h
2949: 0a           ld   a,(bc)
294a: 0d           dec  c
294b: 0a           ld   a,(bc)
294c: 0d           dec  c
294d: 00           nop
294e: 20 20        jr   nz,$2970
2950: 20 20        jr   nz,$2972
2952: 20 20        jr   nz,$2974
2954: 20 20        jr   nz,$2976
2956: 20 20        jr   nz,$2978
2958: 20 20        jr   nz,$297A
295a: 20 50        jr   nz,$29AC
295c: 52           ld   d,d
295d: 45           ld   b,l
295e: 53           ld   d,e
295f: 53           ld   d,e
2960: 20 20        jr   nz,$2982
2962: 0a           ld   a,(bc)
2963: 0d           dec  c
2964: 0a           ld   a,(bc)
2965: 0d           dec  c
2966: 00           nop
2967: 20 20        jr   nz,$2989
2969: 20 20        jr   nz,$298B
296b: 43           ld   b,e
296c: 52           ld   d,d
296d: 45           ld   b,l
296e: 44           ld   b,h
296f: 49           ld   c,c
2970: 54           ld   d,h
2971: 53           ld   d,e
2972: 3a 20 00     ld   a,($0020)
2975: 20 31        jr   nz,$29A8
2977: 2f           cpl
2978: 32 00 cd     ld   ($CD00),a
297b: 9d           sbc  a,l
297c: 29           add  hl,hl
297d: 3a b5 82     ld   a,($82B5)
2980: b7           or   a
2981: c2 9c 29     jp   nz,$299C
2984: 3e 09        ld   a,$09
2986: d3 33        out  ($33),a
2988: 3e 0d        ld   a,$0D
298a: d3 33        out  ($33),a
298c: 3e 0a        ld   a,$0A
298e: d3 33        out  ($33),a
2990: 3e 0a        ld   a,$0A
2992: d3 33        out  ($33),a
2994: 3e 08        ld   a,$08
2996: d3 33        out  ($33),a
2998: 3e 0d        ld   a,$0D
299a: d3 33        out  ($33),a
299c: c9           ret
299d: 3e 09        ld   a,$09
299f: d3 33        out  ($33),a
29a1: cd 1e 36     call $361E
29a4: cd d7 29     call $29D7
29a7: 3a b5 82     ld   a,($82B5)
29aa: b7           or   a
29ab: c2 d6 29     jp   nz,$29D6
29ae: af           xor  a
29af: 3a b7 82     ld   a,($82B7)
29b2: 1f           rra
29b3: e6 01        and  $01
29b5: 47           ld   b,a
29b6: 3a b7 82     ld   a,($82B7)
29b9: a8           xor  b
29ba: 32 b7 82     ld   ($82B7),a
29bd: cb 47        bit  0,a
29bf: c2 cc 29     jp   nz,$29CC
29c2: 3a 75 82     ld   a,($8275)
29c5: b7           or   a
29c6: ca ae 29     jp   z,$29AE
29c9: c3 d6 29     jp   $29D6
29cc: 3a 76 82     ld   a,($8276)
29cf: b7           or   a
29d0: ca ae 29     jp   z,$29AE
29d3: c3 d6 29     jp   $29D6
29d6: c9           ret
29d7: 3a 75 82     ld   a,($8275)
29da: b7           or   a
29db: ca df 29     jp   z,$29DF
29de: c9           ret
29df: 3a b7 82     ld   a,($82B7)
29e2: cb 4f        bit  1,a
29e4: ca ef 29     jp   z,$29EF
29e7: 3a 76 82     ld   a,($8276)
29ea: b7           or   a
29eb: ca ef 29     jp   z,$29EF
29ee: c9           ret
29ef: 3e 09        ld   a,$09
29f1: d3 33        out  ($33),a
29f3: 3e 0d        ld   a,$0D
29f5: d3 33        out  ($33),a
29f7: 3e 0b        ld   a,$0B
29f9: d3 33        out  ($33),a
29fb: 3e ff        ld   a,$FF
29fd: 32 b5 82     ld   ($82B5),a
2a00: 3e 00        ld   a,$00
2a02: 32 b7 82     ld   ($82B7),a
2a05: c9           ret
2a06: 3e 27        ld   a,$27
2a08: d3 50        out  ($50),a
2a0a: fd 21 b0 01  ld   iy,$01B0
2a0e: 21 c5 82     ld   hl,$82C5
2a11: cd 65 2a     call $2A65
2a14: 3e 13        ld   a,$13
2a16: d3 50        out  ($50),a
2a18: fd 21 48 01  ld   iy,$0148
2a1c: 21 57 2a     ld   hl,$2A57
2a1f: cd 32 17     call $1732
2a22: 3e 27        ld   a,$27
2a24: d3 50        out  ($50),a
2a26: fd 21 10 01  ld   iy,$0110
2a2a: 21 bc 82     ld   hl,$82BC
2a2d: cd 65 2a     call $2A65
2a30: c9           ret
2a31: 3a b7 82     ld   a,($82B7)
2a34: cb 47        bit  0,a
2a36: c2 48 2a     jp   nz,$2A48
2a39: 3e 27        ld   a,$27
2a3b: d3 50        out  ($50),a
2a3d: fd 21 10 01  ld   iy,$0110
2a41: 21 bc 82     ld   hl,$82BC
2a44: cd 65 2a     call $2A65
2a47: c9           ret
2a48: 3e 27        ld   a,$27
2a4a: d3 50        out  ($50),a
2a4c: fd 21 b0 01  ld   iy,$01B0
2a50: 21 c5 82     ld   hl,$82C5
2a53: cd 65 2a     call $2A65
2a56: c9           ret
2a57: 20 3c        jr   nz,$2A95
2a59: 31 20 4d     ld   sp,$4D20
2a5c: 4f           ld   c,a
2a5d: 4e           ld   c,(hl)
2a5e: 45           ld   b,l
2a5f: 59           ld   e,c
2a60: 20 32        jr   nz,$2A94
2a62: 3e 20        ld   a,$20
2a64: 00           nop
2a65: 01 08 00     ld   bc,$0008
2a68: 7e           ld   a,(hl)
2a69: fe 30        cp   $30
2a6b: c2 8c 2a     jp   nz,$2A8C
2a6e: 23           inc  hl
2a6f: fd 09        add  iy,bc
2a71: 7e           ld   a,(hl)
2a72: fe 30        cp   $30
2a74: c2 8c 2a     jp   nz,$2A8C
2a77: 23           inc  hl
2a78: fd 09        add  iy,bc
2a7a: 7e           ld   a,(hl)
2a7b: fe 30        cp   $30
2a7d: c2 8c 2a     jp   nz,$2A8C
2a80: 23           inc  hl
2a81: fd 09        add  iy,bc
2a83: 7e           ld   a,(hl)
2a84: fe 30        cp   $30
2a86: c2 8c 2a     jp   nz,$2A8C
2a89: 23           inc  hl
2a8a: fd 09        add  iy,bc
2a8c: 01 f8 ff     ld   bc,$FFF8
2a8f: fd 09        add  iy,bc
2a91: e5           push hl
2a92: 21 9d 2a     ld   hl,$2A9D
2a95: cd 32 17     call $1732
2a98: e1           pop  hl
2a99: cd 32 17     call $1732
2a9c: c9           ret
2a9d: 24           inc  h
2a9e: 00           nop
2a9f: 20 20        jr   nz,$2AC1
2aa1: 20 20        jr   nz,$2AC3
2aa3: 20 20        jr   nz,$2AC5
2aa5: 00           nop
2aa6: cd df 16     call $16DF
2aa9: fd 21 f6 c1  ld   iy,$C1F6
2aad: 3e 00        ld   a,$00
2aaf: 32 73 82     ld   ($8273),a
2ab2: 3a 76 82     ld   a,($8276)
2ab5: 32 74 82     ld   ($8274),a
2ab8: cd 62 2b     call $2B62
2abb: fd 21 e4 c1  ld   iy,$C1E4
2abf: 3e 01        ld   a,$01
2ac1: 32 73 82     ld   ($8273),a
2ac4: 3a 75 82     ld   a,($8275)
2ac7: 32 74 82     ld   ($8274),a
2aca: cd 62 2b     call $2B62
2acd: cd d5 16     call $16D5
2ad0: fd 21 f6 c1  ld   iy,$C1F6
2ad4: 3e 00        ld   a,$00
2ad6: 32 73 82     ld   ($8273),a
2ad9: 3a 76 82     ld   a,($8276)
2adc: 32 74 82     ld   ($8274),a
2adf: cd 62 2b     call $2B62
2ae2: fd 21 e4 c1  ld   iy,$C1E4
2ae6: 3e 01        ld   a,$01
2ae8: 32 73 82     ld   ($8273),a
2aeb: 3a 75 82     ld   a,($8275)
2aee: 32 74 82     ld   ($8274),a
2af1: cd 62 2b     call $2B62
2af4: c9           ret
2af5: 3a b7 82     ld   a,($82B7)
2af8: cb 47        bit  0,a
2afa: c2 28 2b     jp   nz,$2B28
2afd: cd df 16     call $16DF
2b00: fd 21 e4 c1  ld   iy,$C1E4
2b04: 3e 01        ld   a,$01
2b06: 32 73 82     ld   ($8273),a
2b09: 3a 75 82     ld   a,($8275)
2b0c: 32 74 82     ld   ($8274),a
2b0f: cd 53 2b     call $2B53
2b12: cd d5 16     call $16D5
2b15: fd 21 e4 c1  ld   iy,$C1E4
2b19: 3e 01        ld   a,$01
2b1b: 32 73 82     ld   ($8273),a
2b1e: 3a 75 82     ld   a,($8275)
2b21: 32 74 82     ld   ($8274),a
2b24: cd 53 2b     call $2B53
2b27: c9           ret
2b28: cd df 16     call $16DF
2b2b: fd 21 f6 c1  ld   iy,$C1F6
2b2f: 3e 00        ld   a,$00
2b31: 32 73 82     ld   ($8273),a
2b34: 3a 76 82     ld   a,($8276)
2b37: 32 74 82     ld   ($8274),a
2b3a: cd 53 2b     call $2B53
2b3d: cd d5 16     call $16D5
2b40: fd 21 f6 c1  ld   iy,$C1F6
2b44: 3e 00        ld   a,$00
2b46: 32 73 82     ld   ($8273),a
2b49: 3a 76 82     ld   a,($8276)
2b4c: 32 74 82     ld   ($8274),a
2b4f: cd 53 2b     call $2B53
2b52: c9           ret
2b53: 3a 74 82     ld   a,($8274)
2b56: 3d           dec  a
2b57: 32 74 82     ld   ($8274),a
2b5a: f2 62 2b     jp   p,$2B62
2b5d: 3e 00        ld   a,$00
2b5f: 32 74 82     ld   ($8274),a
2b62: 3a 74 82     ld   a,($8274)
2b65: 32 78 82     ld   ($8278),a
2b68: b7           or   a
2b69: ca a0 2b     jp   z,$2BA0
2b6c: 21 c5 2b     ld   hl,$2BC5
2b6f: cd 81 2b     call $2B81
2b72: 3a 74 82     ld   a,($8274)
2b75: 3d           dec  a
2b76: 32 74 82     ld   ($8274),a
2b79: fd 23        inc  iy
2b7b: c2 6c 2b     jp   nz,$2B6C
2b7e: c3 a0 2b     jp   $2BA0
2b81: fd e5        push iy
2b83: 11 e0 ff     ld   de,$FFE0
2b86: 06 06        ld   b,$06
2b88: 3e 27        ld   a,$27
2b8a: d3 50        out  ($50),a
2b8c: fd 36 00 00  ld   (iy+$00),$00
2b90: 3e 13        ld   a,$13
2b92: d3 50        out  ($50),a
2b94: 7e           ld   a,(hl)
2b95: fd 77 00     ld   (iy+$00),a
2b98: 23           inc  hl
2b99: fd 19        add  iy,de
2b9b: 10 eb        djnz $2B88
2b9d: fd e1        pop  iy
2b9f: c9           ret
2ba0: 21 78 82     ld   hl,$8278
2ba3: 3e 07        ld   a,$07
2ba5: 96           sub  (hl)
2ba6: c8           ret  z
2ba7: 77           ld   (hl),a
2ba8: 3e 27        ld   a,$27
2baa: d3 50        out  ($50),a
2bac: 21 bf 2b     ld   hl,$2BBF
2baf: cd 81 2b     call $2B81
2bb2: fd 23        inc  iy
2bb4: 3a 78 82     ld   a,($8278)
2bb7: 3d           dec  a
2bb8: 32 78 82     ld   ($8278),a
2bbb: c2 a8 2b     jp   nz,$2BA8
2bbe: c9           ret
2bbf: 00           nop
2bc0: 00           nop
2bc1: 00           nop
2bc2: 00           nop
2bc3: 00           nop
2bc4: 00           nop
2bc5: ee 44        xor  $44
2bc7: fe fe        cp   $FE
2bc9: 44           ld   b,h
2bca: ee 3a        xor  $3A
2bcc: 8b           adc  a,e
2bcd: 82           add  a,d
2bce: 6f           ld   l,a
2bcf: 26 00        ld   h,$00
2bd1: 29           add  hl,hl
2bd2: 11 9b 2c     ld   de,$2C9B
2bd5: 19           add  hl,de
2bd6: 5e           ld   e,(hl)
2bd7: 23           inc  hl
2bd8: 56           ld   d,(hl)
2bd9: 3e 01        ld   a,$01
2bdb: 32 c0 e0     ld   ($E0C0),a
2bde: ed 53 a6 e0  ld   ($E0A6),de
2be2: 3e ff        ld   a,$FF
2be4: 32 a8 e0     ld   ($E0A8),a
2be7: 21 80 00     ld   hl,$0080
2bea: 22 9b e0     ld   ($E09B),hl
2bed: 3a 8d 82     ld   a,($828D)
2bf0: b7           or   a
2bf1: c2 f9 2b     jp   nz,$2BF9
2bf4: d5           push de
2bf5: cd 71 2c     call $2C71
2bf8: d1           pop  de
2bf9: 3e 02        ld   a,$02
2bfb: 32 c0 e0     ld   ($E0C0),a
2bfe: ed 53 a6 e0  ld   ($E0A6),de
2c02: 3e ff        ld   a,$FF
2c04: 32 a8 e0     ld   ($E0A8),a
2c07: 21 80 00     ld   hl,$0080
2c0a: 22 9b e0     ld   ($E09B),hl
2c0d: 3a 8d 82     ld   a,($828D)
2c10: b7           or   a
2c11: c2 19 2c     jp   nz,$2C19
2c14: d5           push de
2c15: cd 71 2c     call $2C71
2c18: d1           pop  de
2c19: 3e 03        ld   a,$03
2c1b: 32 c0 e0     ld   ($E0C0),a
2c1e: ed 53 a6 e0  ld   ($E0A6),de
2c22: 3e ff        ld   a,$FF
2c24: 32 a8 e0     ld   ($E0A8),a
2c27: 21 80 00     ld   hl,$0080
2c2a: 22 9b e0     ld   ($E09B),hl
2c2d: 3a 8d 82     ld   a,($828D)
2c30: b7           or   a
2c31: c2 39 2c     jp   nz,$2C39
2c34: d5           push de
2c35: cd 71 2c     call $2C71
2c38: d1           pop  de
2c39: 3e 04        ld   a,$04
2c3b: 32 c0 e0     ld   ($E0C0),a
2c3e: ed 53 a6 e0  ld   ($E0A6),de
2c42: 3e ff        ld   a,$FF
2c44: 32 a8 e0     ld   ($E0A8),a
2c47: 21 80 00     ld   hl,$0080
2c4a: 22 9b e0     ld   ($E09B),hl
2c4d: 3a 8d 82     ld   a,($828D)
2c50: b7           or   a
2c51: c2 59 2c     jp   nz,$2C59
2c54: d5           push de
2c55: cd 71 2c     call $2C71
2c58: d1           pop  de
2c59: 3e 00        ld   a,$00
2c5b: 32 c0 e0     ld   ($E0C0),a
2c5e: 3e 00        ld   a,$00
2c60: 32 8c 82     ld   ($828C),a
2c63: 3e ff        ld   a,$FF
2c65: 32 8d 82     ld   ($828D),a
2c68: 3a b5 82     ld   a,($82B5)
2c6b: b7           or   a
2c6c: c0           ret  nz
2c6d: cd f3 35     call $35F3
2c70: c9           ret
2c71: ed 5b 8c e0  ld   de,($E08C)
2c75: cd 98 1c     call $1C98
2c78: 4f           ld   c,a
2c79: 3a 9e e0     ld   a,($E09E)
2c7c: e6 03        and  $03
2c7e: ca 8b 2c     jp   z,$2C8B
2c81: a1           and  c
2c82: c8           ret  z
2c83: ee 03        xor  $03
2c85: a1           and  c
2c86: c8           ret  z
2c87: 32 9e e0     ld   ($E09E),a
2c8a: c9           ret
2c8b: 3a 9e e0     ld   a,($E09E)
2c8e: e6 0c        and  $0C
2c90: c8           ret  z
2c91: a1           and  c
2c92: c8           ret  z
2c93: ee 0c        xor  $0C
2c95: a1           and  c
2c96: c8           ret  z
2c97: 32 9e e0     ld   ($E09E),a
2c9a: c9           ret
2c9b: a4           and  h
2c9c: 01 2c 01     ld   bc,$012C
2c9f: 2c           inc  l
2ca0: 01 f0 00     ld   bc,$00F0
2ca3: b4           or   h
2ca4: 00           nop
2ca5: 78           ld   a,b
2ca6: 00           nop
2ca7: b4           or   h
2ca8: 00           nop
2ca9: 2c           inc  l
2caa: 01 2c 01     ld   bc,$012C
2cad: f0           ret  p
2cae: 00           nop
2caf: b4           or   h
2cb0: 00           nop
2cb1: f0           ret  p
2cb2: 00           nop
2cb3: b4           or   h
2cb4: 00           nop
2cb5: b4           or   h
2cb6: 00           nop
2cb7: 78           ld   a,b
2cb8: 00           nop
2cb9: f0           ret  p
2cba: 00           nop
2cbb: 3a 8b 82     ld   a,($828B)
2cbe: 6f           ld   l,a
2cbf: 26 00        ld   h,$00
2cc1: 29           add  hl,hl
2cc2: 11 cc 2d     ld   de,$2DCC
2cc5: 19           add  hl,de
2cc6: 5e           ld   e,(hl)
2cc7: 23           inc  hl
2cc8: 56           ld   d,(hl)
2cc9: eb           ex   de,hl
2cca: 3e 00        ld   a,$00
2ccc: 32 c0 e0     ld   ($E0C0),a
2ccf: 5e           ld   e,(hl)
2cd0: 23           inc  hl
2cd1: 56           ld   d,(hl)
2cd2: 23           inc  hl
2cd3: ed 53 9b e0  ld   ($E09B),de
2cd7: 11 00 00     ld   de,$0000
2cda: ed 53 87 e0  ld   ($E087),de
2cde: ed 53 89 e0  ld   ($E089),de
2ce2: 3e 01        ld   a,$01
2ce4: 32 c0 e0     ld   ($E0C0),a
2ce7: 5e           ld   e,(hl)
2ce8: 23           inc  hl
2ce9: 56           ld   d,(hl)
2cea: 23           inc  hl
2ceb: ed 53 9b e0  ld   ($E09B),de
2cef: 11 00 00     ld   de,$0000
2cf2: ed 53 87 e0  ld   ($E087),de
2cf6: ed 53 89 e0  ld   ($E089),de
2cfa: 3e 02        ld   a,$02
2cfc: 32 c0 e0     ld   ($E0C0),a
2cff: 5e           ld   e,(hl)
2d00: 23           inc  hl
2d01: 56           ld   d,(hl)
2d02: 23           inc  hl
2d03: ed 53 9b e0  ld   ($E09B),de
2d07: 11 00 00     ld   de,$0000
2d0a: ed 53 87 e0  ld   ($E087),de
2d0e: ed 53 89 e0  ld   ($E089),de
2d12: 3e 03        ld   a,$03
2d14: 32 c0 e0     ld   ($E0C0),a
2d17: 5e           ld   e,(hl)
2d18: 23           inc  hl
2d19: 56           ld   d,(hl)
2d1a: 23           inc  hl
2d1b: ed 53 9b e0  ld   ($E09B),de
2d1f: 11 00 00     ld   de,$0000
2d22: ed 53 87 e0  ld   ($E087),de
2d26: ed 53 89 e0  ld   ($E089),de
2d2a: 3e 04        ld   a,$04
2d2c: 32 c0 e0     ld   ($E0C0),a
2d2f: 5e           ld   e,(hl)
2d30: 23           inc  hl
2d31: 56           ld   d,(hl)
2d32: 23           inc  hl
2d33: ed 53 9b e0  ld   ($E09B),de
2d37: 11 00 00     ld   de,$0000
2d3a: ed 53 87 e0  ld   ($E087),de
2d3e: ed 53 89 e0  ld   ($E089),de
2d42: 3e 00        ld   a,$00
2d44: 32 8d 82     ld   ($828D),a
2d47: c9           ret
2d48: 3a 8b 82     ld   a,($828B)
2d4b: 6f           ld   l,a
2d4c: 26 00        ld   h,$00
2d4e: 29           add  hl,hl
2d4f: 11 cc 2d     ld   de,$2DCC
2d52: 19           add  hl,de
2d53: 5e           ld   e,(hl)
2d54: 23           inc  hl
2d55: 56           ld   d,(hl)
2d56: eb           ex   de,hl
2d57: 23           inc  hl
2d58: 23           inc  hl
2d59: 3e 01        ld   a,$01
2d5b: 32 c0 e0     ld   ($E0C0),a
2d5e: 5e           ld   e,(hl)
2d5f: 23           inc  hl
2d60: 56           ld   d,(hl)
2d61: 23           inc  hl
2d62: ed 53 9b e0  ld   ($E09B),de
2d66: 11 00 00     ld   de,$0000
2d69: ed 53 87 e0  ld   ($E087),de
2d6d: ed 53 89 e0  ld   ($E089),de
2d71: 3e 02        ld   a,$02
2d73: 32 c0 e0     ld   ($E0C0),a
2d76: 5e           ld   e,(hl)
2d77: 23           inc  hl
2d78: 56           ld   d,(hl)
2d79: 23           inc  hl
2d7a: ed 53 9b e0  ld   ($E09B),de
2d7e: 11 00 00     ld   de,$0000
2d81: ed 53 87 e0  ld   ($E087),de
2d85: ed 53 89 e0  ld   ($E089),de
2d89: 3e 03        ld   a,$03
2d8b: 32 c0 e0     ld   ($E0C0),a
2d8e: 5e           ld   e,(hl)
2d8f: 23           inc  hl
2d90: 56           ld   d,(hl)
2d91: 23           inc  hl
2d92: ed 53 9b e0  ld   ($E09B),de
2d96: 11 00 00     ld   de,$0000
2d99: ed 53 87 e0  ld   ($E087),de
2d9d: ed 53 89 e0  ld   ($E089),de
2da1: 3e 04        ld   a,$04
2da3: 32 c0 e0     ld   ($E0C0),a
2da6: 5e           ld   e,(hl)
2da7: 23           inc  hl
2da8: 56           ld   d,(hl)
2da9: 23           inc  hl
2daa: ed 53 9b e0  ld   ($E09B),de
2dae: 11 00 00     ld   de,$0000
2db1: ed 53 87 e0  ld   ($E087),de
2db5: ed 53 89 e0  ld   ($E089),de
2db9: c9           ret
2dba: 3a 8b 82     ld   a,($828B)
2dbd: 6f           ld   l,a
2dbe: 26 00        ld   h,$00
2dc0: 29           add  hl,hl
2dc1: 11 cc 2d     ld   de,$2DCC
2dc4: 19           add  hl,de
2dc5: 5e           ld   e,(hl)
2dc6: 23           inc  hl
2dc7: 56           ld   d,(hl)
2dc8: d5           push de
2dc9: fd e1        pop  iy
2dcb: c9           ret
2dcc: ec 2d f6     call pe,$F62D
2dcf: 2d           dec  l
2dd0: 00           nop
2dd1: 2e 0a        ld   l,$0A
2dd3: 2e 14        ld   l,$14
2dd5: 2e 1e        ld   l,$1E
2dd7: 2e 28        ld   l,$28
2dd9: 2e 32        ld   l,$32
2ddb: 2e 14        ld   l,$14
2ddd: 2e 1e        ld   l,$1E
2ddf: 2e 28        ld   l,$28
2de1: 2e 32        ld   l,$32
2de3: 2e 14        ld   l,$14
2de5: 2e 1e        ld   l,$1E
2de7: 2e 28        ld   l,$28
2de9: 2e 32        ld   l,$32
2deb: 2e 20        ld   l,$20
2ded: 01 08 01     ld   bc,$0108
2df0: 10 01        djnz $2DF3
2df2: 18 01        jr   $2DF5
2df4: 28 01        jr   z,$2DF7
2df6: 20 01        jr   nz,$2DF9
2df8: 28 01        jr   z,$2DFB
2dfa: 08           ex   af,af'
2dfb: 01 10 01     ld   bc,$0110
2dfe: 00           nop
2dff: 01 30 01     ld   bc,$0130
2e02: 20 01        jr   nz,$2E05
2e04: 10 01        djnz $2E07
2e06: 38 01        jr   c,$2E09
2e08: 18 01        jr   $2E0B
2e0a: 40           ld   b,b
2e0b: 01 48 01     ld   bc,$0148
2e0e: 50           ld   d,b
2e0f: 01 30 01     ld   bc,$0130
2e12: 20 01        jr   nz,$2E15
2e14: 40           ld   b,b
2e15: 01 50 01     ld   bc,$0150
2e18: 48           ld   c,b
2e19: 01 30 01     ld   bc,$0130
2e1c: 20 01        jr   nz,$2E1F
2e1e: 50           ld   d,b
2e1f: 01 60 01     ld   bc,$0160
2e22: 50           ld   d,b
2e23: 01 40 01     ld   bc,$0140
2e26: 30 01        jr   nc,$2E29
2e28: 40           ld   b,b
2e29: 01 50 01     ld   bc,$0150
2e2c: 38 01        jr   c,$2E2F
2e2e: 48           ld   c,b
2e2f: 01 30 01     ld   bc,$0130
2e32: 60           ld   h,b
2e33: 01 40 01     ld   bc,$0140
2e36: 48           ld   c,b
2e37: 01 50 01     ld   bc,$0150
2e3a: 30 01        jr   nc,$2E3D
2e3c: 3a 8b 82     ld   a,($828B)
2e3f: 6f           ld   l,a
2e40: 26 00        ld   h,$00
2e42: 29           add  hl,hl
2e43: 11 5b 2e     ld   de,$2E5B
2e46: 19           add  hl,de
2e47: 5e           ld   e,(hl)
2e48: 23           inc  hl
2e49: 56           ld   d,(hl)
2e4a: eb           ex   de,hl
2e4b: 5e           ld   e,(hl)
2e4c: 23           inc  hl
2e4d: 56           ld   d,(hl)
2e4e: 23           inc  hl
2e4f: ed 53 8e 82  ld   ($828E),de
2e53: 5e           ld   e,(hl)
2e54: 23           inc  hl
2e55: 56           ld   d,(hl)
2e56: ed 53 90 82  ld   ($8290),de
2e5a: c9           ret
2e5b: 7b           ld   a,e
2e5c: 2e 7f        ld   l,$7F
2e5e: 2e 83        ld   l,$83
2e60: 2e 87        ld   l,$87
2e62: 2e 8b        ld   l,$8B
2e64: 2e 8f        ld   l,$8F
2e66: 2e 93        ld   l,$93
2e68: 2e 97        ld   l,$97
2e6a: 2e 8b        ld   l,$8B
2e6c: 2e 8f        ld   l,$8F
2e6e: 2e 93        ld   l,$93
2e70: 2e 97        ld   l,$97
2e72: 2e 8b        ld   l,$8B
2e74: 2e 8f        ld   l,$8F
2e76: 2e 93        ld   l,$93
2e78: 2e 97        ld   l,$97
2e7a: 2e 58        ld   l,$58
2e7c: 02           ld   (bc),a
2e7d: 58           ld   e,b
2e7e: 02           ld   (bc),a
2e7f: e0           ret  po
2e80: 01 e0 01     ld   bc,$01E0
2e83: a4           and  h
2e84: 01 a4 01     ld   bc,$01A4
2e87: 2c           inc  l
2e88: 01 2c 01     ld   bc,$012C
2e8b: f0           ret  p
2e8c: 00           nop
2e8d: f0           ret  p
2e8e: 00           nop
2e8f: b4           or   h
2e90: 00           nop
2e91: 2c           inc  l
2e92: 01 68 01     ld   bc,$0168
2e95: b4           or   h
2e96: 00           nop
2e97: a4           and  h
2e98: 01 78 00     ld   bc,$0078
2e9b: cd df 16     call $16DF
2e9e: 3e ff        ld   a,$FF
2ea0: 32 df 82     ld   ($82DF),a
2ea3: cd b5 2e     call $2EB5
2ea6: cd 17 2f     call $2F17
2ea9: cd 17 2f     call $2F17
2eac: cd 12 2f     call $2F12
2eaf: 3e 00        ld   a,$00
2eb1: 32 df 82     ld   ($82DF),a
2eb4: c9           ret
2eb5: 3e 10        ld   a,$10
2eb7: 32 f9 82     ld   ($82F9),a
2eba: cd cc 2e     call $2ECC
2ebd: 3a f9 82     ld   a,($82F9)
2ec0: 3d           dec  a
2ec1: 32 f9 82     ld   ($82F9),a
2ec4: c2 ba 2e     jp   nz,$2EBA
2ec7: 3e 00        ld   a,$00
2ec9: d3 70        out  ($70),a
2ecb: c9           ret
2ecc: 3e 03        ld   a,$03
2ece: d3 70        out  ($70),a
2ed0: 3e 02        ld   a,$02
2ed2: cd 74 0b     call $0B74
2ed5: 3e 30        ld   a,$30
2ed7: d3 70        out  ($70),a
2ed9: 3e 02        ld   a,$02
2edb: cd 74 0b     call $0B74
2ede: c9           ret
2edf: 3a dd 82     ld   a,($82DD)
2ee2: 3c           inc  a
2ee3: 32 dd 82     ld   ($82DD),a
2ee6: 1f           rra
2ee7: e6 03        and  $03
2ee9: 6f           ld   l,a
2eea: 26 00        ld   h,$00
2eec: 29           add  hl,hl
2eed: 11 f6 2e     ld   de,$2EF6
2ef0: 19           add  hl,de
2ef1: 5e           ld   e,(hl)
2ef2: 23           inc  hl
2ef3: 56           ld   d,(hl)
2ef4: eb           ex   de,hl
2ef5: e9           jp   (hl)
2ef6: fe 2e        cp   $2E
2ef8: 08           ex   af,af'
2ef9: 2f           cpl
2efa: 03           inc  bc
2efb: 2f           cpl
2efc: 0d           dec  c
2efd: 2f           cpl
2efe: 3e 03        ld   a,$03
2f00: d3 70        out  ($70),a
2f02: c9           ret
2f03: 3e 30        ld   a,$30
2f05: d3 70        out  ($70),a
2f07: c9           ret
2f08: 3e 0c        ld   a,$0C
2f0a: d3 70        out  ($70),a
2f0c: c9           ret
2f0d: 3e 0f        ld   a,$0F
2f0f: d3 70        out  ($70),a
2f11: c9           ret
2f12: 3e 00        ld   a,$00
2f14: d3 70        out  ($70),a
2f16: c9           ret
2f17: 21 01 85     ld   hl,$8501
2f1a: 3e 00        ld   a,$00
2f1c: cd 97 30     call $3097
2f1f: 21 02 85     ld   hl,$8502
2f22: 3e 01        ld   a,$01
2f24: cd 97 30     call $3097
2f27: 21 03 85     ld   hl,$8503
2f2a: 3e 03        ld   a,$03
2f2c: cd 97 30     call $3097
2f2f: 21 04 85     ld   hl,$8504
2f32: 3e 07        ld   a,$07
2f34: cd 97 30     call $3097
2f37: 21 01 84     ld   hl,$8401
2f3a: 06 00        ld   b,$00
2f3c: 36 00        ld   (hl),$00
2f3e: 23           inc  hl
2f3f: 10 fb        djnz $2F3C
2f41: 21 01 84     ld   hl,$8401
2f44: 22 e9 82     ld   ($82E9),hl
2f47: 21 01 85     ld   hl,$8501
2f4a: 22 e2 82     ld   ($82E2),hl
2f4d: 21 40 00     ld   hl,$0040
2f50: 22 f2 82     ld   ($82F2),hl
2f53: 3e 00        ld   a,$00
2f55: 32 f6 82     ld   ($82F6),a
2f58: 3e 00        ld   a,$00
2f5a: 32 f7 82     ld   ($82F7),a
2f5d: 3e 00        ld   a,$00
2f5f: 32 f4 82     ld   ($82F4),a
2f62: 3e 00        ld   a,$00
2f64: 32 f8 82     ld   ($82F8),a
2f67: 3e 00        ld   a,$00
2f69: 32 f9 82     ld   ($82F9),a
2f6c: 3e ff        ld   a,$FF
2f6e: 32 fe 82     ld   ($82FE),a
2f71: 3e 00        ld   a,$00
2f73: 32 fa 82     ld   ($82FA),a
2f76: 3e 00        ld   a,$00
2f78: 32 fb 82     ld   ($82FB),a
2f7b: 3e ff        ld   a,$FF
2f7d: 32 fd 82     ld   ($82FD),a
2f80: 3e 00        ld   a,$00
2f82: 32 fc 82     ld   ($82FC),a
2f85: 3e ff        ld   a,$FF
2f87: 32 de 82     ld   ($82DE),a
2f8a: cd dd 30     call $30DD
2f8d: c9           ret
2f8e: cd df 16     call $16DF
2f91: 3e 00        ld   a,$00
2f93: 32 df 82     ld   ($82DF),a
2f96: cd 9d 2f     call $2F9D
2f99: cd 9d 2f     call $2F9D
2f9c: c9           ret
2f9d: 21 01 85     ld   hl,$8501
2fa0: 3e 00        ld   a,$00
2fa2: cd 97 30     call $3097
2fa5: 21 02 85     ld   hl,$8502
2fa8: 3e 01        ld   a,$01
2faa: cd 97 30     call $3097
2fad: 21 03 85     ld   hl,$8503
2fb0: 3e 03        ld   a,$03
2fb2: cd 97 30     call $3097
2fb5: 21 04 85     ld   hl,$8504
2fb8: 3e 07        ld   a,$07
2fba: cd 97 30     call $3097
2fbd: 21 01 84     ld   hl,$8401
2fc0: 06 00        ld   b,$00
2fc2: 36 00        ld   (hl),$00
2fc4: 23           inc  hl
2fc5: 10 fb        djnz $2FC2
2fc7: 21 01 84     ld   hl,$8401
2fca: 22 e9 82     ld   ($82E9),hl
2fcd: 21 01 85     ld   hl,$8501
2fd0: 22 e2 82     ld   ($82E2),hl
2fd3: 21 10 00     ld   hl,$0010
2fd6: 22 f2 82     ld   ($82F2),hl
2fd9: 3e 00        ld   a,$00
2fdb: 32 f6 82     ld   ($82F6),a
2fde: 3e 00        ld   a,$00
2fe0: 32 f7 82     ld   ($82F7),a
2fe3: 3e 00        ld   a,$00
2fe5: 32 f4 82     ld   ($82F4),a
2fe8: 3e 00        ld   a,$00
2fea: 32 f8 82     ld   ($82F8),a
2fed: 3e 00        ld   a,$00
2fef: 32 f9 82     ld   ($82F9),a
2ff2: 3e 00        ld   a,$00
2ff4: 32 fe 82     ld   ($82FE),a
2ff7: 3e 00        ld   a,$00
2ff9: 32 fa 82     ld   ($82FA),a
2ffc: 3e 00        ld   a,$00
2ffe: 32 fb 82     ld   ($82FB),a
3001: 3e 00        ld   a,$00
3003: 32 fc 82     ld   ($82FC),a
3006: 3e ff        ld   a,$FF
3008: 32 fd 82     ld   ($82FD),a
300b: 3e 00        ld   a,$00
300d: 32 de 82     ld   ($82DE),a
3010: cd dd 30     call $30DD
3013: c9           ret
3014: cd df 16     call $16DF
3017: 3e 00        ld   a,$00
3019: 32 df 82     ld   ($82DF),a
301c: cd 20 30     call $3020
301f: c9           ret
3020: 21 01 85     ld   hl,$8501
3023: 3e 00        ld   a,$00
3025: cd 97 30     call $3097
3028: 21 02 85     ld   hl,$8502
302b: 3e 01        ld   a,$01
302d: cd 97 30     call $3097
3030: 21 03 85     ld   hl,$8503
3033: 3e 03        ld   a,$03
3035: cd 97 30     call $3097
3038: 21 04 85     ld   hl,$8504
303b: 3e 07        ld   a,$07
303d: cd 97 30     call $3097
3040: 21 01 84     ld   hl,$8401
3043: 06 00        ld   b,$00
3045: 36 00        ld   (hl),$00
3047: 23           inc  hl
3048: 10 fb        djnz $3045
304a: 21 01 84     ld   hl,$8401
304d: 22 e9 82     ld   ($82E9),hl
3050: 21 01 85     ld   hl,$8501
3053: 22 e2 82     ld   ($82E2),hl
3056: 21 18 00     ld   hl,$0018
3059: 22 f2 82     ld   ($82F2),hl
305c: 3e 00        ld   a,$00
305e: 32 f6 82     ld   ($82F6),a
3061: 3e 00        ld   a,$00
3063: 32 f7 82     ld   ($82F7),a
3066: 3e 00        ld   a,$00
3068: 32 f4 82     ld   ($82F4),a
306b: 3e 00        ld   a,$00
306d: 32 f8 82     ld   ($82F8),a
3070: 3e 00        ld   a,$00
3072: 32 f9 82     ld   ($82F9),a
3075: 3e 00        ld   a,$00
3077: 32 fe 82     ld   ($82FE),a
307a: 3e 00        ld   a,$00
307c: 32 fa 82     ld   ($82FA),a
307f: 3e 00        ld   a,$00
3081: 32 fb 82     ld   ($82FB),a
3084: 3e 00        ld   a,$00
3086: 32 fc 82     ld   ($82FC),a
3089: 3e ff        ld   a,$FF
308b: 32 fd 82     ld   ($82FD),a
308e: 3e 00        ld   a,$00
3090: 32 de 82     ld   ($82DE),a
3093: cd d7 30     call $30D7
3096: c9           ret
3097: 06 10        ld   b,$10
3099: 77           ld   (hl),a
309a: 23           inc  hl
309b: 23           inc  hl
309c: 23           inc  hl
309d: 23           inc  hl
309e: 10 f9        djnz $3099
30a0: c9           ret
30a1: 3e da        ld   a,$DA
30a3: 32 08 e0     ld   ($E008),a
30a6: 21 00 00     ld   hl,$0000
30a9: 22 00 e0     ld   ($E000),hl
30ac: 21 06 e0     ld   hl,$E006
30af: 36 00        ld   (hl),$00
30b1: 36 03        ld   (hl),$03
30b3: 36 00        ld   (hl),$00
30b5: 36 03        ld   (hl),$03
30b7: 36 00        ld   (hl),$00
30b9: 36 03        ld   (hl),$03
30bb: c9           ret
30bc: 3e da        ld   a,$DA
30be: 32 08 e0     ld   ($E008),a
30c1: 21 00 00     ld   hl,$0000
30c4: 22 00 e0     ld   ($E000),hl
30c7: 21 06 e0     ld   hl,$E006
30ca: 36 00        ld   (hl),$00
30cc: 36 aa        ld   (hl),$AA
30ce: 36 00        ld   (hl),$00
30d0: 36 55        ld   (hl),$55
30d2: 36 00        ld   (hl),$00
30d4: 36 ff        ld   (hl),$FF
30d6: c9           ret
30d7: cd bc 30     call $30BC
30da: c3 e0 30     jp   $30E0
30dd: cd a1 30     call $30A1
30e0: d3 00        out  ($00),a
30e2: 3e 00        ld   a,$00
30e4: 32 ef 82     ld   ($82EF),a
30e7: 3e 00        ld   a,$00
30e9: 32 e6 82     ld   ($82E6),a
30ec: 3e 00        ld   a,$00
30ee: 32 f5 82     ld   ($82F5),a
30f1: 21 8a 32     ld   hl,$328A
30f4: 11 ff 82     ld   de,$82FF
30f7: 01 00 01     ld   bc,$0100
30fa: ed b0        ldir
30fc: 2a e2 82     ld   hl,($82E2)
30ff: 22 e0 82     ld   ($82E0),hl
3102: 2a e9 82     ld   hl,($82E9)
3105: 22 e7 82     ld   ($82E7),hl
3108: 21 8a 32     ld   hl,$328A
310b: 22 e4 82     ld   ($82E4),hl
310e: 3e 40        ld   a,$40
3110: 32 eb 82     ld   ($82EB),a
3113: 3e 00        ld   a,$00
3115: 32 ed 82     ld   ($82ED),a
3118: 2a e0 82     ld   hl,($82E0)
311b: 3a ef 82     ld   a,($82EF)
311e: 47           ld   b,a
311f: 7e           ld   a,(hl)
3120: b7           or   a
3121: ca 2a 31     jp   z,$312A
3124: a0           and  b
3125: fe 01        cp   $01
3127: ca b7 31     jp   z,$31B7
312a: dd 2a e7 82  ld   ix,($82E7)
312e: dd 6e 00     ld   l,(ix+$00)
3131: dd 66 01     ld   h,(ix+$01)
3134: 29           add  hl,hl
3135: 7c           ld   a,h
3136: 32 f0 82     ld   ($82F0),a
3139: dd 6e 02     ld   l,(ix+$02)
313c: dd 66 03     ld   h,(ix+$03)
313f: 29           add  hl,hl
3140: 7c           ld   a,h
3141: 32 f1 82     ld   ($82F1),a
3144: cd 21 32     call $3221
3147: 3a eb 82     ld   a,($82EB)
314a: 47           ld   b,a
314b: 3a e6 82     ld   a,($82E6)
314e: 05           dec  b
314f: 80           add  a,b
3150: e6 3f        and  $3F
3152: 6f           ld   l,a
3153: 26 00        ld   h,$00
3155: 29           add  hl,hl
3156: 29           add  hl,hl
3157: 11 ff 82     ld   de,$82FF
315a: 19           add  hl,de
315b: 22 e4 82     ld   ($82E4),hl
315e: dd 2a e7 82  ld   ix,($82E7)
3162: fd 2a e4 82  ld   iy,($82E4)
3166: dd 6e 00     ld   l,(ix+$00)
3169: dd 66 01     ld   h,(ix+$01)
316c: fd 5e 00     ld   e,(iy+$00)
316f: fd 56 01     ld   d,(iy+$01)
3172: 19           add  hl,de
3173: dd 75 00     ld   (ix+$00),l
3176: dd 74 01     ld   (ix+$01),h
3179: ed 6a        adc  hl,hl
317b: ec 11 32     call pe,$3211
317e: 7c           ld   a,h
317f: 32 f0 82     ld   ($82F0),a
3182: dd 6e 02     ld   l,(ix+$02)
3185: dd 66 03     ld   h,(ix+$03)
3188: fd 5e 02     ld   e,(iy+$02)
318b: fd 56 03     ld   d,(iy+$03)
318e: 19           add  hl,de
318f: dd 75 02     ld   (ix+$02),l
3192: dd 74 03     ld   (ix+$03),h
3195: ed 6a        adc  hl,hl
3197: ec 11 32     call pe,$3211
319a: 7c           ld   a,h
319b: 32 f1 82     ld   ($82F1),a
319e: 3a fe 82     ld   a,($82FE)
31a1: b7           or   a
31a2: ca af 31     jp   z,$31AF
31a5: 21 10 00     ld   hl,$0010
31a8: 19           add  hl,de
31a9: fd 75 02     ld   (iy+$02),l
31ac: fd 74 03     ld   (iy+$03),h
31af: cd 21 32     call $3221
31b2: 3e ff        ld   a,$FF
31b4: 32 ed 82     ld   ($82ED),a
31b7: 11 04 00     ld   de,$0004
31ba: 2a e7 82     ld   hl,($82E7)
31bd: 19           add  hl,de
31be: 22 e7 82     ld   ($82E7),hl
31c1: 11 01 00     ld   de,$0001
31c4: 2a e0 82     ld   hl,($82E0)
31c7: 19           add  hl,de
31c8: 22 e0 82     ld   ($82E0),hl
31cb: 3a eb 82     ld   a,($82EB)
31ce: 3d           dec  a
31cf: 32 eb 82     ld   ($82EB),a
31d2: c2 18 31     jp   nz,$3118
31d5: 2a f2 82     ld   hl,($82F2)
31d8: 2b           dec  hl
31d9: 22 f2 82     ld   ($82F2),hl
31dc: 7d           ld   a,l
31dd: b4           or   h
31de: c8           ret  z
31df: 3a de 82     ld   a,($82DE)
31e2: b7           or   a
31e3: ca ef 31     jp   z,$31EF
31e6: 00           nop
31e7: 00           nop
31e8: 00           nop
31e9: cd 4f 0b     call $0B4F
31ec: cd df 2e     call $2EDF
31ef: 3a ed 82     ld   a,($82ED)
31f2: b7           or   a
31f3: ca 02 32     jp   z,$3202
31f6: 3a ef 82     ld   a,($82EF)
31f9: 3c           inc  a
31fa: e6 07        and  $07
31fc: 32 ef 82     ld   ($82EF),a
31ff: c3 fc 30     jp   $30FC
3202: 06 40        ld   b,$40
3204: 3e ff        ld   a,$FF
3206: 2a e2 82     ld   hl,($82E2)
3209: be           cp   (hl)
320a: c2 f6 31     jp   nz,$31F6
320d: 23           inc  hl
320e: 10 f9        djnz $3209
3210: c9           ret
3211: 3a f4 82     ld   a,($82F4)
3214: b7           or   a
3215: ca 19 32     jp   z,$3219
3218: c9           ret
3219: 2a e0 82     ld   hl,($82E0)
321c: 36 ff        ld   (hl),$FF
321e: 33           inc  sp
321f: 33           inc  sp
3220: c9           ret
3221: 21 ff 83     ld   hl,$83FF
3224: 3a f0 82     ld   a,($82F0)
3227: 86           add  a,(hl)
3228: 32 f0 82     ld   ($82F0),a
322b: 23           inc  hl
322c: 3a f1 82     ld   a,($82F1)
322f: 86           add  a,(hl)
3230: 32 f1 82     ld   ($82F1),a
3233: 3a fd 82     ld   a,($82FD)
3236: b7           or   a
3237: ca 6e 32     jp   z,$326E
323a: 3a fc 82     ld   a,($82FC)
323d: e6 03        and  $03
323f: fe 00        cp   $00
3241: ca 55 32     jp   z,$3255
3244: fe 01        cp   $01
3246: ca 5c 32     jp   z,$325C
3249: fe 02        cp   $02
324b: ca 63 32     jp   z,$3263
324e: 3a fc 82     ld   a,($82FC)
3251: 3c           inc  a
3252: 32 fc 82     ld   ($82FC),a
3255: 3e 01        ld   a,$01
3257: d3 50        out  ($50),a
3259: c3 67 32     jp   $3267
325c: 3e 12        ld   a,$12
325e: d3 50        out  ($50),a
3260: c3 67 32     jp   $3267
3263: 3e 24        ld   a,$24
3265: d3 50        out  ($50),a
3267: 3a fc 82     ld   a,($82FC)
326a: 3c           inc  a
326b: 32 fc 82     ld   ($82FC),a
326e: 2a f0 82     ld   hl,($82F0)
3271: 22 02 e0     ld   ($E002),hl
3274: 21 00 00     ld   hl,$0000
3277: 22 00 e0     ld   ($E000),hl
327a: 21 01 01     ld   hl,$0101
327d: 22 04 e0     ld   ($E004),hl
3280: 3a df 82     ld   a,($82DF)
3283: b7           or   a
3284: c2 25 e0     jp   nz,$E025
3287: c3 10 e0     jp   $E010
328a: 00           nop
328b: 00           nop
328c: 7f           ld   a,a
328d: 01 25 00     ld   bc,$0025
3290: 7e           ld   a,(hl)
3291: 01 4a 00     ld   bc,$004A
3294: 78           ld   a,b
3295: 01 6f 00     ld   bc,$006F
3298: 6f           ld   l,a
3299: 01 92 00     ld   bc,$0092
329c: 62           ld   h,d
329d: 01 b5 00     ld   bc,$00B5
32a0: 52           ld   d,d
32a1: 01 d5 00     ld   bc,$00D5
32a4: 3f           ccf
32a5: 01 f3 00     ld   bc,$00F3
32a8: 28 01        jr   z,$32AB
32aa: 0f           rrca
32ab: 01 0f 01     ld   bc,$010F
32ae: 28 01        jr   z,$32B1
32b0: f3           di
32b1: 00           nop
32b2: 3f           ccf
32b3: 01 d5 00     ld   bc,$00D5
32b6: 52           ld   d,d
32b7: 01 b5 00     ld   bc,$00B5
32ba: 62           ld   h,d
32bb: 01 92 00     ld   bc,$0092
32be: 6f           ld   l,a
32bf: 01 6f 00     ld   bc,$006F
32c2: 78           ld   a,b
32c3: 01 4a 00     ld   bc,$004A
32c6: 7e           ld   a,(hl)
32c7: 01 25 00     ld   bc,$0025
32ca: 80           add  a,b
32cb: 01 ff ff     ld   bc,$FFFF
32ce: 7e           ld   a,(hl)
32cf: 01 da ff     ld   bc,$FFDA
32d2: 78           ld   a,b
32d3: 01 b5 ff     ld   bc,$FFB5
32d6: 6f           ld   l,a
32d7: 01 90 ff     ld   bc,$FF90
32da: 62           ld   h,d
32db: 01 6d ff     ld   bc,$FF6D
32de: 52           ld   d,d
32df: 01 4a ff     ld   bc,$FF4A
32e2: 3f           ccf
32e3: 01 2a ff     ld   bc,$FF2A
32e6: 28 01        jr   z,$32E9
32e8: 0c           inc  c
32e9: ff           rst  $38
32ea: 0f           rrca
32eb: 01 f0 fe     ld   bc,$FEF0
32ee: f3           di
32ef: 00           nop
32f0: d7           rst  $10
32f1: fe d5        cp   $D5
32f3: 00           nop
32f4: c0           ret  nz
32f5: fe b5        cp   $B5
32f7: 00           nop
32f8: ad           xor  l
32f9: fe 92        cp   $92
32fb: 00           nop
32fc: 9d           sbc  a,l
32fd: fe 6f        cp   $6F
32ff: 00           nop
3300: 90           sub  b
3301: fe 4a        cp   $4A
3303: 00           nop
3304: 87           add  a,a
3305: fe 25        cp   $25
3307: 00           nop
3308: 81           add  a,c
3309: fe ff        cp   $FF
330b: ff           rst  $38
330c: 80           add  a,b
330d: fe da        cp   $DA
330f: ff           rst  $38
3310: 81           add  a,c
3311: fe b5        cp   $B5
3313: ff           rst  $38
3314: 87           add  a,a
3315: fe 90        cp   $90
3317: ff           rst  $38
3318: 90           sub  b
3319: fe 6d        cp   $6D
331b: ff           rst  $38
331c: 9d           sbc  a,l
331d: fe 4a        cp   $4A
331f: ff           rst  $38
3320: ad           xor  l
3321: fe 2a        cp   $2A
3323: ff           rst  $38
3324: c0           ret  nz
3325: fe 0c        cp   $0C
3327: ff           rst  $38
3328: d7           rst  $10
3329: fe f0        cp   $F0
332b: fe f0        cp   $F0
332d: fe d7        cp   $D7
332f: fe 0c        cp   $0C
3331: ff           rst  $38
3332: c0           ret  nz
3333: fe 2a        cp   $2A
3335: ff           rst  $38
3336: ad           xor  l
3337: fe 4a        cp   $4A
3339: ff           rst  $38
333a: 9d           sbc  a,l
333b: fe 6d        cp   $6D
333d: ff           rst  $38
333e: 90           sub  b
333f: fe 90        cp   $90
3341: ff           rst  $38
3342: 87           add  a,a
3343: fe b5        cp   $B5
3345: ff           rst  $38
3346: 81           add  a,c
3347: fe da        cp   $DA
3349: ff           rst  $38
334a: 80           add  a,b
334b: fe 00        cp   $00
334d: 00           nop
334e: 81           add  a,c
334f: fe 25        cp   $25
3351: 00           nop
3352: 87           add  a,a
3353: fe 4a        cp   $4A
3355: 00           nop
3356: 90           sub  b
3357: fe 6f        cp   $6F
3359: 00           nop
335a: 9d           sbc  a,l
335b: fe 92        cp   $92
335d: 00           nop
335e: ad           xor  l
335f: fe b5        cp   $B5
3361: 00           nop
3362: c0           ret  nz
3363: fe d5        cp   $D5
3365: 00           nop
3366: d7           rst  $10
3367: fe f3        cp   $F3
3369: 00           nop
336a: f0           ret  p
336b: fe 0f        cp   $0F
336d: 01 0c ff     ld   bc,$FF0C
3370: 28 01        jr   z,$3373
3372: 2a ff 3f     ld   hl,($3FFF)
3375: 01 4a ff     ld   bc,$FF4A
3378: 52           ld   d,d
3379: 01 6d ff     ld   bc,$FF6D
337c: 62           ld   h,d
337d: 01 90 ff     ld   bc,$FF90
3380: 6f           ld   l,a
3381: 01 b5 ff     ld   bc,$FFB5
3384: 78           ld   a,b
3385: 01 da ff     ld   bc,$FFDA
3388: 7e           ld   a,(hl)
3389: 01 2a 8c     ld   bc,$8C2A
338c: e0           ret  po
338d: 22 02 e0     ld   ($E002),hl
3390: 2a 02 e0     ld   hl,($E002)
3393: 22 34 86     ld   ($8634),hl
3396: cd 12 34     call $3412
3399: 3a 8c 82     ld   a,($828C)
339c: 6f           ld   l,a
339d: 26 00        ld   h,$00
339f: 29           add  hl,hl
33a0: 11 e2 33     ld   de,$33E2
33a3: 19           add  hl,de
33a4: 5e           ld   e,(hl)
33a5: 23           inc  hl
33a6: 56           ld   d,(hl)
33a7: eb           ex   de,hl
33a8: fd 2a 8c e0  ld   iy,($E08C)
33ac: 3e 27        ld   a,$27
33ae: d3 50        out  ($50),a
33b0: cd 32 17     call $1732
33b3: 3a b5 82     ld   a,($82B5)
33b6: b7           or   a
33b7: c2 e1 33     jp   nz,$33E1
33ba: 3a 8c 82     ld   a,($828C)
33bd: 6f           ld   l,a
33be: 26 00        ld   h,$00
33c0: 29           add  hl,hl
33c1: 11 ec 33     ld   de,$33EC
33c4: 19           add  hl,de
33c5: 5e           ld   e,(hl)
33c6: 23           inc  hl
33c7: 56           ld   d,(hl)
33c8: 3a b7 82     ld   a,($82B7)
33cb: cb 47        bit  0,a
33cd: c2 d7 33     jp   nz,$33D7
33d0: dd 21 bc 82  ld   ix,$82BC
33d4: c3 db 33     jp   $33DB
33d7: dd 21 c5 82  ld   ix,$82C5
33db: cd 49 39     call $3949
33de: cd 31 2a     call $2A31
33e1: c9           ret
33e2: f6 33        or   $33
33e4: fb           ei
33e5: 33           inc  sp
33e6: 00           nop
33e7: 34           inc  (hl)
33e8: 06 34        ld   b,$34
33ea: 0c           inc  c
33eb: 34           inc  (hl)
33ec: 64           ld   h,h
33ed: 00           nop
33ee: f4 01 e8     call p,$E801
33f1: 03           inc  bc
33f2: d0           ret  nc
33f3: 07           rlca
33f4: 88           adc  a,b
33f5: 13           inc  de
33f6: 24           inc  h
33f7: 31 30 30     ld   sp,$3030
33fa: 00           nop
33fb: 24           inc  h
33fc: 35           dec  (hl)
33fd: 30 30        jr   nc,$342F
33ff: 00           nop
3400: 24           inc  h
3401: 31 30 30     ld   sp,$3030
3404: 30 00        jr   nc,$3406
3406: 24           inc  h
3407: 32 30 30     ld   ($3030),a
340a: 30 00        jr   nc,$340C
340c: 24           inc  h
340d: 35           dec  (hl)
340e: 30 30        jr   nc,$3440
3410: 30 00        jr   nc,$3412
3412: 11 41 85     ld   de,$8541
3415: cd df 16     call $16DF
3418: cd 22 34     call $3422
341b: cd d5 16     call $16D5
341e: cd 22 34     call $3422
3421: c9           ret
3422: 2a 34 86     ld   hl,($8634)
3425: 22 32 86     ld   ($8632),hl
3428: 3e 08        ld   a,$08
342a: 32 31 86     ld   ($8631),a
342d: 2a 32 86     ld   hl,($8632)
3430: cd 48 34     call $3448
3433: 2a 32 86     ld   hl,($8632)
3436: 01 20 00     ld   bc,$0020
3439: 09           add  hl,bc
343a: 22 32 86     ld   ($8632),hl
343d: 3a 31 86     ld   a,($8631)
3440: 3d           dec  a
3441: 32 31 86     ld   ($8631),a
3444: c2 2d 34     jp   nz,$342D
3447: c9           ret
3448: 01 05 00     ld   bc,$0005
344b: 3e 01        ld   a,$01
344d: d3 50        out  ($50),a
344f: e5           push hl
3450: c5           push bc
3451: ed b0        ldir
3453: c1           pop  bc
3454: e1           pop  hl
3455: 3e 12        ld   a,$12
3457: d3 50        out  ($50),a
3459: e5           push hl
345a: c5           push bc
345b: ed b0        ldir
345d: c1           pop  bc
345e: e1           pop  hl
345f: 3e 24        ld   a,$24
3461: d3 50        out  ($50),a
3463: e5           push hl
3464: c5           push bc
3465: ed b0        ldir
3467: c1           pop  bc
3468: e1           pop  hl
3469: c9           ret
346a: 21 41 85     ld   hl,$8541
346d: cd df 16     call $16DF
3470: cd 7a 34     call $347A
3473: cd d5 16     call $16D5
3476: cd 7a 34     call $347A
3479: c9           ret
347a: e5           push hl
347b: 2a 34 86     ld   hl,($8634)
347e: 22 32 86     ld   ($8632),hl
3481: e1           pop  hl
3482: 3e 08        ld   a,$08
3484: 32 31 86     ld   ($8631),a
3487: ed 5b 32 86  ld   de,($8632)
348b: cd a5 34     call $34A5
348e: e5           push hl
348f: 2a 32 86     ld   hl,($8632)
3492: 01 20 00     ld   bc,$0020
3495: 09           add  hl,bc
3496: 22 32 86     ld   ($8632),hl
3499: e1           pop  hl
349a: 3a 31 86     ld   a,($8631)
349d: 3d           dec  a
349e: 32 31 86     ld   ($8631),a
34a1: c2 87 34     jp   nz,$3487
34a4: c9           ret
34a5: 01 05 00     ld   bc,$0005
34a8: 3e 01        ld   a,$01
34aa: d3 50        out  ($50),a
34ac: d5           push de
34ad: c5           push bc
34ae: ed b0        ldir
34b0: c1           pop  bc
34b1: d1           pop  de
34b2: 3e 12        ld   a,$12
34b4: d3 50        out  ($50),a
34b6: d5           push de
34b7: c5           push bc
34b8: ed b0        ldir
34ba: c1           pop  bc
34bb: d1           pop  de
34bc: 3e 24        ld   a,$24
34be: d3 50        out  ($50),a
34c0: d5           push de
34c1: c5           push bc
34c2: ed b0        ldir
34c4: c1           pop  bc
34c5: d1           pop  de
34c6: c9           ret
34c7: c9           ret
34c8: 3e ff        ld   a,$FF
34ca: 32 39 86     ld   ($8639),a
34cd: 3e 07        ld   a,$07
34cf: d3 40        out  ($40),a
34d1: 3e f1        ld   a,$F1
34d3: d3 41        out  ($41),a
34d5: 3e 09        ld   a,$09
34d7: d3 40        out  ($40),a
34d9: 3e 0f        ld   a,$0F
34db: d3 41        out  ($41),a
34dd: 21 64 00     ld   hl,$0064
34e0: 22 3a 86     ld   ($863A),hl
34e3: c3 f3 34     jp   $34F3
34e6: 3e 00        ld   a,$00
34e8: 32 39 86     ld   ($8639),a
34eb: 3e 09        ld   a,$09
34ed: d3 40        out  ($40),a
34ef: 3e 00        ld   a,$00
34f1: d3 41        out  ($41),a
34f3: 3a 39 86     ld   a,($8639)
34f6: b7           or   a
34f7: c8           ret  z
34f8: 3e 02        ld   a,$02
34fa: d3 40        out  ($40),a
34fc: 3a 3a 86     ld   a,($863A)
34ff: d3 41        out  ($41),a
3501: 3e 03        ld   a,$03
3503: d3 40        out  ($40),a
3505: 3a 3b 86     ld   a,($863B)
3508: d3 41        out  ($41),a
350a: 2a 3a 86     ld   hl,($863A)
350d: 23           inc  hl
350e: 22 3a 86     ld   ($863A),hl
3511: 7c           ld   a,h
3512: fe 20        cp   $20
3514: ca e6 34     jp   z,$34E6
3517: c9           ret
3518: 3e ff        ld   a,$FF
351a: 32 40 86     ld   ($8640),a
351d: 3e 07        ld   a,$07
351f: d3 40        out  ($40),a
3521: 3e f1        ld   a,$F1
3523: d3 41        out  ($41),a
3525: 3e 0a        ld   a,$0A
3527: d3 40        out  ($40),a
3529: 3e 0f        ld   a,$0F
352b: d3 41        out  ($41),a
352d: 21 01 00     ld   hl,$0001
3530: 22 3d 86     ld   ($863D),hl
3533: 3e 00        ld   a,$00
3535: 32 3c 86     ld   ($863C),a
3538: 3e 1e        ld   a,$1E
353a: 32 3f 86     ld   ($863F),a
353d: c3 4d 35     jp   $354D
3540: 3e 00        ld   a,$00
3542: 32 40 86     ld   ($8640),a
3545: 3e 0a        ld   a,$0A
3547: d3 40        out  ($40),a
3549: 3e 00        ld   a,$00
354b: d3 41        out  ($41),a
354d: 3a 40 86     ld   a,($8640)
3550: b7           or   a
3551: c8           ret  z
3552: 3a 3c 86     ld   a,($863C)
3555: b7           or   a
3556: c2 8c 35     jp   nz,$358C
3559: 3e 04        ld   a,$04
355b: d3 40        out  ($40),a
355d: 3a 3d 86     ld   a,($863D)
3560: d3 41        out  ($41),a
3562: 3e 05        ld   a,$05
3564: d3 40        out  ($40),a
3566: 3a 3e 86     ld   a,($863E)
3569: d3 41        out  ($41),a
356b: 3a 3f 86     ld   a,($863F)
356e: 3d           dec  a
356f: 32 3f 86     ld   ($863F),a
3572: ca 40 35     jp   z,$3540
3575: 11 0f 00     ld   de,$000F
3578: 2a 3d 86     ld   hl,($863D)
357b: 19           add  hl,de
357c: 22 3d 86     ld   ($863D),hl
357f: 7d           ld   a,l
3580: fe 6a        cp   $6A
3582: ca 86 35     jp   z,$3586
3585: c9           ret
3586: 3e ff        ld   a,$FF
3588: 32 3c 86     ld   ($863C),a
358b: c9           ret
358c: 3e 04        ld   a,$04
358e: d3 40        out  ($40),a
3590: 3a 3d 86     ld   a,($863D)
3593: d3 41        out  ($41),a
3595: 3e 05        ld   a,$05
3597: d3 40        out  ($40),a
3599: 3a 3e 86     ld   a,($863E)
359c: d3 41        out  ($41),a
359e: 3a 3f 86     ld   a,($863F)
35a1: 3d           dec  a
35a2: 32 3f 86     ld   ($863F),a
35a5: ca 40 35     jp   z,$3540
35a8: 11 f1 ff     ld   de,$FFF1
35ab: 2a 3d 86     ld   hl,($863D)
35ae: 19           add  hl,de
35af: 22 3d 86     ld   ($863D),hl
35b2: 7d           ld   a,l
35b3: fe 01        cp   $01
35b5: ca b9 35     jp   z,$35B9
35b8: c9           ret
35b9: 3e 00        ld   a,$00
35bb: 32 3c 86     ld   ($863C),a
35be: c9           ret
35bf: cd 89 36     call $3689
35c2: 3e 08        ld   a,$08
35c4: d3 40        out  ($40),a
35c6: 3e 10        ld   a,$10
35c8: d3 41        out  ($41),a
35ca: 3e 07        ld   a,$07
35cc: d3 40        out  ($40),a
35ce: 3e f1        ld   a,$F1
35d0: d3 41        out  ($41),a
35d2: 3e 06        ld   a,$06
35d4: d3 40        out  ($40),a
35d6: 3e 01        ld   a,$01
35d8: d3 41        out  ($41),a
35da: 3e 0c        ld   a,$0C
35dc: d3 40        out  ($40),a
35de: 3e 02        ld   a,$02
35e0: d3 41        out  ($41),a
35e2: 3e 0b        ld   a,$0B
35e4: d3 40        out  ($40),a
35e6: 3e 80        ld   a,$80
35e8: d3 41        out  ($41),a
35ea: 3e 0d        ld   a,$0D
35ec: d3 40        out  ($40),a
35ee: 3e 04        ld   a,$04
35f0: d3 41        out  ($41),a
35f2: c9           ret
35f3: 3e 07        ld   a,$07
35f5: d3 42        out  ($42),a
35f7: 3e fe        ld   a,$FE
35f9: d3 43        out  ($43),a
35fb: 3e 08        ld   a,$08
35fd: d3 42        out  ($42),a
35ff: 3e 0a        ld   a,$0A
3601: d3 43        out  ($43),a
3603: 3e 01        ld   a,$01
3605: d3 42        out  ($42),a
3607: 3e 00        ld   a,$00
3609: d3 43        out  ($43),a
360b: 3e 00        ld   a,$00
360d: d3 42        out  ($42),a
360f: 3e 8b        ld   a,$8B
3611: d3 43        out  ($43),a
3613: 3e 16        ld   a,$16
3615: 32 37 86     ld   ($8637),a
3618: 3e 00        ld   a,$00
361a: 32 36 86     ld   ($8636),a
361d: c9           ret
361e: 3e 08        ld   a,$08
3620: d3 42        out  ($42),a
3622: 3e 00        ld   a,$00
3624: d3 43        out  ($43),a
3626: c9           ret
3627: cd 97 36     call $3697
362a: cd 4d 35     call $354D
362d: cd f3 34     call $34F3
3630: 3a 37 86     ld   a,($8637)
3633: 3d           dec  a
3634: 32 37 86     ld   ($8637),a
3637: ca 3b 36     jp   z,$363B
363a: c9           ret
363b: 3e 16        ld   a,$16
363d: 32 37 86     ld   ($8637),a
3640: 3a 36 86     ld   a,($8636)
3643: b7           or   a
3644: c2 5d 36     jp   nz,$365D
3647: 3e 01        ld   a,$01
3649: d3 42        out  ($42),a
364b: 3e 01        ld   a,$01
364d: d3 43        out  ($43),a
364f: 3e 00        ld   a,$00
3651: d3 42        out  ($42),a
3653: 3e 4e        ld   a,$4E
3655: d3 43        out  ($43),a
3657: 3e ff        ld   a,$FF
3659: 32 36 86     ld   ($8636),a
365c: c9           ret
365d: 3e 01        ld   a,$01
365f: d3 42        out  ($42),a
3661: 3e 00        ld   a,$00
3663: d3 43        out  ($43),a
3665: 3e 00        ld   a,$00
3667: d3 42        out  ($42),a
3669: 3e 8b        ld   a,$8B
366b: d3 43        out  ($43),a
366d: 3e 00        ld   a,$00
366f: 32 36 86     ld   ($8636),a
3672: c9           ret
3673: 3e 07        ld   a,$07
3675: d3 42        out  ($42),a
3677: 3e fc        ld   a,$FC
3679: d3 43        out  ($43),a
367b: 3e 09        ld   a,$09
367d: d3 42        out  ($42),a
367f: 3e 0a        ld   a,$0A
3681: d3 43        out  ($43),a
3683: 3e 20        ld   a,$20
3685: 32 38 86     ld   ($8638),a
3688: c9           ret
3689: 3e 09        ld   a,$09
368b: d3 42        out  ($42),a
368d: 3e 00        ld   a,$00
368f: d3 43        out  ($43),a
3691: 3e 00        ld   a,$00
3693: 32 38 86     ld   ($8638),a
3696: c9           ret
3697: 3a 38 86     ld   a,($8638)
369a: b7           or   a
369b: c8           ret  z
369c: 3a 38 86     ld   a,($8638)
369f: 3d           dec  a
36a0: 32 38 86     ld   ($8638),a
36a3: ca 89 36     jp   z,$3689
36a6: cb 57        bit  2,a
36a8: c2 bc 36     jp   nz,$36BC
36ab: 3e 03        ld   a,$03
36ad: d3 42        out  ($42),a
36af: 3e 01        ld   a,$01
36b1: d3 43        out  ($43),a
36b3: 3e 02        ld   a,$02
36b5: d3 42        out  ($42),a
36b7: 3e 4e        ld   a,$4E
36b9: d3 43        out  ($43),a
36bb: c9           ret
36bc: 3e 03        ld   a,$03
36be: d3 42        out  ($42),a
36c0: 3e 00        ld   a,$00
36c2: d3 43        out  ($43),a
36c4: 3e 02        ld   a,$02
36c6: d3 42        out  ($42),a
36c8: 3e 8b        ld   a,$8B
36ca: d3 43        out  ($43),a
36cc: c9           ret
36cd: 06 10        ld   b,$10
36cf: 78           ld   a,b
36d0: d3 40        out  ($40),a
36d2: af           xor  a
36d3: d3 41        out  ($41),a
36d5: 78           ld   a,b
36d6: d3 42        out  ($42),a
36d8: af           xor  a
36d9: d3 43        out  ($43),a
36db: 10 f2        djnz $36CF
36dd: 3e 07        ld   a,$07
36df: d3 40        out  ($40),a
36e1: 3e ff        ld   a,$FF
36e3: d3 41        out  ($41),a
36e5: 3e 07        ld   a,$07
36e7: d3 42        out  ($42),a
36e9: 3e ff        ld   a,$FF
36eb: d3 43        out  ($43),a
36ed: 3e 00        ld   a,$00
36ef: 32 39 86     ld   ($8639),a
36f2: 3e 00        ld   a,$00
36f4: 32 40 86     ld   ($8640),a
36f7: c9           ret
36f8: d3 00        out  ($00),a
36fa: 3e 00        ld   a,$00
36fc: 32 43 86     ld   ($8643),a
36ff: 3e 07        ld   a,$07
3701: 32 44 86     ld   ($8644),a
3704: 3e 00        ld   a,$00
3706: 32 68 86     ld   ($8668),a
3709: cd 68 37     call $3768
370c: dd 21 48 86  ld   ix,$8648
3710: dd 22 45 86  ld   ($8645),ix
3714: 3e 00        ld   a,$00
3716: 32 47 86     ld   ($8647),a
3719: e5           push hl
371a: e5           push hl
371b: 7e           ld   a,(hl)
371c: b7           or   a
371d: ca 34 37     jp   z,$3734
3720: 47           ld   b,a
3721: 3a 47 86     ld   a,($8647)
3724: 3c           inc  a
3725: 32 47 86     ld   ($8647),a
3728: 78           ld   a,b
3729: cd b6 0b     call $0BB6
372c: cd 8d 37     call $378D
372f: e1           pop  hl
3730: 23           inc  hl
3731: c3 1a 37     jp   $371A
3734: cd 4e 37     call $374E
3737: cd 68 37     call $3768
373a: 3a 43 86     ld   a,($8643)
373d: 3c           inc  a
373e: fe 08        cp   $08
3740: ca 4b 37     jp   z,$374B
3743: 32 43 86     ld   ($8643),a
3746: e1           pop  hl
3747: e1           pop  hl
3748: c3 0c 37     jp   $370C
374b: e1           pop  hl
374c: e1           pop  hl
374d: c9           ret
374e: 3a 42 86     ld   a,($8642)
3751: f5           push af
3752: fd e5        push iy
3754: d1           pop  de
3755: 21 48 86     ld   hl,$8648
3758: 01 20 00     ld   bc,$0020
375b: d3 00        out  ($00),a
375d: ed b0        ldir
375f: d5           push de
3760: fd e1        pop  iy
3762: f1           pop  af
3763: 3d           dec  a
3764: c2 51 37     jp   nz,$3751
3767: c9           ret
3768: e5           push hl
3769: 21 48 86     ld   hl,$8648
376c: 06 20        ld   b,$20
376e: af           xor  a
376f: 77           ld   (hl),a
3770: 23           inc  hl
3771: 10 fc        djnz $376F
3773: e1           pop  hl
3774: c9           ret
3775: c5           push bc
3776: 47           ld   b,a
3777: 04           inc  b
3778: af           xor  a
3779: 3e 01        ld   a,$01
377b: 05           dec  b
377c: ca 83 37     jp   z,$3783
377f: 17           rla
3780: c3 7b 37     jp   $377B
3783: 47           ld   b,a
3784: 3a 68 86     ld   a,($8668)
3787: b0           or   b
3788: 32 68 86     ld   ($8668),a
378b: c1           pop  bc
378c: c9           ret
378d: 0e 08        ld   c,$08
378f: fd e5        push iy
3791: af           xor  a
3792: 57           ld   d,a
3793: 3a 43 86     ld   a,($8643)
3796: 5f           ld   e,a
3797: dd 19        add  ix,de
3799: dd 7e 00     ld   a,(ix+$00)
379c: 17           rla
379d: da d7 37     jp   c,$37D7
37a0: cd aa 37     call $37AA
37a3: 0d           dec  c
37a4: c2 9c 37     jp   nz,$379C
37a7: fd e1        pop  iy
37a9: c9           ret
37aa: f5           push af
37ab: 3a 41 86     ld   a,($8641)
37ae: 47           ld   b,a
37af: 3a 44 86     ld   a,($8644)
37b2: 3d           dec  a
37b3: fe ff        cp   $FF
37b5: cc bf 37     call z,$37BF
37b8: 32 44 86     ld   ($8644),a
37bb: 10 f2        djnz $37AF
37bd: f1           pop  af
37be: c9           ret
37bf: fd 2a 45 86  ld   iy,($8645)
37c3: 3a 68 86     ld   a,($8668)
37c6: fd 77 00     ld   (iy+$00),a
37c9: fd 23        inc  iy
37cb: fd 22 45 86  ld   ($8645),iy
37cf: 3e 00        ld   a,$00
37d1: 32 68 86     ld   ($8668),a
37d4: 3e 07        ld   a,$07
37d6: c9           ret
37d7: f5           push af
37d8: 3a 41 86     ld   a,($8641)
37db: 47           ld   b,a
37dc: 3a 44 86     ld   a,($8644)
37df: 57           ld   d,a
37e0: cd 75 37     call $3775
37e3: 15           dec  d
37e4: 7a           ld   a,d
37e5: fe ff        cp   $FF
37e7: cc bf 37     call z,$37BF
37ea: 32 44 86     ld   ($8644),a
37ed: 10 ed        djnz $37DC
37ef: f1           pop  af
37f0: c3 a3 37     jp   $37A3
37f3: d3 00        out  ($00),a
37f5: c5           push bc
37f6: e5           push hl
37f7: 06 20        ld   b,$20
37f9: 21 95 82     ld   hl,$8295
37fc: af           xor  a
37fd: 77           ld   (hl),a
37fe: 23           inc  hl
37ff: 10 fc        djnz $37FD
3801: e1           pop  hl
3802: c1           pop  bc
3803: c9           ret
3804: dd e5        push ix
3806: e5           push hl
3807: dd 21 95 82  ld   ix,$8295
380b: dd 7e 00     ld   a,(ix+$00)
380e: b7           or   a
380f: ca 17 38     jp   z,$3817
3812: dd 23        inc  ix
3814: c3 0b 38     jp   $380B
3817: 7e           ld   a,(hl)
3818: b7           or   a
3819: ca 25 38     jp   z,$3825
381c: dd 77 00     ld   (ix+$00),a
381f: dd 23        inc  ix
3821: 23           inc  hl
3822: c3 17 38     jp   $3817
3825: e1           pop  hl
3826: dd e1        pop  ix
3828: c9           ret
3829: 2a 87 86     ld   hl,($8687)
382c: 3a 89 86     ld   a,($8689)
382f: 5f           ld   e,a
3830: 16 00        ld   d,$00
3832: 19           add  hl,de
3833: dd 7e 01     ld   a,(ix+$01)
3836: 96           sub  (hl)
3837: ca 3b 38     jp   z,$383B
383a: c9           ret
383b: 21 6d 38     ld   hl,$386D
383e: 3a 0a 80     ld   a,($800A)
3841: e6 03        and  $03
3843: 5f           ld   e,a
3844: 16 00        ld   d,$00
3846: 19           add  hl,de
3847: 46           ld   b,(hl)
3848: 3a 89 86     ld   a,($8689)
384b: 3c           inc  a
384c: 32 89 86     ld   ($8689),a
384f: b8           cp   b
3850: cc 71 38     call z,$3871
3853: 3a b7 82     ld   a,($82B7)
3856: cb 47        bit  0,a
3858: c2 64 38     jp   nz,$3864
385b: 3a 89 86     ld   a,($8689)
385e: 32 8a 86     ld   ($868A),a
3861: c3 77 38     jp   $3877
3864: 3a 89 86     ld   a,($8689)
3867: 32 8b 86     ld   ($868B),a
386a: c3 77 38     jp   $3877
386d: 0a           ld   a,(bc)
386e: 05           dec  b
386f: 0a           ld   a,(bc)
3870: 05           dec  b
3871: 3e 00        ld   a,$00
3873: 32 89 86     ld   ($8689),a
3876: c9           ret
3877: 3a 0a 80     ld   a,($800A)
387a: cb 5f        bit  3,a
387c: c8           ret  z
387d: 3a 0a 80     ld   a,($800A)
3880: cb 57        bit  2,a
3882: c2 ab 38     jp   nz,$38AB
3885: 3a b7 82     ld   a,($82B7)
3888: cb 47        bit  0,a
388a: c2 9c 38     jp   nz,$389C
388d: 3a 75 82     ld   a,($8275)
3890: 3c           inc  a
3891: fe 08        cp   $08
3893: ca d7 38     jp   z,$38D7
3896: 32 75 82     ld   ($8275),a
3899: c3 d1 38     jp   $38D1
389c: 3a 76 82     ld   a,($8276)
389f: 3c           inc  a
38a0: fe 08        cp   $08
38a2: ca d7 38     jp   z,$38D7
38a5: 32 76 82     ld   ($8276),a
38a8: c3 d1 38     jp   $38D1
38ab: 3a b7 82     ld   a,($82B7)
38ae: cb 47        bit  0,a
38b0: c2 c2 38     jp   nz,$38C2
38b3: 3a 8c 86     ld   a,($868C)
38b6: b7           or   a
38b7: c2 d7 38     jp   nz,$38D7
38ba: 3e ff        ld   a,$FF
38bc: 32 8c 86     ld   ($868C),a
38bf: c3 85 38     jp   $3885
38c2: 3a 8d 86     ld   a,($868D)
38c5: b7           or   a
38c6: c2 d7 38     jp   nz,$38D7
38c9: 3e ff        ld   a,$FF
38cb: 32 8d 86     ld   ($868D),a
38ce: c3 85 38     jp   $3885
38d1: cd f5 2a     call $2AF5
38d4: cd 18 35     call $3518
38d7: c9           ret
38d8: 3a 0a 80     ld   a,($800A)
38db: cb 5f        bit  3,a
38dd: c8           ret  z
38de: cd b5 39     call $39B5
38e1: 3a 0a 80     ld   a,($800A)
38e4: cb 57        bit  2,a
38e6: c2 31 39     jp   nz,$3931
38e9: 21 1c 3a     ld   hl,$3A1C
38ec: 11 69 86     ld   de,$8669
38ef: 01 0d 00     ld   bc,$000D
38f2: ed b0        ldir
38f4: 2a 87 86     ld   hl,($8687)
38f7: 3a 89 86     ld   a,($8689)
38fa: 5f           ld   e,a
38fb: 16 00        ld   d,$00
38fd: 19           add  hl,de
38fe: 7e           ld   a,(hl)
38ff: fe 30        cp   $30
3901: ca 1c 39     jp   z,$391C
3904: 32 6a 86     ld   ($866A),a
3907: 3e 26        ld   a,$26
3909: d3 50        out  ($50),a
390b: 21 07 3a     ld   hl,$3A07
390e: cd 84 0b     call $0B84
3911: 21 69 86     ld   hl,$8669
3914: 3e 13        ld   a,$13
3916: d3 50        out  ($50),a
3918: cd 84 0b     call $0B84
391b: c9           ret
391c: 3e 26        ld   a,$26
391e: d3 50        out  ($50),a
3920: 21 07 3a     ld   hl,$3A07
3923: cd 84 0b     call $0B84
3926: 21 28 3a     ld   hl,$3A28
3929: 3e 13        ld   a,$13
392b: d3 50        out  ($50),a
392d: cd 84 0b     call $0B84
3930: c9           ret
3931: 3a b7 82     ld   a,($82B7)
3934: cb 47        bit  0,a
3936: c2 41 39     jp   nz,$3941
3939: 3a 8c 86     ld   a,($868C)
393c: b7           or   a
393d: c0           ret  nz
393e: c3 e9 38     jp   $38E9
3941: 3a 8d 86     ld   a,($868D)
3944: b7           or   a
3945: c0           ret  nz
3946: c3 e9 38     jp   $38E9
3949: 21 77 86     ld   hl,$8677
394c: cd 7e 0a     call $0A7E
394f: fd 21 77 86  ld   iy,$8677
3953: fd 36 06 00  ld   (iy+$06),$00
3957: cd 5b 39     call $395B
395a: c9           ret
395b: dd e5        push ix
395d: 06 06        ld   b,$06
395f: 1e 00        ld   e,$00
3961: 37           scf
3962: 3f           ccf
3963: fd 56 05     ld   d,(iy+$05)
3966: dd 7e 05     ld   a,(ix+$05)
3969: de 30        sbc  a,$30
396b: 82           add  a,d
396c: 83           add  a,e
396d: fe 3a        cp   $3A
396f: d2 7a 39     jp   nc,$397A
3972: dd 77 05     ld   (ix+$05),a
3975: 1e 00        ld   e,$00
3977: c3 81 39     jp   $3981
397a: 1e 01        ld   e,$01
397c: de 0a        sbc  a,$0A
397e: dd 77 05     ld   (ix+$05),a
3981: dd 2b        dec  ix
3983: fd 2b        dec  iy
3985: 10 da        djnz $3961
3987: dd e1        pop  ix
3989: dd e5        push ix
398b: fd e5        push iy
398d: e5           push hl
398e: d5           push de
398f: c5           push bc
3990: cd 29 38     call $3829
3993: c1           pop  bc
3994: d1           pop  de
3995: e1           pop  hl
3996: fd e1        pop  iy
3998: dd e1        pop  ix
399a: c9           ret
399b: 3e 00        ld   a,$00
399d: 32 8a 86     ld   ($868A),a
39a0: 3e 00        ld   a,$00
39a2: 32 8b 86     ld   ($868B),a
39a5: 3e 00        ld   a,$00
39a7: 32 89 86     ld   ($8689),a
39aa: 3e 00        ld   a,$00
39ac: 32 8c 86     ld   ($868C),a
39af: 3e 00        ld   a,$00
39b1: 32 8d 86     ld   ($868D),a
39b4: c9           ret
39b5: 3a b7 82     ld   a,($82B7)
39b8: cb 47        bit  0,a
39ba: c2 c6 39     jp   nz,$39C6
39bd: 3a 8a 86     ld   a,($868A)
39c0: 32 89 86     ld   ($8689),a
39c3: c3 cc 39     jp   $39CC
39c6: 3a 8b 86     ld   a,($868B)
39c9: 32 89 86     ld   ($8689),a
39cc: 11 e1 39     ld   de,$39E1
39cf: 3a 0a 80     ld   a,($800A)
39d2: e6 03        and  $03
39d4: 6f           ld   l,a
39d5: 26 00        ld   h,$00
39d7: 29           add  hl,hl
39d8: 19           add  hl,de
39d9: 5e           ld   e,(hl)
39da: 23           inc  hl
39db: 56           ld   d,(hl)
39dc: ed 53 87 86  ld   ($8687),de
39e0: c9           ret
39e1: e9           jp   (hl)
39e2: 39           add  hl,sp
39e3: f3           di
39e4: 39           add  hl,sp
39e5: f8           ret  m
39e6: 39           add  hl,sp
39e7: 02           ld   (bc),a
39e8: 3a 31 32     ld   a,($3231)
39eb: 33           inc  sp
39ec: 34           inc  (hl)
39ed: 35           dec  (hl)
39ee: 36 37        ld   (hl),$37
39f0: 38 39        jr   c,$3A2B
39f2: 30 32        jr   nc,$3A26
39f4: 34           inc  (hl)
39f5: 36 38        ld   (hl),$38
39f7: 30 33        jr   nc,$3A2C
39f9: 36 39        ld   (hl),$39
39fb: 32 35 38     ld   ($3835),a
39fe: 31 34 37     ld   sp,$3734
3a01: 30 34        jr   nc,$3A37
3a03: 38 32        jr   c,$3A37
3a05: 36 30        ld   (hl),$30
3a07: 20 20        jr   nz,$3A29
3a09: 4e           ld   c,(hl)
3a0a: 45           ld   b,l
3a0b: 58           ld   e,b
3a0c: 54           ld   d,h
3a0d: 20 42        jr   nz,$3A51
3a0f: 4f           ld   c,a
3a10: 4e           ld   c,(hl)
3a11: 55           ld   d,l
3a12: 53           ld   d,e
3a13: 20 43        jr   nz,$3A58
3a15: 41           ld   b,c
3a16: 52           ld   d,d
3a17: 20 41        jr   nz,$3A5A
3a19: 54           ld   d,h
3a1a: 20 00        jr   nz,$3A1C
3a1c: 24           inc  h
3a1d: 3f           ccf
3a1e: 30 2c        jr   nc,$3A4C
3a20: 30 30        jr   nc,$3A52
3a22: 30 0d        jr   nc,$3A31
3a24: 0a           ld   a,(bc)
3a25: 0d           dec  c
3a26: 0a           ld   a,(bc)
3a27: 00           nop
3a28: 24           inc  h
3a29: 31 30 30     ld   sp,$3030
3a2c: 2c           inc  l
3a2d: 30 30        jr   nc,$3A5F
3a2f: 30 0d        jr   nc,$3A3E
3a31: 0a           ld   a,(bc)
3a32: 0d           dec  c
3a33: 0a           ld   a,(bc)
3a34: 00           nop
3a35: 3a b7 82     ld   a,($82B7)
3a38: cb 47        bit  0,a
3a3a: c2 46 3a     jp   nz,$3A46
3a3d: 3a 3a 81     ld   a,($813A)
3a40: 32 8b 82     ld   ($828B),a
3a43: c3 4c 3a     jp   $3A4C
3a46: 3a 3b 81     ld   a,($813B)
3a49: 32 8b 82     ld   ($828B),a
3a4c: 3a 8b 82     ld   a,($828B)
3a4f: cb 5f        bit  3,a
3a51: c2 6c 3a     jp   nz,$3A6C
3a54: 3a 8b 82     ld   a,($828B)
3a57: 6f           ld   l,a
3a58: 26 00        ld   h,$00
3a5a: 29           add  hl,hl
3a5b: 11 d2 3a     ld   de,$3AD2
3a5e: 19           add  hl,de
3a5f: 5e           ld   e,(hl)
3a60: 23           inc  hl
3a61: 56           ld   d,(hl)
3a62: eb           ex   de,hl
3a63: 11 8e 86     ld   de,$868E
3a66: 01 00 04     ld   bc,$0400
3a69: ed b0        ldir
3a6b: c9           ret
3a6c: 3a 8b 82     ld   a,($828B)
3a6f: e6 07        and  $07
3a71: 6f           ld   l,a
3a72: 26 00        ld   h,$00
3a74: 29           add  hl,hl
3a75: 11 d2 3a     ld   de,$3AD2
3a78: 19           add  hl,de
3a79: 5e           ld   e,(hl)
3a7a: 23           inc  hl
3a7b: 56           ld   d,(hl)
3a7c: eb           ex   de,hl
3a7d: 11 8e 86     ld   de,$868E
3a80: 01 00 04     ld   bc,$0400
3a83: c5           push bc
3a84: 3e f3        ld   a,$F3
3a86: a6           and  (hl)
3a87: 4f           ld   c,a
3a88: 7e           ld   a,(hl)
3a89: 17           rla
3a8a: e6 08        and  $08
3a8c: b1           or   c
3a8d: 4f           ld   c,a
3a8e: 7e           ld   a,(hl)
3a8f: 1f           rra
3a90: e6 04        and  $04
3a92: b1           or   c
3a93: 12           ld   (de),a
3a94: 23           inc  hl
3a95: 13           inc  de
3a96: c1           pop  bc
3a97: 0b           dec  bc
3a98: 78           ld   a,b
3a99: b1           or   c
3a9a: c2 83 3a     jp   nz,$3A83
3a9d: dd e5        push ix
3a9f: fd e5        push iy
3aa1: dd 21 8e 86  ld   ix,$868E
3aa5: 11 20 00     ld   de,$0020
3aa8: 2e 20        ld   l,$20
3aaa: dd e5        push ix
3aac: fd e1        pop  iy
3aae: dd e5        push ix
3ab0: 06 10        ld   b,$10
3ab2: dd 7e 00     ld   a,(ix+$00)
3ab5: fd 4e 1f     ld   c,(iy+$1f)
3ab8: dd 71 00     ld   (ix+$00),c
3abb: fd 77 1f     ld   (iy+$1f),a
3abe: dd 23        inc  ix
3ac0: fd 2b        dec  iy
3ac2: 10 ee        djnz $3AB2
3ac4: dd e1        pop  ix
3ac6: dd 19        add  ix,de
3ac8: d3 00        out  ($00),a
3aca: 2d           dec  l
3acb: 20 dd        jr   nz,$3AAA
3acd: fd e1        pop  iy
3acf: dd e1        pop  ix
3ad1: c9           ret
3ad2: e2 3e e2     jp   po,$E23E
3ad5: 3a e2 42     ld   a,($42E2)
3ad8: e2 46 e2     jp   po,$E246
3adb: 4a           ld   c,d
3adc: e2 4e e2     jp   po,$E24E
3adf: 52           ld   d,d
3ae0: e2 56 00     jp   po,$0056
3ae3: 00           nop
3ae4: 00           nop
3ae5: 00           nop
3ae6: 00           nop
3ae7: 00           nop
3ae8: 00           nop
3ae9: 00           nop
3aea: 00           nop
3aeb: 00           nop
3aec: 00           nop
3aed: 00           nop
3aee: 00           nop
3aef: 00           nop
3af0: 00           nop
3af1: 42           ld   b,d
3af2: 00           nop
3af3: 00           nop
3af4: 00           nop
3af5: 00           nop
3af6: 00           nop
3af7: 00           nop
3af8: 00           nop
3af9: 00           nop
3afa: 00           nop
3afb: 00           nop
3afc: 00           nop
3afd: 00           nop
3afe: 00           nop
3aff: 00           nop
3b00: 00           nop
3b01: 00           nop
3b02: 00           nop
3b03: 00           nop
3b04: 00           nop
3b05: 00           nop
3b06: 00           nop
3b07: 00           nop
3b08: 00           nop
3b09: 00           nop
3b0a: 00           nop
3b0b: 00           nop
3b0c: 00           nop
3b0d: 00           nop
3b0e: 00           nop
3b0f: 00           nop
3b10: 00           nop
3b11: 00           nop
3b12: 00           nop
3b13: 00           nop
3b14: 00           nop
3b15: 00           nop
3b16: 00           nop
3b17: 00           nop
3b18: 00           nop
3b19: 00           nop
3b1a: 00           nop
3b1b: 00           nop
3b1c: 00           nop
3b1d: 00           nop
3b1e: 00           nop
3b1f: 00           nop
3b20: 00           nop
3b21: 00           nop
3b22: 00           nop
3b23: 00           nop
3b24: 00           nop
3b25: 00           nop
3b26: 00           nop
3b27: 00           nop
3b28: 00           nop
3b29: 00           nop
3b2a: 00           nop
3b2b: 00           nop
3b2c: 00           nop
3b2d: 00           nop
3b2e: 00           nop
3b2f: 00           nop
3b30: 00           nop
3b31: 00           nop
3b32: 00           nop
3b33: 00           nop
3b34: 00           nop
3b35: 00           nop
3b36: 00           nop
3b37: 00           nop
3b38: 00           nop
3b39: 00           nop
3b3a: 00           nop
3b3b: 00           nop
3b3c: 00           nop
3b3d: 00           nop
3b3e: 00           nop
3b3f: 00           nop
3b40: 00           nop
3b41: 00           nop
3b42: 00           nop
3b43: 80           add  a,b
3b44: 80           add  a,b
3b45: 80           add  a,b
3b46: 80           add  a,b
3b47: 80           add  a,b
3b48: 80           add  a,b
3b49: 80           add  a,b
3b4a: 80           add  a,b
3b4b: 80           add  a,b
3b4c: 80           add  a,b
3b4d: 80           add  a,b
3b4e: 80           add  a,b
3b4f: 80           add  a,b
3b50: 80           add  a,b
3b51: 80           add  a,b
3b52: 80           add  a,b
3b53: 80           add  a,b
3b54: 80           add  a,b
3b55: 80           add  a,b
3b56: 80           add  a,b
3b57: 80           add  a,b
3b58: 80           add  a,b
3b59: 80           add  a,b
3b5a: 80           add  a,b
3b5b: 80           add  a,b
3b5c: 80           add  a,b
3b5d: 80           add  a,b
3b5e: 80           add  a,b
3b5f: 80           add  a,b
3b60: 00           nop
3b61: 00           nop
3b62: 00           nop
3b63: 80           add  a,b
3b64: 80           add  a,b
3b65: 80           add  a,b
3b66: 59           ld   e,c
3b67: 1c           inc  e
3b68: 1c           inc  e
3b69: 1c           inc  e
3b6a: 1c           inc  e
3b6b: 1c           inc  e
3b6c: 1c           inc  e
3b6d: 5d           ld   e,l
3b6e: 1c           inc  e
3b6f: 1c           inc  e
3b70: 1c           inc  e
3b71: 6d           ld   l,l
3b72: 1c           inc  e
3b73: 1c           inc  e
3b74: 1c           inc  e
3b75: 5d           ld   e,l
3b76: 1c           inc  e
3b77: 1c           inc  e
3b78: 1c           inc  e
3b79: 1c           inc  e
3b7a: 1c           inc  e
3b7b: 1c           inc  e
3b7c: 55           ld   d,l
3b7d: 80           add  a,b
3b7e: 80           add  a,b
3b7f: 80           add  a,b
3b80: 00           nop
3b81: 00           nop
3b82: 00           nop
3b83: 80           add  a,b
3b84: 80           add  a,b
3b85: 80           add  a,b
3b86: 13           inc  de
3b87: 80           add  a,b
3b88: 80           add  a,b
3b89: 80           add  a,b
3b8a: 80           add  a,b
3b8b: 80           add  a,b
3b8c: 80           add  a,b
3b8d: 13           inc  de
3b8e: 80           add  a,b
3b8f: 80           add  a,b
3b90: 80           add  a,b
3b91: 13           inc  de
3b92: 80           add  a,b
3b93: 80           add  a,b
3b94: 80           add  a,b
3b95: 13           inc  de
3b96: 80           add  a,b
3b97: 80           add  a,b
3b98: 80           add  a,b
3b99: 80           add  a,b
3b9a: 80           add  a,b
3b9b: 80           add  a,b
3b9c: 13           inc  de
3b9d: 80           add  a,b
3b9e: 80           add  a,b
3b9f: 80           add  a,b
3ba0: 00           nop
3ba1: 00           nop
3ba2: 00           nop
3ba3: 80           add  a,b
3ba4: 80           add  a,b
3ba5: 80           add  a,b
3ba6: 13           inc  de
3ba7: 80           add  a,b
3ba8: 80           add  a,b
3ba9: 80           add  a,b
3baa: 80           add  a,b
3bab: 80           add  a,b
3bac: 80           add  a,b
3bad: 13           inc  de
3bae: 80           add  a,b
3baf: 80           add  a,b
3bb0: 80           add  a,b
3bb1: 13           inc  de
3bb2: 80           add  a,b
3bb3: 80           add  a,b
3bb4: 80           add  a,b
3bb5: 13           inc  de
3bb6: 80           add  a,b
3bb7: 80           add  a,b
3bb8: 80           add  a,b
3bb9: 80           add  a,b
3bba: 80           add  a,b
3bbb: 80           add  a,b
3bbc: 13           inc  de
3bbd: 80           add  a,b
3bbe: 80           add  a,b
3bbf: 80           add  a,b
3bc0: 00           nop
3bc1: 00           nop
3bc2: 00           nop
3bc3: 80           add  a,b
3bc4: 80           add  a,b
3bc5: 80           add  a,b
3bc6: 13           inc  de
3bc7: 80           add  a,b
3bc8: 80           add  a,b
3bc9: 59           ld   e,c
3bca: 1c           inc  e
3bcb: 1c           inc  e
3bcc: 1c           inc  e
3bcd: 57           ld   d,a
3bce: 80           add  a,b
3bcf: 80           add  a,b
3bd0: 80           add  a,b
3bd1: 13           inc  de
3bd2: 80           add  a,b
3bd3: 80           add  a,b
3bd4: 80           add  a,b
3bd5: 5b           ld   e,e
3bd6: 1c           inc  e
3bd7: 1c           inc  e
3bd8: 55           ld   d,l
3bd9: 80           add  a,b
3bda: 80           add  a,b
3bdb: 80           add  a,b
3bdc: 13           inc  de
3bdd: 80           add  a,b
3bde: 90           sub  b
3bdf: 80           add  a,b
3be0: 00           nop
3be1: 00           nop
3be2: 00           nop
3be3: 80           add  a,b
3be4: 80           add  a,b
3be5: 80           add  a,b
3be6: 13           inc  de
3be7: 80           add  a,b
3be8: 80           add  a,b
3be9: 13           inc  de
3bea: 80           add  a,b
3beb: 80           add  a,b
3bec: 80           add  a,b
3bed: 13           inc  de
3bee: 80           add  a,b
3bef: 80           add  a,b
3bf0: 80           add  a,b
3bf1: 13           inc  de
3bf2: 80           add  a,b
3bf3: 80           add  a,b
3bf4: 80           add  a,b
3bf5: 13           inc  de
3bf6: 80           add  a,b
3bf7: 80           add  a,b
3bf8: 13           inc  de
3bf9: 80           add  a,b
3bfa: 80           add  a,b
3bfb: 80           add  a,b
3bfc: 13           inc  de
3bfd: 80           add  a,b
3bfe: 90           sub  b
3bff: 80           add  a,b
3c00: 00           nop
3c01: 00           nop
3c02: 00           nop
3c03: 80           add  a,b
3c04: 80           add  a,b
3c05: 80           add  a,b
3c06: 13           inc  de
3c07: 80           add  a,b
3c08: 80           add  a,b
3c09: 13           inc  de
3c0a: 80           add  a,b
3c0b: 80           add  a,b
3c0c: 80           add  a,b
3c0d: 5a           ld   e,d
3c0e: 1c           inc  e
3c0f: 5d           ld   e,l
3c10: 1c           inc  e
3c11: 5e           ld   e,(hl)
3c12: 1c           inc  e
3c13: 5d           ld   e,l
3c14: 1c           inc  e
3c15: 56           ld   d,(hl)
3c16: 90           sub  b
3c17: 90           sub  b
3c18: 5b           ld   e,e
3c19: 1c           inc  e
3c1a: 1c           inc  e
3c1b: 1c           inc  e
3c1c: 57           ld   d,a
3c1d: 80           add  a,b
3c1e: 90           sub  b
3c1f: 80           add  a,b
3c20: 00           nop
3c21: 00           nop
3c22: 00           nop
3c23: 80           add  a,b
3c24: 80           add  a,b
3c25: 80           add  a,b
3c26: 13           inc  de
3c27: 80           add  a,b
3c28: 80           add  a,b
3c29: 13           inc  de
3c2a: 80           add  a,b
3c2b: 80           add  a,b
3c2c: 80           add  a,b
3c2d: 80           add  a,b
3c2e: 80           add  a,b
3c2f: 13           inc  de
3c30: 80           add  a,b
3c31: 80           add  a,b
3c32: 80           add  a,b
3c33: 13           inc  de
3c34: 80           add  a,b
3c35: 80           add  a,b
3c36: 80           add  a,b
3c37: 80           add  a,b
3c38: 13           inc  de
3c39: 80           add  a,b
3c3a: 80           add  a,b
3c3b: 80           add  a,b
3c3c: 13           inc  de
3c3d: 80           add  a,b
3c3e: 90           sub  b
3c3f: 80           add  a,b
3c40: 00           nop
3c41: 00           nop
3c42: 00           nop
3c43: 80           add  a,b
3c44: 80           add  a,b
3c45: 80           add  a,b
3c46: 13           inc  de
3c47: 80           add  a,b
3c48: 80           add  a,b
3c49: 13           inc  de
3c4a: 80           add  a,b
3c4b: 80           add  a,b
3c4c: 80           add  a,b
3c4d: 80           add  a,b
3c4e: 80           add  a,b
3c4f: 13           inc  de
3c50: 80           add  a,b
3c51: 80           add  a,b
3c52: 80           add  a,b
3c53: 13           inc  de
3c54: 80           add  a,b
3c55: 80           add  a,b
3c56: 80           add  a,b
3c57: 80           add  a,b
3c58: 13           inc  de
3c59: 80           add  a,b
3c5a: 80           add  a,b
3c5b: 80           add  a,b
3c5c: 13           inc  de
3c5d: 80           add  a,b
3c5e: 80           add  a,b
3c5f: 80           add  a,b
3c60: 00           nop
3c61: 00           nop
3c62: 00           nop
3c63: 80           add  a,b
3c64: 59           ld   e,c
3c65: 1c           inc  e
3c66: 5f           ld   e,a
3c67: 1c           inc  e
3c68: 1c           inc  e
3c69: 5f           ld   e,a
3c6a: 1c           inc  e
3c6b: 5d           ld   e,l
3c6c: 1c           inc  e
3c6d: 5d           ld   e,l
3c6e: 1c           inc  e
3c6f: 5f           ld   e,a
3c70: 1c           inc  e
3c71: 5d           ld   e,l
3c72: 1c           inc  e
3c73: 5f           ld   e,a
3c74: 1c           inc  e
3c75: 5d           ld   e,l
3c76: 1c           inc  e
3c77: 1c           inc  e
3c78: 5f           ld   e,a
3c79: 1c           inc  e
3c7a: 1c           inc  e
3c7b: 1c           inc  e
3c7c: 5e           ld   e,(hl)
3c7d: 1c           inc  e
3c7e: 55           ld   d,l
3c7f: 80           add  a,b
3c80: 00           nop
3c81: 00           nop
3c82: 00           nop
3c83: 80           add  a,b
3c84: 13           inc  de
3c85: 80           add  a,b
3c86: 13           inc  de
3c87: 80           add  a,b
3c88: 80           add  a,b
3c89: 13           inc  de
3c8a: 80           add  a,b
3c8b: 13           inc  de
3c8c: 80           add  a,b
3c8d: 13           inc  de
3c8e: 80           add  a,b
3c8f: 13           inc  de
3c90: 80           add  a,b
3c91: 13           inc  de
3c92: 80           add  a,b
3c93: 13           inc  de
3c94: 80           add  a,b
3c95: 13           inc  de
3c96: 80           add  a,b
3c97: 80           add  a,b
3c98: 13           inc  de
3c99: 80           add  a,b
3c9a: 80           add  a,b
3c9b: 90           sub  b
3c9c: 80           add  a,b
3c9d: 80           add  a,b
3c9e: 13           inc  de
3c9f: 80           add  a,b
3ca0: 00           nop
3ca1: 00           nop
3ca2: 00           nop
3ca3: 80           add  a,b
3ca4: 13           inc  de
3ca5: 80           add  a,b
3ca6: 13           inc  de
3ca7: 80           add  a,b
3ca8: 80           add  a,b
3ca9: 13           inc  de
3caa: 80           add  a,b
3cab: 13           inc  de
3cac: 80           add  a,b
3cad: 5b           ld   e,e
3cae: 1c           inc  e
3caf: 5f           ld   e,a
3cb0: 1c           inc  e
3cb1: 5f           ld   e,a
3cb2: 1c           inc  e
3cb3: 5f           ld   e,a
3cb4: 1c           inc  e
3cb5: 57           ld   d,a
3cb6: 80           add  a,b
3cb7: 80           add  a,b
3cb8: 13           inc  de
3cb9: 80           add  a,b
3cba: 80           add  a,b
3cbb: 90           sub  b
3cbc: 80           add  a,b
3cbd: 80           add  a,b
3cbe: 13           inc  de
3cbf: 80           add  a,b
3cc0: 00           nop
3cc1: 00           nop
3cc2: 00           nop
3cc3: 80           add  a,b
3cc4: 13           inc  de
3cc5: 80           add  a,b
3cc6: 13           inc  de
3cc7: 80           add  a,b
3cc8: 80           add  a,b
3cc9: 13           inc  de
3cca: 80           add  a,b
3ccb: 13           inc  de
3ccc: 80           add  a,b
3ccd: 13           inc  de
3cce: 80           add  a,b
3ccf: 13           inc  de
3cd0: 80           add  a,b
3cd1: 13           inc  de
3cd2: 80           add  a,b
3cd3: 13           inc  de
3cd4: 80           add  a,b
3cd5: 13           inc  de
3cd6: 80           add  a,b
3cd7: 80           add  a,b
3cd8: 13           inc  de
3cd9: 80           add  a,b
3cda: 80           add  a,b
3cdb: 90           sub  b
3cdc: 80           add  a,b
3cdd: 80           add  a,b
3cde: 13           inc  de
3cdf: 80           add  a,b
3ce0: 00           nop
3ce1: 00           nop
3ce2: 00           nop
3ce3: 80           add  a,b
3ce4: 6b           ld   l,e
3ce5: 1c           inc  e
3ce6: 5e           ld   e,(hl)
3ce7: 1c           inc  e
3ce8: 1c           inc  e
3ce9: 5f           ld   e,a
3cea: 1c           inc  e
3ceb: 5e           ld   e,(hl)
3cec: 1c           inc  e
3ced: 5f           ld   e,a
3cee: 1c           inc  e
3cef: 5e           ld   e,(hl)
3cf0: 1c           inc  e
3cf1: 5f           ld   e,a
3cf2: 1c           inc  e
3cf3: 5f           ld   e,a
3cf4: 1c           inc  e
3cf5: 57           ld   d,a
3cf6: 80           add  a,b
3cf7: 80           add  a,b
3cf8: 5b           ld   e,e
3cf9: 1c           inc  e
3cfa: 1c           inc  e
3cfb: 1c           inc  e
3cfc: 1c           inc  e
3cfd: 1c           inc  e
3cfe: 67           ld   h,a
3cff: 80           add  a,b
3d00: 00           nop
3d01: 00           nop
3d02: 00           nop
3d03: 80           add  a,b
3d04: 13           inc  de
3d05: 80           add  a,b
3d06: 80           add  a,b
3d07: 80           add  a,b
3d08: 80           add  a,b
3d09: 13           inc  de
3d0a: 80           add  a,b
3d0b: 80           add  a,b
3d0c: 80           add  a,b
3d0d: 13           inc  de
3d0e: 80           add  a,b
3d0f: 80           add  a,b
3d10: 80           add  a,b
3d11: 13           inc  de
3d12: 80           add  a,b
3d13: 13           inc  de
3d14: 80           add  a,b
3d15: 13           inc  de
3d16: 80           add  a,b
3d17: 80           add  a,b
3d18: 13           inc  de
3d19: 80           add  a,b
3d1a: 80           add  a,b
3d1b: 90           sub  b
3d1c: 80           add  a,b
3d1d: 80           add  a,b
3d1e: 13           inc  de
3d1f: 80           add  a,b
3d20: 00           nop
3d21: 00           nop
3d22: 00           nop
3d23: 80           add  a,b
3d24: 13           inc  de
3d25: 80           add  a,b
3d26: 80           add  a,b
3d27: 80           add  a,b
3d28: 80           add  a,b
3d29: 13           inc  de
3d2a: 80           add  a,b
3d2b: 80           add  a,b
3d2c: 80           add  a,b
3d2d: 5b           ld   e,e
3d2e: 1c           inc  e
3d2f: 1c           inc  e
3d30: 1c           inc  e
3d31: 57           ld   d,a
3d32: 80           add  a,b
3d33: 13           inc  de
3d34: 80           add  a,b
3d35: 5b           ld   e,e
3d36: 1c           inc  e
3d37: 1c           inc  e
3d38: 57           ld   d,a
3d39: 80           add  a,b
3d3a: 80           add  a,b
3d3b: 90           sub  b
3d3c: 80           add  a,b
3d3d: 80           add  a,b
3d3e: 13           inc  de
3d3f: 80           add  a,b
3d40: 00           nop
3d41: 00           nop
3d42: 00           nop
3d43: 80           add  a,b
3d44: 13           inc  de
3d45: 80           add  a,b
3d46: 80           add  a,b
3d47: 80           add  a,b
3d48: 80           add  a,b
3d49: 13           inc  de
3d4a: 80           add  a,b
3d4b: 80           add  a,b
3d4c: 80           add  a,b
3d4d: 13           inc  de
3d4e: 80           add  a,b
3d4f: 80           add  a,b
3d50: 80           add  a,b
3d51: 13           inc  de
3d52: 80           add  a,b
3d53: 13           inc  de
3d54: 80           add  a,b
3d55: 13           inc  de
3d56: 80           add  a,b
3d57: 80           add  a,b
3d58: 13           inc  de
3d59: 80           add  a,b
3d5a: 80           add  a,b
3d5b: 90           sub  b
3d5c: 80           add  a,b
3d5d: 80           add  a,b
3d5e: 13           inc  de
3d5f: 80           add  a,b
3d60: 00           nop
3d61: 00           nop
3d62: 00           nop
3d63: 80           add  a,b
3d64: 5b           ld   e,e
3d65: 1c           inc  e
3d66: 1c           inc  e
3d67: 5d           ld   e,l
3d68: 1c           inc  e
3d69: 57           ld   d,a
3d6a: 80           add  a,b
3d6b: 80           add  a,b
3d6c: 80           add  a,b
3d6d: 5a           ld   e,d
3d6e: 1c           inc  e
3d6f: 5d           ld   e,l
3d70: 1c           inc  e
3d71: 5e           ld   e,(hl)
3d72: 1c           inc  e
3d73: 5f           ld   e,a
3d74: 1c           inc  e
3d75: 56           ld   d,(hl)
3d76: 80           add  a,b
3d77: 80           add  a,b
3d78: 13           inc  de
3d79: 80           add  a,b
3d7a: 80           add  a,b
3d7b: 59           ld   e,c
3d7c: 1c           inc  e
3d7d: 1c           inc  e
3d7e: 57           ld   d,a
3d7f: 80           add  a,b
3d80: 00           nop
3d81: 00           nop
3d82: 00           nop
3d83: 80           add  a,b
3d84: 13           inc  de
3d85: 80           add  a,b
3d86: 80           add  a,b
3d87: 13           inc  de
3d88: 80           add  a,b
3d89: 13           inc  de
3d8a: 80           add  a,b
3d8b: 80           add  a,b
3d8c: 80           add  a,b
3d8d: 80           add  a,b
3d8e: 80           add  a,b
3d8f: 13           inc  de
3d90: 80           add  a,b
3d91: 80           add  a,b
3d92: 80           add  a,b
3d93: 13           inc  de
3d94: 80           add  a,b
3d95: 80           add  a,b
3d96: 80           add  a,b
3d97: 80           add  a,b
3d98: 13           inc  de
3d99: 80           add  a,b
3d9a: 80           add  a,b
3d9b: 13           inc  de
3d9c: 80           add  a,b
3d9d: 80           add  a,b
3d9e: 13           inc  de
3d9f: 80           add  a,b
3da0: 00           nop
3da1: 00           nop
3da2: 00           nop
3da3: 80           add  a,b
3da4: 13           inc  de
3da5: 80           add  a,b
3da6: 80           add  a,b
3da7: 13           inc  de
3da8: 80           add  a,b
3da9: 13           inc  de
3daa: 80           add  a,b
3dab: 80           add  a,b
3dac: 80           add  a,b
3dad: 80           add  a,b
3dae: 80           add  a,b
3daf: 13           inc  de
3db0: 80           add  a,b
3db1: 80           add  a,b
3db2: 80           add  a,b
3db3: 13           inc  de
3db4: 80           add  a,b
3db5: 80           add  a,b
3db6: 80           add  a,b
3db7: 80           add  a,b
3db8: 13           inc  de
3db9: 80           add  a,b
3dba: 80           add  a,b
3dbb: 13           inc  de
3dbc: 80           add  a,b
3dbd: 80           add  a,b
3dbe: 13           inc  de
3dbf: 80           add  a,b
3dc0: 00           nop
3dc1: 00           nop
3dc2: 00           nop
3dc3: 80           add  a,b
3dc4: 13           inc  de
3dc5: 80           add  a,b
3dc6: 80           add  a,b
3dc7: 5b           ld   e,e
3dc8: 1c           inc  e
3dc9: 5e           ld   e,(hl)
3dca: 1c           inc  e
3dcb: 1c           inc  e
3dcc: 1c           inc  e
3dcd: 1c           inc  e
3dce: 1c           inc  e
3dcf: 5f           ld   e,a
3dd0: 1c           inc  e
3dd1: 2c           inc  l
3dd2: 1c           inc  e
3dd3: 5f           ld   e,a
3dd4: 1c           inc  e
3dd5: 1c           inc  e
3dd6: 5d           ld   e,l
3dd7: 1c           inc  e
3dd8: 5e           ld   e,(hl)
3dd9: 1c           inc  e
3dda: 1c           inc  e
3ddb: 57           ld   d,a
3ddc: 80           add  a,b
3ddd: 80           add  a,b
3dde: 13           inc  de
3ddf: 80           add  a,b
3de0: 00           nop
3de1: 00           nop
3de2: 00           nop
3de3: 80           add  a,b
3de4: 13           inc  de
3de5: 80           add  a,b
3de6: 80           add  a,b
3de7: 13           inc  de
3de8: 80           add  a,b
3de9: 80           add  a,b
3dea: 80           add  a,b
3deb: 80           add  a,b
3dec: 80           add  a,b
3ded: 80           add  a,b
3dee: 80           add  a,b
3def: 13           inc  de
3df0: 80           add  a,b
3df1: 80           add  a,b
3df2: 80           add  a,b
3df3: 13           inc  de
3df4: 80           add  a,b
3df5: 80           add  a,b
3df6: 13           inc  de
3df7: 80           add  a,b
3df8: 80           add  a,b
3df9: 80           add  a,b
3dfa: 80           add  a,b
3dfb: 13           inc  de
3dfc: 80           add  a,b
3dfd: 80           add  a,b
3dfe: 13           inc  de
3dff: 80           add  a,b
3e00: 00           nop
3e01: 00           nop
3e02: 00           nop
3e03: 80           add  a,b
3e04: 13           inc  de
3e05: 80           add  a,b
3e06: 80           add  a,b
3e07: 13           inc  de
3e08: 80           add  a,b
3e09: 80           add  a,b
3e0a: 80           add  a,b
3e0b: 80           add  a,b
3e0c: 80           add  a,b
3e0d: 80           add  a,b
3e0e: 80           add  a,b
3e0f: 13           inc  de
3e10: 80           add  a,b
3e11: 80           add  a,b
3e12: 80           add  a,b
3e13: 13           inc  de
3e14: 80           add  a,b
3e15: 80           add  a,b
3e16: 13           inc  de
3e17: 80           add  a,b
3e18: 80           add  a,b
3e19: 80           add  a,b
3e1a: 80           add  a,b
3e1b: 13           inc  de
3e1c: 80           add  a,b
3e1d: 80           add  a,b
3e1e: 13           inc  de
3e1f: 80           add  a,b
3e20: 00           nop
3e21: 00           nop
3e22: 00           nop
3e23: 80           add  a,b
3e24: 5b           ld   e,e
3e25: 1c           inc  e
3e26: 1c           inc  e
3e27: 5e           ld   e,(hl)
3e28: 1c           inc  e
3e29: 55           ld   d,l
3e2a: 80           add  a,b
3e2b: 80           add  a,b
3e2c: 80           add  a,b
3e2d: 80           add  a,b
3e2e: 80           add  a,b
3e2f: 13           inc  de
3e30: 80           add  a,b
3e31: 80           add  a,b
3e32: 80           add  a,b
3e33: 13           inc  de
3e34: 80           add  a,b
3e35: 80           add  a,b
3e36: 13           inc  de
3e37: 80           add  a,b
3e38: 80           add  a,b
3e39: 59           ld   e,c
3e3a: 1c           inc  e
3e3b: 56           ld   d,(hl)
3e3c: 80           add  a,b
3e3d: 80           add  a,b
3e3e: 13           inc  de
3e3f: 80           add  a,b
3e40: 00           nop
3e41: 00           nop
3e42: 00           nop
3e43: 80           add  a,b
3e44: 13           inc  de
3e45: 80           add  a,b
3e46: 80           add  a,b
3e47: 80           add  a,b
3e48: 80           add  a,b
3e49: 13           inc  de
3e4a: 80           add  a,b
3e4b: 80           add  a,b
3e4c: 80           add  a,b
3e4d: 80           add  a,b
3e4e: 80           add  a,b
3e4f: 5b           ld   e,e
3e50: 1c           inc  e
3e51: 1c           inc  e
3e52: 1c           inc  e
3e53: 57           ld   d,a
3e54: 80           add  a,b
3e55: 80           add  a,b
3e56: 13           inc  de
3e57: 80           add  a,b
3e58: 80           add  a,b
3e59: 13           inc  de
3e5a: 80           add  a,b
3e5b: 80           add  a,b
3e5c: 80           add  a,b
3e5d: 80           add  a,b
3e5e: 13           inc  de
3e5f: 80           add  a,b
3e60: 00           nop
3e61: 00           nop
3e62: 00           nop
3e63: 80           add  a,b
3e64: 13           inc  de
3e65: 80           add  a,b
3e66: 80           add  a,b
3e67: 80           add  a,b
3e68: 80           add  a,b
3e69: 13           inc  de
3e6a: 80           add  a,b
3e6b: 80           add  a,b
3e6c: 80           add  a,b
3e6d: 80           add  a,b
3e6e: 80           add  a,b
3e6f: 13           inc  de
3e70: 80           add  a,b
3e71: 80           add  a,b
3e72: 80           add  a,b
3e73: 13           inc  de
3e74: 80           add  a,b
3e75: 80           add  a,b
3e76: 13           inc  de
3e77: 80           add  a,b
3e78: 80           add  a,b
3e79: 13           inc  de
3e7a: 80           add  a,b
3e7b: 80           add  a,b
3e7c: 80           add  a,b
3e7d: 80           add  a,b
3e7e: 13           inc  de
3e7f: 80           add  a,b
3e80: 00           nop
3e81: 00           nop
3e82: 00           nop
3e83: 80           add  a,b
3e84: 5a           ld   e,d
3e85: 1c           inc  e
3e86: 1c           inc  e
3e87: 1c           inc  e
3e88: 1c           inc  e
3e89: 5e           ld   e,(hl)
3e8a: 1c           inc  e
3e8b: 1c           inc  e
3e8c: 1c           inc  e
3e8d: 1c           inc  e
3e8e: 1c           inc  e
3e8f: 56           ld   d,(hl)
3e90: 80           add  a,b
3e91: 80           add  a,b
3e92: 80           add  a,b
3e93: 5a           ld   e,d
3e94: 1c           inc  e
3e95: 1c           inc  e
3e96: 5e           ld   e,(hl)
3e97: 1c           inc  e
3e98: 1c           inc  e
3e99: 5e           ld   e,(hl)
3e9a: 1c           inc  e
3e9b: 1c           inc  e
3e9c: 1c           inc  e
3e9d: 1c           inc  e
3e9e: 56           ld   d,(hl)
3e9f: 80           add  a,b
3ea0: 00           nop
3ea1: 00           nop
3ea2: 00           nop
3ea3: 80           add  a,b
3ea4: 80           add  a,b
3ea5: 80           add  a,b
3ea6: 80           add  a,b
3ea7: 80           add  a,b
3ea8: 80           add  a,b
3ea9: 80           add  a,b
3eaa: 80           add  a,b
3eab: 80           add  a,b
3eac: 80           add  a,b
3ead: 80           add  a,b
3eae: 80           add  a,b
3eaf: 80           add  a,b
3eb0: 80           add  a,b
3eb1: 80           add  a,b
3eb2: 80           add  a,b
3eb3: 80           add  a,b
3eb4: 80           add  a,b
3eb5: 80           add  a,b
3eb6: 80           add  a,b
3eb7: 80           add  a,b
3eb8: 80           add  a,b
3eb9: 80           add  a,b
3eba: 80           add  a,b
3ebb: 80           add  a,b
3ebc: 80           add  a,b
3ebd: 80           add  a,b
3ebe: 80           add  a,b
3ebf: 80           add  a,b
3ec0: 00           nop
3ec1: 00           nop
3ec2: 00           nop
3ec3: 00           nop
3ec4: 00           nop
3ec5: 00           nop
3ec6: 00           nop
3ec7: 00           nop
3ec8: 00           nop
3ec9: 00           nop
3eca: 00           nop
3ecb: 00           nop
3ecc: 00           nop
3ecd: 00           nop
3ece: 00           nop
3ecf: 00           nop
3ed0: 00           nop
3ed1: 00           nop
3ed2: 00           nop
3ed3: 00           nop
3ed4: 00           nop
3ed5: 00           nop
3ed6: 00           nop
3ed7: 00           nop
3ed8: 00           nop
3ed9: 00           nop
3eda: 00           nop
3edb: 00           nop
3edc: 00           nop
3edd: 00           nop
3ede: 00           nop
3edf: 00           nop
3ee0: 00           nop
3ee1: 00           nop
3ee2: 00           nop
3ee3: 00           nop
3ee4: 00           nop
3ee5: 00           nop
3ee6: 00           nop
3ee7: 00           nop
3ee8: 00           nop
3ee9: 00           nop
3eea: 00           nop
3eeb: 00           nop
3eec: 00           nop
3eed: 00           nop
3eee: 00           nop
3eef: 00           nop
3ef0: 00           nop
3ef1: 42           ld   b,d
3ef2: 00           nop
3ef3: 00           nop
3ef4: 00           nop
3ef5: 00           nop
3ef6: 00           nop
3ef7: 00           nop
3ef8: 00           nop
3ef9: 00           nop
3efa: 00           nop
3efb: 00           nop
3efc: 00           nop
3efd: 00           nop
3efe: 00           nop
3eff: 00           nop
3f00: 00           nop
3f01: 00           nop
3f02: 00           nop
3f03: 00           nop
3f04: 00           nop
3f05: 00           nop
3f06: 00           nop
3f07: 00           nop
3f08: 00           nop
3f09: 00           nop
3f0a: 00           nop
3f0b: 00           nop
3f0c: 00           nop
3f0d: 00           nop
3f0e: 00           nop
3f0f: 00           nop
3f10: 00           nop
3f11: 00           nop
3f12: 00           nop
3f13: 00           nop
3f14: 00           nop
3f15: 00           nop
3f16: 00           nop
3f17: 00           nop
3f18: 00           nop
3f19: 00           nop
3f1a: 00           nop
3f1b: 00           nop
3f1c: 00           nop
3f1d: 00           nop
3f1e: 00           nop
3f1f: 00           nop
3f20: 00           nop
3f21: 00           nop
3f22: 00           nop
3f23: 00           nop
3f24: 00           nop
3f25: 00           nop
3f26: 00           nop
3f27: 00           nop
3f28: 00           nop
3f29: 00           nop
3f2a: 00           nop
3f2b: 00           nop
3f2c: 00           nop
3f2d: 00           nop
3f2e: 00           nop
3f2f: 00           nop
3f30: 00           nop
3f31: 00           nop
3f32: 00           nop
3f33: 00           nop
3f34: 00           nop
3f35: 00           nop
3f36: 00           nop
3f37: 00           nop
3f38: 00           nop
3f39: 00           nop
3f3a: 00           nop
3f3b: 00           nop
3f3c: 00           nop
3f3d: 00           nop
3f3e: 00           nop
3f3f: 00           nop
3f40: 00           nop
3f41: 00           nop
3f42: 00           nop
3f43: 80           add  a,b
3f44: 80           add  a,b
3f45: 80           add  a,b
3f46: 80           add  a,b
3f47: 80           add  a,b
3f48: 80           add  a,b
3f49: 80           add  a,b
3f4a: 80           add  a,b
3f4b: 80           add  a,b
3f4c: 80           add  a,b
3f4d: 80           add  a,b
3f4e: 80           add  a,b
3f4f: 80           add  a,b
3f50: 80           add  a,b
3f51: 80           add  a,b
3f52: 80           add  a,b
3f53: 80           add  a,b
3f54: 80           add  a,b
3f55: 80           add  a,b
3f56: 80           add  a,b
3f57: 80           add  a,b
3f58: 80           add  a,b
3f59: 80           add  a,b
3f5a: 80           add  a,b
3f5b: 80           add  a,b
3f5c: 80           add  a,b
3f5d: 80           add  a,b
3f5e: 80           add  a,b
3f5f: 80           add  a,b
3f60: 00           nop
3f61: 00           nop
3f62: 00           nop
3f63: 80           add  a,b
3f64: 80           add  a,b
3f65: 80           add  a,b
3f66: 69           ld   l,c
3f67: 1c           inc  e
3f68: 1c           inc  e
3f69: 1c           inc  e
3f6a: 1c           inc  e
3f6b: 1c           inc  e
3f6c: 1c           inc  e
3f6d: 1c           inc  e
3f6e: 1c           inc  e
3f6f: 1c           inc  e
3f70: 1c           inc  e
3f71: 5d           ld   e,l
3f72: 1c           inc  e
3f73: 1c           inc  e
3f74: 1c           inc  e
3f75: 1c           inc  e
3f76: 1c           inc  e
3f77: 1c           inc  e
3f78: 1c           inc  e
3f79: 1c           inc  e
3f7a: 1c           inc  e
3f7b: 1c           inc  e
3f7c: 65           ld   h,l
3f7d: 80           add  a,b
3f7e: 80           add  a,b
3f7f: 80           add  a,b
3f80: 00           nop
3f81: 00           nop
3f82: 00           nop
3f83: 80           add  a,b
3f84: 80           add  a,b
3f85: 80           add  a,b
3f86: 13           inc  de
3f87: 80           add  a,b
3f88: 80           add  a,b
3f89: 80           add  a,b
3f8a: 80           add  a,b
3f8b: 80           add  a,b
3f8c: 80           add  a,b
3f8d: 80           add  a,b
3f8e: 80           add  a,b
3f8f: 80           add  a,b
3f90: 80           add  a,b
3f91: 13           inc  de
3f92: 80           add  a,b
3f93: 80           add  a,b
3f94: 80           add  a,b
3f95: 80           add  a,b
3f96: 80           add  a,b
3f97: 80           add  a,b
3f98: 80           add  a,b
3f99: 80           add  a,b
3f9a: 80           add  a,b
3f9b: 80           add  a,b
3f9c: 13           inc  de
3f9d: 80           add  a,b
3f9e: 80           add  a,b
3f9f: 80           add  a,b
3fa0: 00           nop
3fa1: 00           nop
3fa2: 00           nop
3fa3: 80           add  a,b
3fa4: 80           add  a,b
3fa5: 80           add  a,b
3fa6: 13           inc  de
3fa7: 80           add  a,b
3fa8: 80           add  a,b
3fa9: 80           add  a,b
3faa: 80           add  a,b
3fab: 80           add  a,b
3fac: 80           add  a,b
3fad: 80           add  a,b
3fae: 80           add  a,b
3faf: 80           add  a,b
3fb0: 80           add  a,b
3fb1: 13           inc  de
3fb2: 80           add  a,b
3fb3: 80           add  a,b
3fb4: 80           add  a,b
3fb5: c0           ret  nz
3fb6: 80           add  a,b
3fb7: 80           add  a,b
3fb8: 80           add  a,b
3fb9: 80           add  a,b
3fba: 80           add  a,b
3fbb: 80           add  a,b
3fbc: 13           inc  de
3fbd: 80           add  a,b
3fbe: 80           add  a,b
3fbf: 80           add  a,b
3fc0: 00           nop
3fc1: 00           nop
3fc2: 00           nop
3fc3: 80           add  a,b
3fc4: 80           add  a,b
3fc5: 80           add  a,b
3fc6: 13           inc  de
3fc7: 80           add  a,b
3fc8: 80           add  a,b
3fc9: 59           ld   e,c
3fca: 1c           inc  e
3fcb: 1c           inc  e
3fcc: 1c           inc  e
3fcd: 55           ld   d,l
3fce: 80           add  a,b
3fcf: 80           add  a,b
3fd0: 80           add  a,b
3fd1: 13           inc  de
3fd2: 80           add  a,b
3fd3: 80           add  a,b
3fd4: 80           add  a,b
3fd5: 59           ld   e,c
3fd6: 1c           inc  e
3fd7: 1c           inc  e
3fd8: 55           ld   d,l
3fd9: 80           add  a,b
3fda: 80           add  a,b
3fdb: 80           add  a,b
3fdc: 13           inc  de
3fdd: 80           add  a,b
3fde: 90           sub  b
3fdf: 80           add  a,b
3fe0: 00           nop
3fe1: 00           nop
3fe2: 00           nop
3fe3: 80           add  a,b
3fe4: 80           add  a,b
3fe5: 80           add  a,b
3fe6: 13           inc  de
3fe7: 80           add  a,b
3fe8: 80           add  a,b
3fe9: 13           inc  de
3fea: 80           add  a,b
3feb: 80           add  a,b
3fec: 80           add  a,b
3fed: 13           inc  de
3fee: 80           add  a,b
3fef: 80           add  a,b
3ff0: 80           add  a,b
3ff1: 13           inc  de
3ff2: 80           add  a,b
3ff3: 80           add  a,b
3ff4: 80           add  a,b
3ff5: 13           inc  de
3ff6: 80           add  a,b
3ff7: 80           add  a,b
3ff8: 13           inc  de
3ff9: 80           add  a,b
3ffa: 80           add  a,b
3ffb: 80           add  a,b
3ffc: 13           inc  de
3ffd: 80           add  a,b
3ffe: 90           sub  b
3fff: 80           add  a,b
4000: 00           nop
4001: 00           nop
4002: 00           nop
4003: 80           add  a,b
4004: 80           add  a,b
4005: 80           add  a,b
4006: 13           inc  de
4007: 80           add  a,b
4008: 80           add  a,b
4009: 13           inc  de
400a: 80           add  a,b
400b: 80           add  a,b
400c: 80           add  a,b
400d: 5a           ld   e,d
400e: 1c           inc  e
400f: 5d           ld   e,l
4010: 1c           inc  e
4011: 5e           ld   e,(hl)
4012: 1c           inc  e
4013: 5d           ld   e,l
4014: 1c           inc  e
4015: 56           ld   d,(hl)
4016: 90           sub  b
4017: 90           sub  b
4018: 5b           ld   e,e
4019: 1c           inc  e
401a: 1c           inc  e
401b: 1c           inc  e
401c: 57           ld   d,a
401d: 80           add  a,b
401e: 90           sub  b
401f: 80           add  a,b
4020: 00           nop
4021: 00           nop
4022: 00           nop
4023: 80           add  a,b
4024: 80           add  a,b
4025: 80           add  a,b
4026: 13           inc  de
4027: 80           add  a,b
4028: 80           add  a,b
4029: 13           inc  de
402a: 80           add  a,b
402b: 80           add  a,b
402c: 80           add  a,b
402d: 80           add  a,b
402e: 80           add  a,b
402f: 13           inc  de
4030: 80           add  a,b
4031: 80           add  a,b
4032: 80           add  a,b
4033: 13           inc  de
4034: 80           add  a,b
4035: 80           add  a,b
4036: 80           add  a,b
4037: 80           add  a,b
4038: 13           inc  de
4039: 80           add  a,b
403a: 80           add  a,b
403b: 80           add  a,b
403c: 13           inc  de
403d: 80           add  a,b
403e: 90           sub  b
403f: 80           add  a,b
4040: 00           nop
4041: 00           nop
4042: 00           nop
4043: 80           add  a,b
4044: 80           add  a,b
4045: 80           add  a,b
4046: 13           inc  de
4047: 80           add  a,b
4048: 80           add  a,b
4049: 13           inc  de
404a: 80           add  a,b
404b: 80           add  a,b
404c: 80           add  a,b
404d: 80           add  a,b
404e: 80           add  a,b
404f: 13           inc  de
4050: 80           add  a,b
4051: 80           add  a,b
4052: 80           add  a,b
4053: 13           inc  de
4054: 80           add  a,b
4055: 80           add  a,b
4056: 80           add  a,b
4057: 80           add  a,b
4058: 13           inc  de
4059: 80           add  a,b
405a: 80           add  a,b
405b: 80           add  a,b
405c: 13           inc  de
405d: 80           add  a,b
405e: 80           add  a,b
405f: 80           add  a,b
4060: 00           nop
4061: 00           nop
4062: 00           nop
4063: 80           add  a,b
4064: 59           ld   e,c
4065: 1c           inc  e
4066: 5e           ld   e,(hl)
4067: 1c           inc  e
4068: 1c           inc  e
4069: 5f           ld   e,a
406a: 1c           inc  e
406b: 1c           inc  e
406c: 1c           inc  e
406d: 1c           inc  e
406e: 1c           inc  e
406f: 5e           ld   e,(hl)
4070: 1c           inc  e
4071: 5d           ld   e,l
4072: 1c           inc  e
4073: 5e           ld   e,(hl)
4074: 1c           inc  e
4075: 1c           inc  e
4076: 1c           inc  e
4077: 1c           inc  e
4078: 5f           ld   e,a
4079: 1c           inc  e
407a: 1c           inc  e
407b: 1c           inc  e
407c: 5e           ld   e,(hl)
407d: 1c           inc  e
407e: 55           ld   d,l
407f: 80           add  a,b
4080: 00           nop
4081: 00           nop
4082: 00           nop
4083: 80           add  a,b
4084: 13           inc  de
4085: 80           add  a,b
4086: 80           add  a,b
4087: 80           add  a,b
4088: 80           add  a,b
4089: 13           inc  de
408a: 80           add  a,b
408b: 80           add  a,b
408c: 80           add  a,b
408d: 80           add  a,b
408e: 80           add  a,b
408f: 80           add  a,b
4090: 80           add  a,b
4091: 13           inc  de
4092: 80           add  a,b
4093: 80           add  a,b
4094: 80           add  a,b
4095: 80           add  a,b
4096: 80           add  a,b
4097: 80           add  a,b
4098: 13           inc  de
4099: 80           add  a,b
409a: 80           add  a,b
409b: 90           sub  b
409c: 80           add  a,b
409d: 80           add  a,b
409e: 13           inc  de
409f: 80           add  a,b
40a0: 00           nop
40a1: 00           nop
40a2: 80           add  a,b
40a3: 80           add  a,b
40a4: 13           inc  de
40a5: 80           add  a,b
40a6: 80           add  a,b
40a7: 80           add  a,b
40a8: 80           add  a,b
40a9: 13           inc  de
40aa: 80           add  a,b
40ab: 80           add  a,b
40ac: 80           add  a,b
40ad: 80           add  a,b
40ae: 80           add  a,b
40af: 80           add  a,b
40b0: 80           add  a,b
40b1: 13           inc  de
40b2: 80           add  a,b
40b3: 80           add  a,b
40b4: 80           add  a,b
40b5: 80           add  a,b
40b6: 80           add  a,b
40b7: 80           add  a,b
40b8: 13           inc  de
40b9: 80           add  a,b
40ba: 80           add  a,b
40bb: 90           sub  b
40bc: 80           add  a,b
40bd: 80           add  a,b
40be: 13           inc  de
40bf: 80           add  a,b
40c0: 80           add  a,b
40c1: 00           nop
40c2: 80           add  a,b
40c3: 80           add  a,b
40c4: 13           inc  de
40c5: 80           add  a,b
40c6: 80           add  a,b
40c7: 80           add  a,b
40c8: 80           add  a,b
40c9: 13           inc  de
40ca: 80           add  a,b
40cb: 80           add  a,b
40cc: 80           add  a,b
40cd: 80           add  a,b
40ce: 80           add  a,b
40cf: 80           add  a,b
40d0: 80           add  a,b
40d1: 13           inc  de
40d2: 80           add  a,b
40d3: 80           add  a,b
40d4: 80           add  a,b
40d5: 80           add  a,b
40d6: 80           add  a,b
40d7: 80           add  a,b
40d8: 13           inc  de
40d9: 80           add  a,b
40da: 80           add  a,b
40db: 90           sub  b
40dc: 80           add  a,b
40dd: 80           add  a,b
40de: 13           inc  de
40df: 80           add  a,b
40e0: 80           add  a,b
40e1: 00           nop
40e2: 1c           inc  e
40e3: 1c           inc  e
40e4: 5f           ld   e,a
40e5: 1c           inc  e
40e6: 1c           inc  e
40e7: 1c           inc  e
40e8: 1c           inc  e
40e9: 5e           ld   e,(hl)
40ea: 1c           inc  e
40eb: 1c           inc  e
40ec: 1c           inc  e
40ed: 5d           ld   e,l
40ee: 1c           inc  e
40ef: 1c           inc  e
40f0: 1c           inc  e
40f1: 6f           ld   l,a
40f2: 1c           inc  e
40f3: 1c           inc  e
40f4: 1c           inc  e
40f5: 55           ld   d,l
40f6: 80           add  a,b
40f7: 80           add  a,b
40f8: 5b           ld   e,e
40f9: 1c           inc  e
40fa: 1c           inc  e
40fb: 1c           inc  e
40fc: 1c           inc  e
40fd: 1c           inc  e
40fe: 5f           ld   e,a
40ff: 1c           inc  e
4100: 1c           inc  e
4101: 0c           inc  c
4102: 80           add  a,b
4103: 80           add  a,b
4104: 13           inc  de
4105: 80           add  a,b
4106: 80           add  a,b
4107: 80           add  a,b
4108: 80           add  a,b
4109: 80           add  a,b
410a: 80           add  a,b
410b: 80           add  a,b
410c: 80           add  a,b
410d: 13           inc  de
410e: 80           add  a,b
410f: 80           add  a,b
4110: 80           add  a,b
4111: 13           inc  de
4112: 80           add  a,b
4113: 80           add  a,b
4114: 80           add  a,b
4115: 13           inc  de
4116: 80           add  a,b
4117: 80           add  a,b
4118: 13           inc  de
4119: 80           add  a,b
411a: 80           add  a,b
411b: 90           sub  b
411c: 80           add  a,b
411d: 80           add  a,b
411e: 13           inc  de
411f: 80           add  a,b
4120: 80           add  a,b
4121: 00           nop
4122: 80           add  a,b
4123: 80           add  a,b
4124: 13           inc  de
4125: 80           add  a,b
4126: 80           add  a,b
4127: 80           add  a,b
4128: 80           add  a,b
4129: 80           add  a,b
412a: 80           add  a,b
412b: 80           add  a,b
412c: 80           add  a,b
412d: 13           inc  de
412e: 80           add  a,b
412f: 80           add  a,b
4130: 80           add  a,b
4131: 13           inc  de
4132: 80           add  a,b
4133: 80           add  a,b
4134: 80           add  a,b
4135: 5b           ld   e,e
4136: 1c           inc  e
4137: 1c           inc  e
4138: 57           ld   d,a
4139: 80           add  a,b
413a: 80           add  a,b
413b: 90           sub  b
413c: 80           add  a,b
413d: 80           add  a,b
413e: 13           inc  de
413f: 80           add  a,b
4140: 80           add  a,b
4141: 00           nop
4142: 00           nop
4143: 80           add  a,b
4144: 13           inc  de
4145: 80           add  a,b
4146: 80           add  a,b
4147: 80           add  a,b
4148: 80           add  a,b
4149: 80           add  a,b
414a: 80           add  a,b
414b: 80           add  a,b
414c: 80           add  a,b
414d: 13           inc  de
414e: 80           add  a,b
414f: 80           add  a,b
4150: 80           add  a,b
4151: 13           inc  de
4152: 80           add  a,b
4153: 80           add  a,b
4154: 80           add  a,b
4155: 13           inc  de
4156: 80           add  a,b
4157: 80           add  a,b
4158: 13           inc  de
4159: 80           add  a,b
415a: 80           add  a,b
415b: 90           sub  b
415c: 80           add  a,b
415d: 80           add  a,b
415e: 13           inc  de
415f: 80           add  a,b
4160: 00           nop
4161: 00           nop
4162: 00           nop
4163: 80           add  a,b
4164: 5b           ld   e,e
4165: 1c           inc  e
4166: 1c           inc  e
4167: 5d           ld   e,l
4168: 1c           inc  e
4169: 1c           inc  e
416a: 1c           inc  e
416b: 1c           inc  e
416c: 1c           inc  e
416d: 5e           ld   e,(hl)
416e: 1c           inc  e
416f: 5d           ld   e,l
4170: 1c           inc  e
4171: 5f           ld   e,a
4172: 1c           inc  e
4173: 5d           ld   e,l
4174: 1c           inc  e
4175: 56           ld   d,(hl)
4176: 80           add  a,b
4177: 80           add  a,b
4178: 13           inc  de
4179: 80           add  a,b
417a: 80           add  a,b
417b: 79           ld   a,c
417c: 1c           inc  e
417d: 1c           inc  e
417e: 57           ld   d,a
417f: 80           add  a,b
4180: 00           nop
4181: 00           nop
4182: 00           nop
4183: 80           add  a,b
4184: 13           inc  de
4185: 80           add  a,b
4186: 80           add  a,b
4187: 13           inc  de
4188: 80           add  a,b
4189: 80           add  a,b
418a: 80           add  a,b
418b: 80           add  a,b
418c: 80           add  a,b
418d: 80           add  a,b
418e: 80           add  a,b
418f: 13           inc  de
4190: 80           add  a,b
4191: 13           inc  de
4192: 80           add  a,b
4193: 13           inc  de
4194: 80           add  a,b
4195: 80           add  a,b
4196: 80           add  a,b
4197: 80           add  a,b
4198: 13           inc  de
4199: 80           add  a,b
419a: 80           add  a,b
419b: 13           inc  de
419c: 80           add  a,b
419d: 80           add  a,b
419e: 13           inc  de
419f: 80           add  a,b
41a0: 00           nop
41a1: 00           nop
41a2: 00           nop
41a3: 80           add  a,b
41a4: 13           inc  de
41a5: 80           add  a,b
41a6: 80           add  a,b
41a7: 13           inc  de
41a8: 80           add  a,b
41a9: 80           add  a,b
41aa: 80           add  a,b
41ab: 80           add  a,b
41ac: 80           add  a,b
41ad: 80           add  a,b
41ae: 80           add  a,b
41af: 13           inc  de
41b0: 80           add  a,b
41b1: 13           inc  de
41b2: 80           add  a,b
41b3: 13           inc  de
41b4: 80           add  a,b
41b5: 80           add  a,b
41b6: 80           add  a,b
41b7: 80           add  a,b
41b8: 13           inc  de
41b9: 80           add  a,b
41ba: 80           add  a,b
41bb: 13           inc  de
41bc: 80           add  a,b
41bd: 80           add  a,b
41be: 13           inc  de
41bf: 80           add  a,b
41c0: 00           nop
41c1: 00           nop
41c2: 00           nop
41c3: 80           add  a,b
41c4: 13           inc  de
41c5: 80           add  a,b
41c6: 80           add  a,b
41c7: 5b           ld   e,e
41c8: 1c           inc  e
41c9: 1c           inc  e
41ca: 1c           inc  e
41cb: 1c           inc  e
41cc: 1c           inc  e
41cd: 1c           inc  e
41ce: 1c           inc  e
41cf: 57           ld   d,a
41d0: 80           add  a,b
41d1: 13           inc  de
41d2: 80           add  a,b
41d3: 5b           ld   e,e
41d4: 1c           inc  e
41d5: 1c           inc  e
41d6: 1c           inc  e
41d7: 1c           inc  e
41d8: 5e           ld   e,(hl)
41d9: 1c           inc  e
41da: 1c           inc  e
41db: 57           ld   d,a
41dc: 80           add  a,b
41dd: 80           add  a,b
41de: 13           inc  de
41df: 80           add  a,b
41e0: 00           nop
41e1: 00           nop
41e2: 00           nop
41e3: 80           add  a,b
41e4: 13           inc  de
41e5: 80           add  a,b
41e6: 80           add  a,b
41e7: 13           inc  de
41e8: 80           add  a,b
41e9: 80           add  a,b
41ea: 80           add  a,b
41eb: 80           add  a,b
41ec: 80           add  a,b
41ed: 80           add  a,b
41ee: 80           add  a,b
41ef: 13           inc  de
41f0: 80           add  a,b
41f1: 13           inc  de
41f2: 80           add  a,b
41f3: 13           inc  de
41f4: 80           add  a,b
41f5: 80           add  a,b
41f6: 80           add  a,b
41f7: 80           add  a,b
41f8: 80           add  a,b
41f9: 80           add  a,b
41fa: 80           add  a,b
41fb: 13           inc  de
41fc: 80           add  a,b
41fd: 80           add  a,b
41fe: 13           inc  de
41ff: 80           add  a,b
4200: 00           nop
4201: 00           nop
4202: 00           nop
4203: 80           add  a,b
4204: 13           inc  de
4205: 80           add  a,b
4206: 80           add  a,b
4207: 13           inc  de
4208: 80           add  a,b
4209: 80           add  a,b
420a: 80           add  a,b
420b: 80           add  a,b
420c: 80           add  a,b
420d: 80           add  a,b
420e: 80           add  a,b
420f: 13           inc  de
4210: 80           add  a,b
4211: 13           inc  de
4212: 80           add  a,b
4213: 13           inc  de
4214: 80           add  a,b
4215: 80           add  a,b
4216: 80           add  a,b
4217: 80           add  a,b
4218: 80           add  a,b
4219: 80           add  a,b
421a: 80           add  a,b
421b: 13           inc  de
421c: 80           add  a,b
421d: 80           add  a,b
421e: 13           inc  de
421f: 80           add  a,b
4220: 00           nop
4221: 00           nop
4222: 00           nop
4223: 80           add  a,b
4224: 13           inc  de
4225: 80           add  a,b
4226: 80           add  a,b
4227: 5a           ld   e,d
4228: 1c           inc  e
4229: 55           ld   d,l
422a: 80           add  a,b
422b: 80           add  a,b
422c: 80           add  a,b
422d: 80           add  a,b
422e: 80           add  a,b
422f: 5b           ld   e,e
4230: 5d           ld   e,l
4231: 5f           ld   e,a
4232: 5d           ld   e,l
4233: 57           ld   d,a
4234: 80           add  a,b
4235: 80           add  a,b
4236: 80           add  a,b
4237: 80           add  a,b
4238: 80           add  a,b
4239: 59           ld   e,c
423a: 1c           inc  e
423b: 56           ld   d,(hl)
423c: 80           add  a,b
423d: 80           add  a,b
423e: 13           inc  de
423f: 80           add  a,b
4240: 00           nop
4241: 00           nop
4242: 00           nop
4243: 80           add  a,b
4244: 13           inc  de
4245: 80           add  a,b
4246: 80           add  a,b
4247: 80           add  a,b
4248: 80           add  a,b
4249: 13           inc  de
424a: 80           add  a,b
424b: 80           add  a,b
424c: 80           add  a,b
424d: 80           add  a,b
424e: 59           ld   e,c
424f: 5f           ld   e,a
4250: 5f           ld   e,a
4251: 5f           ld   e,a
4252: 5f           ld   e,a
4253: 5f           ld   e,a
4254: 55           ld   d,l
4255: 80           add  a,b
4256: 80           add  a,b
4257: 80           add  a,b
4258: 80           add  a,b
4259: 13           inc  de
425a: 80           add  a,b
425b: 80           add  a,b
425c: 80           add  a,b
425d: 80           add  a,b
425e: 13           inc  de
425f: 80           add  a,b
4260: 00           nop
4261: 00           nop
4262: 00           nop
4263: 80           add  a,b
4264: 13           inc  de
4265: 80           add  a,b
4266: 80           add  a,b
4267: 80           add  a,b
4268: 80           add  a,b
4269: 13           inc  de
426a: 80           add  a,b
426b: 80           add  a,b
426c: 80           add  a,b
426d: 80           add  a,b
426e: 5b           ld   e,e
426f: 5f           ld   e,a
4270: 5f           ld   e,a
4271: 5f           ld   e,a
4272: 5f           ld   e,a
4273: 5f           ld   e,a
4274: 57           ld   d,a
4275: 80           add  a,b
4276: 80           add  a,b
4277: 80           add  a,b
4278: 80           add  a,b
4279: 13           inc  de
427a: 80           add  a,b
427b: 80           add  a,b
427c: 80           add  a,b
427d: 80           add  a,b
427e: 13           inc  de
427f: 80           add  a,b
4280: 00           nop
4281: 00           nop
4282: 00           nop
4283: 80           add  a,b
4284: 6a           ld   l,d
4285: 1c           inc  e
4286: 1c           inc  e
4287: 1c           inc  e
4288: 1c           inc  e
4289: 5e           ld   e,(hl)
428a: 1c           inc  e
428b: 1c           inc  e
428c: 1c           inc  e
428d: 1c           inc  e
428e: 5e           ld   e,(hl)
428f: 5e           ld   e,(hl)
4290: 5e           ld   e,(hl)
4291: 5e           ld   e,(hl)
4292: 5e           ld   e,(hl)
4293: 5e           ld   e,(hl)
4294: 5e           ld   e,(hl)
4295: 1c           inc  e
4296: 1c           inc  e
4297: 1c           inc  e
4298: 1c           inc  e
4299: 5e           ld   e,(hl)
429a: 1c           inc  e
429b: 1c           inc  e
429c: 1c           inc  e
429d: 1c           inc  e
429e: 66           ld   h,(hl)
429f: 80           add  a,b
42a0: 00           nop
42a1: 00           nop
42a2: 00           nop
42a3: 80           add  a,b
42a4: 80           add  a,b
42a5: 80           add  a,b
42a6: 80           add  a,b
42a7: 80           add  a,b
42a8: 80           add  a,b
42a9: 80           add  a,b
42aa: 80           add  a,b
42ab: 80           add  a,b
42ac: 80           add  a,b
42ad: 80           add  a,b
42ae: 80           add  a,b
42af: 80           add  a,b
42b0: 80           add  a,b
42b1: 80           add  a,b
42b2: 80           add  a,b
42b3: 80           add  a,b
42b4: 80           add  a,b
42b5: 80           add  a,b
42b6: 80           add  a,b
42b7: 80           add  a,b
42b8: 80           add  a,b
42b9: 80           add  a,b
42ba: 80           add  a,b
42bb: 80           add  a,b
42bc: 80           add  a,b
42bd: 80           add  a,b
42be: 80           add  a,b
42bf: 80           add  a,b
42c0: 00           nop
42c1: 00           nop
42c2: 00           nop
42c3: 00           nop
42c4: 00           nop
42c5: 00           nop
42c6: 00           nop
42c7: 00           nop
42c8: 00           nop
42c9: 00           nop
42ca: 00           nop
42cb: 00           nop
42cc: 00           nop
42cd: 00           nop
42ce: 00           nop
42cf: 00           nop
42d0: 00           nop
42d1: 00           nop
42d2: 00           nop
42d3: 00           nop
42d4: 00           nop
42d5: 00           nop
42d6: 00           nop
42d7: 00           nop
42d8: 00           nop
42d9: 00           nop
42da: 00           nop
42db: 00           nop
42dc: 00           nop
42dd: 00           nop
42de: 00           nop
42df: 00           nop
42e0: 00           nop
42e1: 00           nop
42e2: 00           nop
42e3: 00           nop
42e4: 00           nop
42e5: 00           nop
42e6: 00           nop
42e7: 00           nop
42e8: 00           nop
42e9: 00           nop
42ea: 00           nop
42eb: 00           nop
42ec: 00           nop
42ed: 00           nop
42ee: 00           nop
42ef: 00           nop
42f0: 00           nop
42f1: 42           ld   b,d
42f2: 00           nop
42f3: 00           nop
42f4: 00           nop
42f5: 00           nop
42f6: 00           nop
42f7: 00           nop
42f8: 00           nop
42f9: 00           nop
42fa: 00           nop
42fb: 00           nop
42fc: 00           nop
42fd: 00           nop
42fe: 00           nop
42ff: 00           nop
4300: 00           nop
4301: 00           nop
4302: 00           nop
4303: 00           nop
4304: 00           nop
4305: 00           nop
4306: 00           nop
4307: 00           nop
4308: 00           nop
4309: 00           nop
430a: 00           nop
430b: 00           nop
430c: 00           nop
430d: 00           nop
430e: 00           nop
430f: 00           nop
4310: 00           nop
4311: 00           nop
4312: 00           nop
4313: 00           nop
4314: 00           nop
4315: 00           nop
4316: 00           nop
4317: 00           nop
4318: 00           nop
4319: 00           nop
431a: 00           nop
431b: 00           nop
431c: 00           nop
431d: 00           nop
431e: 00           nop
431f: 00           nop
4320: 00           nop
4321: 00           nop
4322: 00           nop
4323: 00           nop
4324: 00           nop
4325: 00           nop
4326: 00           nop
4327: 00           nop
4328: 00           nop
4329: 00           nop
432a: 00           nop
432b: 00           nop
432c: 00           nop
432d: 00           nop
432e: 00           nop
432f: 00           nop
4330: 00           nop
4331: 00           nop
4332: 00           nop
4333: 00           nop
4334: 00           nop
4335: 00           nop
4336: 00           nop
4337: 00           nop
4338: 00           nop
4339: 00           nop
433a: 00           nop
433b: 00           nop
433c: 00           nop
433d: 00           nop
433e: 00           nop
433f: 00           nop
4340: 00           nop
4341: 00           nop
4342: 00           nop
4343: 80           add  a,b
4344: 80           add  a,b
4345: 80           add  a,b
4346: 80           add  a,b
4347: 80           add  a,b
4348: 80           add  a,b
4349: 80           add  a,b
434a: 80           add  a,b
434b: 80           add  a,b
434c: 80           add  a,b
434d: 80           add  a,b
434e: 80           add  a,b
434f: 80           add  a,b
4350: 80           add  a,b
4351: 80           add  a,b
4352: 80           add  a,b
4353: 80           add  a,b
4354: 80           add  a,b
4355: 80           add  a,b
4356: 80           add  a,b
4357: 80           add  a,b
4358: 80           add  a,b
4359: 80           add  a,b
435a: 80           add  a,b
435b: 80           add  a,b
435c: 80           add  a,b
435d: 80           add  a,b
435e: 80           add  a,b
435f: 80           add  a,b
4360: 00           nop
4361: 00           nop
4362: 00           nop
4363: 80           add  a,b
4364: 80           add  a,b
4365: 80           add  a,b
4366: 69           ld   l,c
4367: 1c           inc  e
4368: 1c           inc  e
4369: 1c           inc  e
436a: 1c           inc  e
436b: 5d           ld   e,l
436c: 1c           inc  e
436d: 1c           inc  e
436e: 1c           inc  e
436f: 1c           inc  e
4370: 1c           inc  e
4371: 5d           ld   e,l
4372: 1c           inc  e
4373: 1c           inc  e
4374: 1c           inc  e
4375: 1c           inc  e
4376: 1c           inc  e
4377: 1c           inc  e
4378: 5d           ld   e,l
4379: 1c           inc  e
437a: 1c           inc  e
437b: 1c           inc  e
437c: 65           ld   h,l
437d: 80           add  a,b
437e: 80           add  a,b
437f: 80           add  a,b
4380: 00           nop
4381: 00           nop
4382: 00           nop
4383: 80           add  a,b
4384: 80           add  a,b
4385: 80           add  a,b
4386: 13           inc  de
4387: 80           add  a,b
4388: 80           add  a,b
4389: 80           add  a,b
438a: 80           add  a,b
438b: 13           inc  de
438c: 80           add  a,b
438d: 80           add  a,b
438e: 80           add  a,b
438f: 80           add  a,b
4390: 80           add  a,b
4391: 13           inc  de
4392: 80           add  a,b
4393: 80           add  a,b
4394: 80           add  a,b
4395: 80           add  a,b
4396: 80           add  a,b
4397: 80           add  a,b
4398: 13           inc  de
4399: 80           add  a,b
439a: 80           add  a,b
439b: 80           add  a,b
439c: 13           inc  de
439d: 80           add  a,b
439e: 80           add  a,b
439f: 80           add  a,b
43a0: 00           nop
43a1: 00           nop
43a2: 00           nop
43a3: 80           add  a,b
43a4: 80           add  a,b
43a5: 80           add  a,b
43a6: 13           inc  de
43a7: 80           add  a,b
43a8: 80           add  a,b
43a9: 80           add  a,b
43aa: 80           add  a,b
43ab: 13           inc  de
43ac: 80           add  a,b
43ad: 80           add  a,b
43ae: 80           add  a,b
43af: 80           add  a,b
43b0: 80           add  a,b
43b1: 13           inc  de
43b2: 80           add  a,b
43b3: 80           add  a,b
43b4: 80           add  a,b
43b5: c0           ret  nz
43b6: 80           add  a,b
43b7: 80           add  a,b
43b8: 13           inc  de
43b9: 80           add  a,b
43ba: 80           add  a,b
43bb: 80           add  a,b
43bc: 13           inc  de
43bd: 80           add  a,b
43be: 80           add  a,b
43bf: 80           add  a,b
43c0: 00           nop
43c1: 00           nop
43c2: 00           nop
43c3: 80           add  a,b
43c4: 80           add  a,b
43c5: 80           add  a,b
43c6: 13           inc  de
43c7: 80           add  a,b
43c8: 80           add  a,b
43c9: 59           ld   e,c
43ca: 1c           inc  e
43cb: 5e           ld   e,(hl)
43cc: 1c           inc  e
43cd: 55           ld   d,l
43ce: 80           add  a,b
43cf: 80           add  a,b
43d0: 80           add  a,b
43d1: 13           inc  de
43d2: 80           add  a,b
43d3: 80           add  a,b
43d4: 80           add  a,b
43d5: 59           ld   e,c
43d6: 1c           inc  e
43d7: 1c           inc  e
43d8: 57           ld   d,a
43d9: 80           add  a,b
43da: 80           add  a,b
43db: 80           add  a,b
43dc: 13           inc  de
43dd: 80           add  a,b
43de: 90           sub  b
43df: 80           add  a,b
43e0: 00           nop
43e1: 00           nop
43e2: 00           nop
43e3: 80           add  a,b
43e4: 80           add  a,b
43e5: 80           add  a,b
43e6: 13           inc  de
43e7: 80           add  a,b
43e8: 80           add  a,b
43e9: 13           inc  de
43ea: 80           add  a,b
43eb: 80           add  a,b
43ec: 80           add  a,b
43ed: 13           inc  de
43ee: 80           add  a,b
43ef: 80           add  a,b
43f0: 80           add  a,b
43f1: 13           inc  de
43f2: 80           add  a,b
43f3: 80           add  a,b
43f4: 80           add  a,b
43f5: 13           inc  de
43f6: 80           add  a,b
43f7: 80           add  a,b
43f8: 13           inc  de
43f9: 80           add  a,b
43fa: 80           add  a,b
43fb: 80           add  a,b
43fc: 13           inc  de
43fd: 80           add  a,b
43fe: 90           sub  b
43ff: 80           add  a,b
4400: 00           nop
4401: 00           nop
4402: 00           nop
4403: 80           add  a,b
4404: 80           add  a,b
4405: 80           add  a,b
4406: 13           inc  de
4407: 80           add  a,b
4408: 80           add  a,b
4409: 13           inc  de
440a: 80           add  a,b
440b: 80           add  a,b
440c: 80           add  a,b
440d: 5a           ld   e,d
440e: 1c           inc  e
440f: 5d           ld   e,l
4410: 1c           inc  e
4411: 5e           ld   e,(hl)
4412: 1c           inc  e
4413: 5d           ld   e,l
4414: 1c           inc  e
4415: 56           ld   d,(hl)
4416: 90           sub  b
4417: 90           sub  b
4418: 5b           ld   e,e
4419: 1c           inc  e
441a: 1c           inc  e
441b: 1c           inc  e
441c: 57           ld   d,a
441d: 80           add  a,b
441e: 90           sub  b
441f: 80           add  a,b
4420: 00           nop
4421: 00           nop
4422: 00           nop
4423: 80           add  a,b
4424: 80           add  a,b
4425: 80           add  a,b
4426: 13           inc  de
4427: 80           add  a,b
4428: 80           add  a,b
4429: 13           inc  de
442a: 80           add  a,b
442b: 80           add  a,b
442c: 80           add  a,b
442d: 80           add  a,b
442e: 80           add  a,b
442f: 13           inc  de
4430: 80           add  a,b
4431: 80           add  a,b
4432: 80           add  a,b
4433: 13           inc  de
4434: 80           add  a,b
4435: 80           add  a,b
4436: 80           add  a,b
4437: 80           add  a,b
4438: 13           inc  de
4439: 80           add  a,b
443a: 80           add  a,b
443b: 80           add  a,b
443c: 13           inc  de
443d: 80           add  a,b
443e: 90           sub  b
443f: 80           add  a,b
4440: 00           nop
4441: 00           nop
4442: 00           nop
4443: 80           add  a,b
4444: 80           add  a,b
4445: 80           add  a,b
4446: 13           inc  de
4447: 80           add  a,b
4448: 80           add  a,b
4449: 13           inc  de
444a: 80           add  a,b
444b: 80           add  a,b
444c: 80           add  a,b
444d: 80           add  a,b
444e: 80           add  a,b
444f: 13           inc  de
4450: 80           add  a,b
4451: 80           add  a,b
4452: 80           add  a,b
4453: 13           inc  de
4454: 80           add  a,b
4455: 80           add  a,b
4456: 80           add  a,b
4457: 80           add  a,b
4458: 13           inc  de
4459: 80           add  a,b
445a: 80           add  a,b
445b: 80           add  a,b
445c: 13           inc  de
445d: 80           add  a,b
445e: 80           add  a,b
445f: 80           add  a,b
4460: 00           nop
4461: 00           nop
4462: 00           nop
4463: 80           add  a,b
4464: 59           ld   e,c
4465: 1c           inc  e
4466: 5e           ld   e,(hl)
4467: 1c           inc  e
4468: 1c           inc  e
4469: 5f           ld   e,a
446a: 1c           inc  e
446b: 1c           inc  e
446c: 1c           inc  e
446d: 5d           ld   e,l
446e: 1c           inc  e
446f: 5f           ld   e,a
4470: 1c           inc  e
4471: 5d           ld   e,l
4472: 1c           inc  e
4473: 5f           ld   e,a
4474: 1c           inc  e
4475: 5d           ld   e,l
4476: 1c           inc  e
4477: 1c           inc  e
4478: 5f           ld   e,a
4479: 1c           inc  e
447a: 1c           inc  e
447b: 1c           inc  e
447c: 5e           ld   e,(hl)
447d: 1c           inc  e
447e: 55           ld   d,l
447f: 80           add  a,b
4480: 00           nop
4481: 00           nop
4482: 00           nop
4483: 80           add  a,b
4484: 13           inc  de
4485: 80           add  a,b
4486: 80           add  a,b
4487: 80           add  a,b
4488: 80           add  a,b
4489: 13           inc  de
448a: 80           add  a,b
448b: 80           add  a,b
448c: 80           add  a,b
448d: 13           inc  de
448e: 80           add  a,b
448f: 13           inc  de
4490: 80           add  a,b
4491: 13           inc  de
4492: 80           add  a,b
4493: 13           inc  de
4494: 80           add  a,b
4495: 13           inc  de
4496: 80           add  a,b
4497: 80           add  a,b
4498: 13           inc  de
4499: 80           add  a,b
449a: 80           add  a,b
449b: 90           sub  b
449c: 80           add  a,b
449d: 80           add  a,b
449e: 13           inc  de
449f: 80           add  a,b
44a0: 00           nop
44a1: 00           nop
44a2: 00           nop
44a3: 80           add  a,b
44a4: 13           inc  de
44a5: 80           add  a,b
44a6: 80           add  a,b
44a7: 80           add  a,b
44a8: 80           add  a,b
44a9: 13           inc  de
44aa: 80           add  a,b
44ab: 80           add  a,b
44ac: 80           add  a,b
44ad: 5b           ld   e,e
44ae: 1c           inc  e
44af: 5f           ld   e,a
44b0: 1c           inc  e
44b1: 5f           ld   e,a
44b2: 1c           inc  e
44b3: 5f           ld   e,a
44b4: 1c           inc  e
44b5: 57           ld   d,a
44b6: 80           add  a,b
44b7: 80           add  a,b
44b8: 13           inc  de
44b9: 80           add  a,b
44ba: 80           add  a,b
44bb: 90           sub  b
44bc: 80           add  a,b
44bd: 80           add  a,b
44be: 13           inc  de
44bf: 80           add  a,b
44c0: 00           nop
44c1: 00           nop
44c2: 00           nop
44c3: 80           add  a,b
44c4: 13           inc  de
44c5: 80           add  a,b
44c6: 80           add  a,b
44c7: 80           add  a,b
44c8: 80           add  a,b
44c9: 13           inc  de
44ca: 80           add  a,b
44cb: 80           add  a,b
44cc: 80           add  a,b
44cd: 13           inc  de
44ce: 80           add  a,b
44cf: 13           inc  de
44d0: 80           add  a,b
44d1: 13           inc  de
44d2: 80           add  a,b
44d3: 13           inc  de
44d4: 80           add  a,b
44d5: 13           inc  de
44d6: 80           add  a,b
44d7: 80           add  a,b
44d8: 13           inc  de
44d9: 80           add  a,b
44da: 80           add  a,b
44db: 90           sub  b
44dc: 80           add  a,b
44dd: 80           add  a,b
44de: 13           inc  de
44df: 80           add  a,b
44e0: 00           nop
44e1: 00           nop
44e2: 00           nop
44e3: 80           add  a,b
44e4: 5b           ld   e,e
44e5: 1c           inc  e
44e6: 1c           inc  e
44e7: 1c           inc  e
44e8: 1c           inc  e
44e9: 5e           ld   e,(hl)
44ea: 1c           inc  e
44eb: 1c           inc  e
44ec: 1c           inc  e
44ed: 5f           ld   e,a
44ee: 1c           inc  e
44ef: 5e           ld   e,(hl)
44f0: 1c           inc  e
44f1: 5f           ld   e,a
44f2: 1c           inc  e
44f3: 5e           ld   e,(hl)
44f4: 1c           inc  e
44f5: 57           ld   d,a
44f6: 80           add  a,b
44f7: 80           add  a,b
44f8: 5b           ld   e,e
44f9: 1c           inc  e
44fa: 1c           inc  e
44fb: 1c           inc  e
44fc: 1c           inc  e
44fd: 1c           inc  e
44fe: 57           ld   d,a
44ff: 80           add  a,b
4500: 00           nop
4501: 00           nop
4502: 00           nop
4503: 80           add  a,b
4504: 13           inc  de
4505: 80           add  a,b
4506: 80           add  a,b
4507: 80           add  a,b
4508: 80           add  a,b
4509: 80           add  a,b
450a: 80           add  a,b
450b: 80           add  a,b
450c: 80           add  a,b
450d: 13           inc  de
450e: 80           add  a,b
450f: 80           add  a,b
4510: 80           add  a,b
4511: 13           inc  de
4512: 80           add  a,b
4513: 80           add  a,b
4514: 80           add  a,b
4515: 13           inc  de
4516: 80           add  a,b
4517: 80           add  a,b
4518: 13           inc  de
4519: 80           add  a,b
451a: 80           add  a,b
451b: 90           sub  b
451c: 80           add  a,b
451d: 80           add  a,b
451e: 13           inc  de
451f: 80           add  a,b
4520: 00           nop
4521: 00           nop
4522: 00           nop
4523: 80           add  a,b
4524: 13           inc  de
4525: 80           add  a,b
4526: 80           add  a,b
4527: 80           add  a,b
4528: 80           add  a,b
4529: 80           add  a,b
452a: 80           add  a,b
452b: 80           add  a,b
452c: 80           add  a,b
452d: 13           inc  de
452e: 80           add  a,b
452f: 80           add  a,b
4530: 80           add  a,b
4531: 13           inc  de
4532: 80           add  a,b
4533: 80           add  a,b
4534: 80           add  a,b
4535: 5b           ld   e,e
4536: 1c           inc  e
4537: 1c           inc  e
4538: 57           ld   d,a
4539: 80           add  a,b
453a: 80           add  a,b
453b: 90           sub  b
453c: 80           add  a,b
453d: 80           add  a,b
453e: 13           inc  de
453f: 80           add  a,b
4540: 00           nop
4541: 00           nop
4542: 00           nop
4543: 80           add  a,b
4544: 13           inc  de
4545: 80           add  a,b
4546: 80           add  a,b
4547: 80           add  a,b
4548: 80           add  a,b
4549: 80           add  a,b
454a: 80           add  a,b
454b: 80           add  a,b
454c: 80           add  a,b
454d: 13           inc  de
454e: 80           add  a,b
454f: 80           add  a,b
4550: 80           add  a,b
4551: 13           inc  de
4552: 80           add  a,b
4553: 80           add  a,b
4554: 80           add  a,b
4555: 13           inc  de
4556: 80           add  a,b
4557: 80           add  a,b
4558: 13           inc  de
4559: 80           add  a,b
455a: 80           add  a,b
455b: 90           sub  b
455c: 80           add  a,b
455d: 80           add  a,b
455e: 13           inc  de
455f: 80           add  a,b
4560: 00           nop
4561: 00           nop
4562: 00           nop
4563: 80           add  a,b
4564: 5b           ld   e,e
4565: 1c           inc  e
4566: 1c           inc  e
4567: 5d           ld   e,l
4568: 1c           inc  e
4569: 1c           inc  e
456a: 1c           inc  e
456b: 1c           inc  e
456c: 1c           inc  e
456d: 5e           ld   e,(hl)
456e: 1c           inc  e
456f: 5d           ld   e,l
4570: 1c           inc  e
4571: 5f           ld   e,a
4572: 1c           inc  e
4573: 5d           ld   e,l
4574: 1c           inc  e
4575: 56           ld   d,(hl)
4576: 80           add  a,b
4577: 80           add  a,b
4578: 13           inc  de
4579: 80           add  a,b
457a: 80           add  a,b
457b: 59           ld   e,c
457c: 1c           inc  e
457d: 1c           inc  e
457e: 57           ld   d,a
457f: 80           add  a,b
4580: 00           nop
4581: 00           nop
4582: 00           nop
4583: 80           add  a,b
4584: 13           inc  de
4585: 80           add  a,b
4586: 80           add  a,b
4587: 13           inc  de
4588: 80           add  a,b
4589: 80           add  a,b
458a: 80           add  a,b
458b: 80           add  a,b
458c: 80           add  a,b
458d: 80           add  a,b
458e: 80           add  a,b
458f: 13           inc  de
4590: 80           add  a,b
4591: 13           inc  de
4592: 80           add  a,b
4593: 13           inc  de
4594: 80           add  a,b
4595: 80           add  a,b
4596: 80           add  a,b
4597: 80           add  a,b
4598: 13           inc  de
4599: 80           add  a,b
459a: 80           add  a,b
459b: 13           inc  de
459c: 80           add  a,b
459d: 80           add  a,b
459e: 13           inc  de
459f: 80           add  a,b
45a0: 00           nop
45a1: 00           nop
45a2: 00           nop
45a3: 80           add  a,b
45a4: 13           inc  de
45a5: 80           add  a,b
45a6: 80           add  a,b
45a7: 13           inc  de
45a8: 80           add  a,b
45a9: 80           add  a,b
45aa: 80           add  a,b
45ab: 80           add  a,b
45ac: 80           add  a,b
45ad: 80           add  a,b
45ae: 80           add  a,b
45af: 13           inc  de
45b0: 80           add  a,b
45b1: 13           inc  de
45b2: 80           add  a,b
45b3: 13           inc  de
45b4: 80           add  a,b
45b5: 80           add  a,b
45b6: 80           add  a,b
45b7: 80           add  a,b
45b8: 13           inc  de
45b9: 80           add  a,b
45ba: 80           add  a,b
45bb: 13           inc  de
45bc: 80           add  a,b
45bd: 80           add  a,b
45be: 13           inc  de
45bf: 80           add  a,b
45c0: 00           nop
45c1: 00           nop
45c2: 00           nop
45c3: 80           add  a,b
45c4: 13           inc  de
45c5: 80           add  a,b
45c6: 80           add  a,b
45c7: 5b           ld   e,e
45c8: 1c           inc  e
45c9: 1c           inc  e
45ca: 1c           inc  e
45cb: 1c           inc  e
45cc: 1c           inc  e
45cd: 1c           inc  e
45ce: 1c           inc  e
45cf: 57           ld   d,a
45d0: 80           add  a,b
45d1: 13           inc  de
45d2: 80           add  a,b
45d3: 5b           ld   e,e
45d4: 1c           inc  e
45d5: 1c           inc  e
45d6: 1c           inc  e
45d7: 1c           inc  e
45d8: 5e           ld   e,(hl)
45d9: 1c           inc  e
45da: 1c           inc  e
45db: 57           ld   d,a
45dc: 80           add  a,b
45dd: 80           add  a,b
45de: 13           inc  de
45df: 80           add  a,b
45e0: 00           nop
45e1: 00           nop
45e2: 00           nop
45e3: 80           add  a,b
45e4: 13           inc  de
45e5: 80           add  a,b
45e6: 80           add  a,b
45e7: 13           inc  de
45e8: 80           add  a,b
45e9: 80           add  a,b
45ea: 80           add  a,b
45eb: 80           add  a,b
45ec: 80           add  a,b
45ed: 80           add  a,b
45ee: 80           add  a,b
45ef: 13           inc  de
45f0: 80           add  a,b
45f1: 13           inc  de
45f2: 80           add  a,b
45f3: 13           inc  de
45f4: 80           add  a,b
45f5: 80           add  a,b
45f6: 80           add  a,b
45f7: 80           add  a,b
45f8: 80           add  a,b
45f9: 80           add  a,b
45fa: 80           add  a,b
45fb: 13           inc  de
45fc: 80           add  a,b
45fd: 80           add  a,b
45fe: 13           inc  de
45ff: 80           add  a,b
4600: 00           nop
4601: 00           nop
4602: 00           nop
4603: 80           add  a,b
4604: 13           inc  de
4605: 80           add  a,b
4606: 80           add  a,b
4607: 13           inc  de
4608: 80           add  a,b
4609: 80           add  a,b
460a: 80           add  a,b
460b: 80           add  a,b
460c: 80           add  a,b
460d: 80           add  a,b
460e: 80           add  a,b
460f: 13           inc  de
4610: 80           add  a,b
4611: 13           inc  de
4612: 80           add  a,b
4613: 13           inc  de
4614: 80           add  a,b
4615: 80           add  a,b
4616: 80           add  a,b
4617: 80           add  a,b
4618: 80           add  a,b
4619: 80           add  a,b
461a: 80           add  a,b
461b: 13           inc  de
461c: 80           add  a,b
461d: 80           add  a,b
461e: 13           inc  de
461f: 80           add  a,b
4620: 00           nop
4621: 00           nop
4622: 00           nop
4623: 80           add  a,b
4624: 13           inc  de
4625: 80           add  a,b
4626: 80           add  a,b
4627: 5a           ld   e,d
4628: 1c           inc  e
4629: 55           ld   d,l
462a: 80           add  a,b
462b: 80           add  a,b
462c: 80           add  a,b
462d: 80           add  a,b
462e: 80           add  a,b
462f: 5b           ld   e,e
4630: 5d           ld   e,l
4631: 5f           ld   e,a
4632: 5d           ld   e,l
4633: 57           ld   d,a
4634: 80           add  a,b
4635: 80           add  a,b
4636: 80           add  a,b
4637: 80           add  a,b
4638: 80           add  a,b
4639: 59           ld   e,c
463a: 1c           inc  e
463b: 56           ld   d,(hl)
463c: 80           add  a,b
463d: 80           add  a,b
463e: 13           inc  de
463f: 80           add  a,b
4640: 00           nop
4641: 00           nop
4642: 00           nop
4643: 80           add  a,b
4644: 13           inc  de
4645: 80           add  a,b
4646: 80           add  a,b
4647: 80           add  a,b
4648: 80           add  a,b
4649: 13           inc  de
464a: 80           add  a,b
464b: 80           add  a,b
464c: 80           add  a,b
464d: 80           add  a,b
464e: 59           ld   e,c
464f: 5f           ld   e,a
4650: 5f           ld   e,a
4651: 5f           ld   e,a
4652: 5f           ld   e,a
4653: 5f           ld   e,a
4654: 55           ld   d,l
4655: 80           add  a,b
4656: 80           add  a,b
4657: 80           add  a,b
4658: 80           add  a,b
4659: 13           inc  de
465a: 80           add  a,b
465b: 80           add  a,b
465c: 80           add  a,b
465d: 80           add  a,b
465e: 13           inc  de
465f: 80           add  a,b
4660: 00           nop
4661: 00           nop
4662: 00           nop
4663: 80           add  a,b
4664: 13           inc  de
4665: 80           add  a,b
4666: 80           add  a,b
4667: 80           add  a,b
4668: 80           add  a,b
4669: 13           inc  de
466a: 80           add  a,b
466b: 80           add  a,b
466c: 80           add  a,b
466d: 80           add  a,b
466e: 5b           ld   e,e
466f: 5f           ld   e,a
4670: 5f           ld   e,a
4671: 5f           ld   e,a
4672: 5f           ld   e,a
4673: 5f           ld   e,a
4674: 57           ld   d,a
4675: 80           add  a,b
4676: 80           add  a,b
4677: 80           add  a,b
4678: 80           add  a,b
4679: 13           inc  de
467a: 80           add  a,b
467b: 80           add  a,b
467c: 80           add  a,b
467d: 80           add  a,b
467e: 13           inc  de
467f: 80           add  a,b
4680: 00           nop
4681: 00           nop
4682: 00           nop
4683: 80           add  a,b
4684: 6a           ld   l,d
4685: 1c           inc  e
4686: 1c           inc  e
4687: 1c           inc  e
4688: 1c           inc  e
4689: 5e           ld   e,(hl)
468a: 1c           inc  e
468b: 1c           inc  e
468c: 1c           inc  e
468d: 1c           inc  e
468e: 5e           ld   e,(hl)
468f: 5e           ld   e,(hl)
4690: 5e           ld   e,(hl)
4691: 5e           ld   e,(hl)
4692: 5e           ld   e,(hl)
4693: 5e           ld   e,(hl)
4694: 5e           ld   e,(hl)
4695: 1c           inc  e
4696: 1c           inc  e
4697: 1c           inc  e
4698: 1c           inc  e
4699: 5e           ld   e,(hl)
469a: 1c           inc  e
469b: 1c           inc  e
469c: 1c           inc  e
469d: 1c           inc  e
469e: 66           ld   h,(hl)
469f: 80           add  a,b
46a0: 00           nop
46a1: 00           nop
46a2: 00           nop
46a3: 80           add  a,b
46a4: 80           add  a,b
46a5: 80           add  a,b
46a6: 80           add  a,b
46a7: 80           add  a,b
46a8: 80           add  a,b
46a9: 80           add  a,b
46aa: 80           add  a,b
46ab: 80           add  a,b
46ac: 80           add  a,b
46ad: 80           add  a,b
46ae: 80           add  a,b
46af: 80           add  a,b
46b0: 80           add  a,b
46b1: 80           add  a,b
46b2: 80           add  a,b
46b3: 80           add  a,b
46b4: 80           add  a,b
46b5: 80           add  a,b
46b6: 80           add  a,b
46b7: 80           add  a,b
46b8: 80           add  a,b
46b9: 80           add  a,b
46ba: 80           add  a,b
46bb: 80           add  a,b
46bc: 80           add  a,b
46bd: 80           add  a,b
46be: 80           add  a,b
46bf: 80           add  a,b
46c0: 00           nop
46c1: 00           nop
46c2: 00           nop
46c3: 00           nop
46c4: 00           nop
46c5: 00           nop
46c6: 00           nop
46c7: 00           nop
46c8: 00           nop
46c9: 00           nop
46ca: 00           nop
46cb: 00           nop
46cc: 00           nop
46cd: 00           nop
46ce: 00           nop
46cf: 00           nop
46d0: 00           nop
46d1: 00           nop
46d2: 00           nop
46d3: 00           nop
46d4: 00           nop
46d5: 00           nop
46d6: 00           nop
46d7: 00           nop
46d8: 00           nop
46d9: 00           nop
46da: 00           nop
46db: 00           nop
46dc: 00           nop
46dd: 00           nop
46de: 00           nop
46df: 00           nop
46e0: 00           nop
46e1: 00           nop
46e2: 00           nop
46e3: 00           nop
46e4: 00           nop
46e5: 00           nop
46e6: 00           nop
46e7: 00           nop
46e8: 00           nop
46e9: 00           nop
46ea: 00           nop
46eb: 00           nop
46ec: 00           nop
46ed: 00           nop
46ee: 00           nop
46ef: 00           nop
46f0: 00           nop
46f1: 42           ld   b,d
46f2: 00           nop
46f3: 00           nop
46f4: 00           nop
46f5: 00           nop
46f6: 00           nop
46f7: 00           nop
46f8: 00           nop
46f9: 00           nop
46fa: 00           nop
46fb: 00           nop
46fc: 00           nop
46fd: 00           nop
46fe: 00           nop
46ff: 00           nop
4700: 00           nop
4701: 00           nop
4702: 00           nop
4703: 00           nop
4704: 00           nop
4705: 00           nop
4706: 00           nop
4707: 00           nop
4708: 00           nop
4709: 00           nop
470a: 00           nop
470b: 00           nop
470c: 00           nop
470d: 00           nop
470e: 00           nop
470f: 00           nop
4710: 00           nop
4711: 00           nop
4712: 00           nop
4713: 00           nop
4714: 00           nop
4715: 00           nop
4716: 00           nop
4717: 00           nop
4718: 00           nop
4719: 00           nop
471a: 00           nop
471b: 00           nop
471c: 00           nop
471d: 00           nop
471e: 00           nop
471f: 00           nop
4720: 00           nop
4721: 00           nop
4722: 00           nop
4723: 00           nop
4724: 00           nop
4725: 00           nop
4726: 00           nop
4727: 00           nop
4728: 00           nop
4729: 00           nop
472a: 00           nop
472b: 00           nop
472c: 00           nop
472d: 00           nop
472e: 00           nop
472f: 00           nop
4730: 00           nop
4731: 00           nop
4732: 00           nop
4733: 00           nop
4734: 00           nop
4735: 00           nop
4736: 00           nop
4737: 00           nop
4738: 00           nop
4739: 00           nop
473a: 00           nop
473b: 00           nop
473c: 00           nop
473d: 00           nop
473e: 00           nop
473f: 00           nop
4740: 00           nop
4741: 00           nop
4742: 00           nop
4743: 80           add  a,b
4744: 80           add  a,b
4745: 80           add  a,b
4746: 80           add  a,b
4747: 80           add  a,b
4748: 80           add  a,b
4749: 80           add  a,b
474a: 80           add  a,b
474b: 80           add  a,b
474c: 80           add  a,b
474d: 80           add  a,b
474e: 80           add  a,b
474f: 80           add  a,b
4750: 80           add  a,b
4751: 80           add  a,b
4752: 80           add  a,b
4753: 80           add  a,b
4754: 80           add  a,b
4755: 80           add  a,b
4756: 80           add  a,b
4757: 80           add  a,b
4758: 80           add  a,b
4759: 80           add  a,b
475a: 80           add  a,b
475b: 80           add  a,b
475c: 80           add  a,b
475d: 80           add  a,b
475e: 80           add  a,b
475f: 80           add  a,b
4760: 00           nop
4761: 00           nop
4762: 00           nop
4763: 80           add  a,b
4764: 80           add  a,b
4765: 80           add  a,b
4766: 59           ld   e,c
4767: 1c           inc  e
4768: 1c           inc  e
4769: 1c           inc  e
476a: 1c           inc  e
476b: 5d           ld   e,l
476c: 1c           inc  e
476d: 1c           inc  e
476e: 1c           inc  e
476f: 1c           inc  e
4770: 1c           inc  e
4771: 5d           ld   e,l
4772: 1c           inc  e
4773: 1c           inc  e
4774: 1c           inc  e
4775: 1c           inc  e
4776: 1c           inc  e
4777: 1c           inc  e
4778: 5d           ld   e,l
4779: 1c           inc  e
477a: 1c           inc  e
477b: 1c           inc  e
477c: 55           ld   d,l
477d: 80           add  a,b
477e: 80           add  a,b
477f: 80           add  a,b
4780: 00           nop
4781: 00           nop
4782: 00           nop
4783: 80           add  a,b
4784: 80           add  a,b
4785: 80           add  a,b
4786: 13           inc  de
4787: 80           add  a,b
4788: 80           add  a,b
4789: 80           add  a,b
478a: 80           add  a,b
478b: 13           inc  de
478c: 80           add  a,b
478d: 80           add  a,b
478e: 80           add  a,b
478f: 80           add  a,b
4790: 80           add  a,b
4791: 13           inc  de
4792: 80           add  a,b
4793: 80           add  a,b
4794: 80           add  a,b
4795: 80           add  a,b
4796: 80           add  a,b
4797: 80           add  a,b
4798: 13           inc  de
4799: 80           add  a,b
479a: 80           add  a,b
479b: 80           add  a,b
479c: 13           inc  de
479d: 80           add  a,b
479e: 80           add  a,b
479f: 80           add  a,b
47a0: 00           nop
47a1: 00           nop
47a2: 00           nop
47a3: 80           add  a,b
47a4: 80           add  a,b
47a5: 80           add  a,b
47a6: 13           inc  de
47a7: 80           add  a,b
47a8: 80           add  a,b
47a9: 80           add  a,b
47aa: 80           add  a,b
47ab: 13           inc  de
47ac: 80           add  a,b
47ad: 80           add  a,b
47ae: 80           add  a,b
47af: 80           add  a,b
47b0: 80           add  a,b
47b1: 13           inc  de
47b2: 80           add  a,b
47b3: 80           add  a,b
47b4: 80           add  a,b
47b5: c0           ret  nz
47b6: 80           add  a,b
47b7: 80           add  a,b
47b8: 13           inc  de
47b9: 80           add  a,b
47ba: 80           add  a,b
47bb: 80           add  a,b
47bc: 13           inc  de
47bd: 80           add  a,b
47be: 80           add  a,b
47bf: 80           add  a,b
47c0: 00           nop
47c1: 00           nop
47c2: 00           nop
47c3: 80           add  a,b
47c4: 80           add  a,b
47c5: 80           add  a,b
47c6: 13           inc  de
47c7: 80           add  a,b
47c8: 80           add  a,b
47c9: 59           ld   e,c
47ca: 1c           inc  e
47cb: 5e           ld   e,(hl)
47cc: 1c           inc  e
47cd: 55           ld   d,l
47ce: 80           add  a,b
47cf: 80           add  a,b
47d0: 80           add  a,b
47d1: 13           inc  de
47d2: 80           add  a,b
47d3: 80           add  a,b
47d4: 80           add  a,b
47d5: 59           ld   e,c
47d6: 1c           inc  e
47d7: 1c           inc  e
47d8: 57           ld   d,a
47d9: 80           add  a,b
47da: 80           add  a,b
47db: 80           add  a,b
47dc: 13           inc  de
47dd: 80           add  a,b
47de: 90           sub  b
47df: 80           add  a,b
47e0: 00           nop
47e1: 00           nop
47e2: 00           nop
47e3: 80           add  a,b
47e4: 80           add  a,b
47e5: 80           add  a,b
47e6: 13           inc  de
47e7: 80           add  a,b
47e8: 80           add  a,b
47e9: 13           inc  de
47ea: 80           add  a,b
47eb: 80           add  a,b
47ec: 80           add  a,b
47ed: 13           inc  de
47ee: 80           add  a,b
47ef: 80           add  a,b
47f0: 80           add  a,b
47f1: 13           inc  de
47f2: 80           add  a,b
47f3: 80           add  a,b
47f4: 80           add  a,b
47f5: 13           inc  de
47f6: 80           add  a,b
47f7: 80           add  a,b
47f8: 13           inc  de
47f9: 80           add  a,b
47fa: 80           add  a,b
47fb: 80           add  a,b
47fc: 13           inc  de
47fd: 80           add  a,b
47fe: 90           sub  b
47ff: 80           add  a,b
4800: 00           nop
4801: 00           nop
4802: 00           nop
4803: 80           add  a,b
4804: 80           add  a,b
4805: 80           add  a,b
4806: 13           inc  de
4807: 80           add  a,b
4808: 80           add  a,b
4809: 13           inc  de
480a: 80           add  a,b
480b: 80           add  a,b
480c: 80           add  a,b
480d: 5a           ld   e,d
480e: 1c           inc  e
480f: 5c           ld   e,h
4810: 1c           inc  e
4811: 5e           ld   e,(hl)
4812: 1c           inc  e
4813: 5c           ld   e,h
4814: 1c           inc  e
4815: 56           ld   d,(hl)
4816: 90           sub  b
4817: 90           sub  b
4818: 5b           ld   e,e
4819: 1c           inc  e
481a: 1c           inc  e
481b: 1c           inc  e
481c: 57           ld   d,a
481d: 80           add  a,b
481e: 90           sub  b
481f: 80           add  a,b
4820: 00           nop
4821: 00           nop
4822: 00           nop
4823: 80           add  a,b
4824: 80           add  a,b
4825: 80           add  a,b
4826: 13           inc  de
4827: 80           add  a,b
4828: 80           add  a,b
4829: 13           inc  de
482a: 80           add  a,b
482b: 80           add  a,b
482c: 80           add  a,b
482d: 80           add  a,b
482e: 80           add  a,b
482f: 80           add  a,b
4830: 80           add  a,b
4831: 80           add  a,b
4832: 80           add  a,b
4833: 80           add  a,b
4834: 80           add  a,b
4835: 80           add  a,b
4836: 80           add  a,b
4837: 80           add  a,b
4838: 13           inc  de
4839: 80           add  a,b
483a: 80           add  a,b
483b: 80           add  a,b
483c: 13           inc  de
483d: 80           add  a,b
483e: 90           sub  b
483f: 80           add  a,b
4840: 00           nop
4841: 00           nop
4842: 00           nop
4843: 80           add  a,b
4844: 80           add  a,b
4845: 80           add  a,b
4846: 13           inc  de
4847: 80           add  a,b
4848: 80           add  a,b
4849: 13           inc  de
484a: 80           add  a,b
484b: 80           add  a,b
484c: 80           add  a,b
484d: 80           add  a,b
484e: 80           add  a,b
484f: 80           add  a,b
4850: 80           add  a,b
4851: 80           add  a,b
4852: 80           add  a,b
4853: 80           add  a,b
4854: 80           add  a,b
4855: 80           add  a,b
4856: 80           add  a,b
4857: 80           add  a,b
4858: 13           inc  de
4859: 80           add  a,b
485a: 80           add  a,b
485b: 80           add  a,b
485c: 13           inc  de
485d: 80           add  a,b
485e: 80           add  a,b
485f: 80           add  a,b
4860: 00           nop
4861: 00           nop
4862: 00           nop
4863: 80           add  a,b
4864: 59           ld   e,c
4865: 1c           inc  e
4866: 5e           ld   e,(hl)
4867: 1c           inc  e
4868: 1c           inc  e
4869: 5f           ld   e,a
486a: 1c           inc  e
486b: 1c           inc  e
486c: 1c           inc  e
486d: 6d           ld   l,l
486e: 1c           inc  e
486f: 5d           ld   e,l
4870: 1c           inc  e
4871: 5d           ld   e,l
4872: 1c           inc  e
4873: 5d           ld   e,l
4874: 1c           inc  e
4875: 6d           ld   l,l
4876: 1c           inc  e
4877: 1c           inc  e
4878: 5f           ld   e,a
4879: 1c           inc  e
487a: 1c           inc  e
487b: 1c           inc  e
487c: 5e           ld   e,(hl)
487d: 1c           inc  e
487e: 55           ld   d,l
487f: 80           add  a,b
4880: 00           nop
4881: 00           nop
4882: 00           nop
4883: 80           add  a,b
4884: 13           inc  de
4885: 80           add  a,b
4886: 80           add  a,b
4887: 80           add  a,b
4888: 80           add  a,b
4889: 13           inc  de
488a: 80           add  a,b
488b: 80           add  a,b
488c: 80           add  a,b
488d: 13           inc  de
488e: 80           add  a,b
488f: 13           inc  de
4890: 80           add  a,b
4891: 13           inc  de
4892: 80           add  a,b
4893: 13           inc  de
4894: 80           add  a,b
4895: 13           inc  de
4896: 80           add  a,b
4897: 80           add  a,b
4898: 13           inc  de
4899: 80           add  a,b
489a: 80           add  a,b
489b: 90           sub  b
489c: 80           add  a,b
489d: 80           add  a,b
489e: 13           inc  de
489f: 80           add  a,b
48a0: 00           nop
48a1: 00           nop
48a2: 00           nop
48a3: 80           add  a,b
48a4: 13           inc  de
48a5: 80           add  a,b
48a6: 80           add  a,b
48a7: 80           add  a,b
48a8: 80           add  a,b
48a9: 13           inc  de
48aa: 80           add  a,b
48ab: 80           add  a,b
48ac: 80           add  a,b
48ad: 5b           ld   e,e
48ae: 1c           inc  e
48af: 5f           ld   e,a
48b0: 1c           inc  e
48b1: 5f           ld   e,a
48b2: 1c           inc  e
48b3: 5f           ld   e,a
48b4: 1c           inc  e
48b5: 57           ld   d,a
48b6: 80           add  a,b
48b7: 80           add  a,b
48b8: 13           inc  de
48b9: 80           add  a,b
48ba: 80           add  a,b
48bb: 90           sub  b
48bc: 80           add  a,b
48bd: 80           add  a,b
48be: 13           inc  de
48bf: 80           add  a,b
48c0: 00           nop
48c1: 00           nop
48c2: 00           nop
48c3: 80           add  a,b
48c4: 13           inc  de
48c5: 80           add  a,b
48c6: 80           add  a,b
48c7: 80           add  a,b
48c8: 80           add  a,b
48c9: 13           inc  de
48ca: 80           add  a,b
48cb: 80           add  a,b
48cc: 80           add  a,b
48cd: 13           inc  de
48ce: 80           add  a,b
48cf: 13           inc  de
48d0: 80           add  a,b
48d1: 13           inc  de
48d2: 80           add  a,b
48d3: 13           inc  de
48d4: 80           add  a,b
48d5: 13           inc  de
48d6: 80           add  a,b
48d7: 80           add  a,b
48d8: 13           inc  de
48d9: 80           add  a,b
48da: 80           add  a,b
48db: 90           sub  b
48dc: 80           add  a,b
48dd: 80           add  a,b
48de: 13           inc  de
48df: 80           add  a,b
48e0: 00           nop
48e1: 00           nop
48e2: 00           nop
48e3: 80           add  a,b
48e4: 5b           ld   e,e
48e5: 1c           inc  e
48e6: 1c           inc  e
48e7: 1c           inc  e
48e8: 1c           inc  e
48e9: 5e           ld   e,(hl)
48ea: 1c           inc  e
48eb: 1c           inc  e
48ec: 1c           inc  e
48ed: 5f           ld   e,a
48ee: 1c           inc  e
48ef: 5f           ld   e,a
48f0: 1c           inc  e
48f1: 5f           ld   e,a
48f2: 1c           inc  e
48f3: 5f           ld   e,a
48f4: 1c           inc  e
48f5: 57           ld   d,a
48f6: 80           add  a,b
48f7: 80           add  a,b
48f8: 5b           ld   e,e
48f9: 1c           inc  e
48fa: 1c           inc  e
48fb: 1c           inc  e
48fc: 1c           inc  e
48fd: 1c           inc  e
48fe: 57           ld   d,a
48ff: 80           add  a,b
4900: 00           nop
4901: 00           nop
4902: 00           nop
4903: 80           add  a,b
4904: 13           inc  de
4905: 80           add  a,b
4906: 80           add  a,b
4907: 80           add  a,b
4908: 80           add  a,b
4909: 80           add  a,b
490a: 80           add  a,b
490b: 80           add  a,b
490c: 80           add  a,b
490d: 13           inc  de
490e: 80           add  a,b
490f: 13           inc  de
4910: 80           add  a,b
4911: 13           inc  de
4912: 80           add  a,b
4913: 13           inc  de
4914: 80           add  a,b
4915: 13           inc  de
4916: 80           add  a,b
4917: 80           add  a,b
4918: 13           inc  de
4919: 80           add  a,b
491a: 80           add  a,b
491b: 90           sub  b
491c: 80           add  a,b
491d: 80           add  a,b
491e: 13           inc  de
491f: 80           add  a,b
4920: 00           nop
4921: 00           nop
4922: 00           nop
4923: 80           add  a,b
4924: 13           inc  de
4925: 80           add  a,b
4926: 80           add  a,b
4927: 80           add  a,b
4928: 80           add  a,b
4929: 80           add  a,b
492a: 80           add  a,b
492b: 80           add  a,b
492c: 80           add  a,b
492d: 5b           ld   e,e
492e: 1c           inc  e
492f: 5f           ld   e,a
4930: 1c           inc  e
4931: 5f           ld   e,a
4932: 1c           inc  e
4933: 5f           ld   e,a
4934: 1c           inc  e
4935: 5f           ld   e,a
4936: 1c           inc  e
4937: 1c           inc  e
4938: 57           ld   d,a
4939: 80           add  a,b
493a: 80           add  a,b
493b: 90           sub  b
493c: 80           add  a,b
493d: 80           add  a,b
493e: 13           inc  de
493f: 80           add  a,b
4940: 00           nop
4941: 00           nop
4942: 00           nop
4943: 80           add  a,b
4944: 13           inc  de
4945: 80           add  a,b
4946: 80           add  a,b
4947: 80           add  a,b
4948: 80           add  a,b
4949: 80           add  a,b
494a: 80           add  a,b
494b: 80           add  a,b
494c: 80           add  a,b
494d: 13           inc  de
494e: 80           add  a,b
494f: 13           inc  de
4950: 80           add  a,b
4951: 13           inc  de
4952: 80           add  a,b
4953: 13           inc  de
4954: 80           add  a,b
4955: 13           inc  de
4956: 80           add  a,b
4957: 80           add  a,b
4958: 13           inc  de
4959: 80           add  a,b
495a: 80           add  a,b
495b: 90           sub  b
495c: 80           add  a,b
495d: 80           add  a,b
495e: 13           inc  de
495f: 80           add  a,b
4960: 00           nop
4961: 00           nop
4962: 00           nop
4963: 80           add  a,b
4964: 5b           ld   e,e
4965: 1c           inc  e
4966: 1c           inc  e
4967: 5d           ld   e,l
4968: 1c           inc  e
4969: 1c           inc  e
496a: 1c           inc  e
496b: 1c           inc  e
496c: 1c           inc  e
496d: 6e           ld   l,(hl)
496e: 1c           inc  e
496f: 5f           ld   e,a
4970: 1c           inc  e
4971: 5f           ld   e,a
4972: 1c           inc  e
4973: 5f           ld   e,a
4974: 1c           inc  e
4975: 66           ld   h,(hl)
4976: 80           add  a,b
4977: 80           add  a,b
4978: 13           inc  de
4979: 80           add  a,b
497a: 80           add  a,b
497b: 59           ld   e,c
497c: 1c           inc  e
497d: 1c           inc  e
497e: 57           ld   d,a
497f: 80           add  a,b
4980: 00           nop
4981: 00           nop
4982: 00           nop
4983: 80           add  a,b
4984: 13           inc  de
4985: 80           add  a,b
4986: 80           add  a,b
4987: 13           inc  de
4988: 80           add  a,b
4989: 80           add  a,b
498a: 80           add  a,b
498b: 80           add  a,b
498c: 80           add  a,b
498d: 80           add  a,b
498e: 80           add  a,b
498f: 13           inc  de
4990: 80           add  a,b
4991: 13           inc  de
4992: 80           add  a,b
4993: 13           inc  de
4994: 80           add  a,b
4995: 80           add  a,b
4996: 80           add  a,b
4997: 80           add  a,b
4998: 13           inc  de
4999: 80           add  a,b
499a: 80           add  a,b
499b: 13           inc  de
499c: 80           add  a,b
499d: 80           add  a,b
499e: 13           inc  de
499f: 80           add  a,b
49a0: 00           nop
49a1: 00           nop
49a2: 00           nop
49a3: 80           add  a,b
49a4: 13           inc  de
49a5: 80           add  a,b
49a6: 80           add  a,b
49a7: 13           inc  de
49a8: 80           add  a,b
49a9: 80           add  a,b
49aa: 80           add  a,b
49ab: 80           add  a,b
49ac: 80           add  a,b
49ad: 80           add  a,b
49ae: 80           add  a,b
49af: 13           inc  de
49b0: 80           add  a,b
49b1: 13           inc  de
49b2: 80           add  a,b
49b3: 13           inc  de
49b4: 80           add  a,b
49b5: 80           add  a,b
49b6: 80           add  a,b
49b7: 80           add  a,b
49b8: 13           inc  de
49b9: 80           add  a,b
49ba: 80           add  a,b
49bb: 13           inc  de
49bc: 80           add  a,b
49bd: 80           add  a,b
49be: 13           inc  de
49bf: 80           add  a,b
49c0: 00           nop
49c1: 00           nop
49c2: 00           nop
49c3: 80           add  a,b
49c4: 13           inc  de
49c5: 80           add  a,b
49c6: 80           add  a,b
49c7: 5b           ld   e,e
49c8: 1c           inc  e
49c9: 1c           inc  e
49ca: 1c           inc  e
49cb: 1c           inc  e
49cc: 1c           inc  e
49cd: 1c           inc  e
49ce: 1c           inc  e
49cf: 57           ld   d,a
49d0: 80           add  a,b
49d1: 13           inc  de
49d2: 80           add  a,b
49d3: 5b           ld   e,e
49d4: 1c           inc  e
49d5: 1c           inc  e
49d6: 1c           inc  e
49d7: 1c           inc  e
49d8: 5e           ld   e,(hl)
49d9: 1c           inc  e
49da: 1c           inc  e
49db: 57           ld   d,a
49dc: 80           add  a,b
49dd: 80           add  a,b
49de: 13           inc  de
49df: 80           add  a,b
49e0: 00           nop
49e1: 00           nop
49e2: 00           nop
49e3: 80           add  a,b
49e4: 13           inc  de
49e5: 80           add  a,b
49e6: 80           add  a,b
49e7: 13           inc  de
49e8: 80           add  a,b
49e9: 80           add  a,b
49ea: 80           add  a,b
49eb: 80           add  a,b
49ec: 80           add  a,b
49ed: 80           add  a,b
49ee: 80           add  a,b
49ef: 13           inc  de
49f0: 80           add  a,b
49f1: 13           inc  de
49f2: 80           add  a,b
49f3: 13           inc  de
49f4: 80           add  a,b
49f5: 80           add  a,b
49f6: 80           add  a,b
49f7: 80           add  a,b
49f8: 80           add  a,b
49f9: 80           add  a,b
49fa: 80           add  a,b
49fb: 13           inc  de
49fc: 80           add  a,b
49fd: 80           add  a,b
49fe: 13           inc  de
49ff: 80           add  a,b
4a00: 00           nop
4a01: 00           nop
4a02: 00           nop
4a03: 80           add  a,b
4a04: 13           inc  de
4a05: 80           add  a,b
4a06: 80           add  a,b
4a07: 13           inc  de
4a08: 80           add  a,b
4a09: 80           add  a,b
4a0a: 80           add  a,b
4a0b: 80           add  a,b
4a0c: 80           add  a,b
4a0d: 80           add  a,b
4a0e: 80           add  a,b
4a0f: 13           inc  de
4a10: 80           add  a,b
4a11: 13           inc  de
4a12: 80           add  a,b
4a13: 13           inc  de
4a14: 80           add  a,b
4a15: 80           add  a,b
4a16: 80           add  a,b
4a17: 80           add  a,b
4a18: 80           add  a,b
4a19: 80           add  a,b
4a1a: 80           add  a,b
4a1b: 13           inc  de
4a1c: 80           add  a,b
4a1d: 80           add  a,b
4a1e: 13           inc  de
4a1f: 80           add  a,b
4a20: 00           nop
4a21: 00           nop
4a22: 00           nop
4a23: 80           add  a,b
4a24: 13           inc  de
4a25: 80           add  a,b
4a26: 80           add  a,b
4a27: 5a           ld   e,d
4a28: 1c           inc  e
4a29: 55           ld   d,l
4a2a: 80           add  a,b
4a2b: 80           add  a,b
4a2c: 80           add  a,b
4a2d: 80           add  a,b
4a2e: 80           add  a,b
4a2f: 53           ld   d,e
4a30: c0           ret  nz
4a31: 53           ld   d,e
4a32: c0           ret  nz
4a33: 53           ld   d,e
4a34: 80           add  a,b
4a35: 80           add  a,b
4a36: 80           add  a,b
4a37: 80           add  a,b
4a38: 80           add  a,b
4a39: 59           ld   e,c
4a3a: 1c           inc  e
4a3b: 56           ld   d,(hl)
4a3c: 80           add  a,b
4a3d: 80           add  a,b
4a3e: 13           inc  de
4a3f: 80           add  a,b
4a40: 00           nop
4a41: 00           nop
4a42: 00           nop
4a43: 80           add  a,b
4a44: 13           inc  de
4a45: 80           add  a,b
4a46: 80           add  a,b
4a47: 80           add  a,b
4a48: 80           add  a,b
4a49: 13           inc  de
4a4a: 80           add  a,b
4a4b: 80           add  a,b
4a4c: 80           add  a,b
4a4d: 80           add  a,b
4a4e: 59           ld   e,c
4a4f: 57           ld   d,a
4a50: c0           ret  nz
4a51: 53           ld   d,e
4a52: c0           ret  nz
4a53: 5b           ld   e,e
4a54: 55           ld   d,l
4a55: 80           add  a,b
4a56: 80           add  a,b
4a57: 80           add  a,b
4a58: 80           add  a,b
4a59: 13           inc  de
4a5a: 80           add  a,b
4a5b: 80           add  a,b
4a5c: 80           add  a,b
4a5d: 80           add  a,b
4a5e: 13           inc  de
4a5f: 80           add  a,b
4a60: 00           nop
4a61: 00           nop
4a62: 00           nop
4a63: 80           add  a,b
4a64: 13           inc  de
4a65: 80           add  a,b
4a66: 80           add  a,b
4a67: 80           add  a,b
4a68: 80           add  a,b
4a69: 13           inc  de
4a6a: 80           add  a,b
4a6b: 80           add  a,b
4a6c: 80           add  a,b
4a6d: 80           add  a,b
4a6e: 5b           ld   e,e
4a6f: 57           ld   d,a
4a70: c0           ret  nz
4a71: 53           ld   d,e
4a72: c0           ret  nz
4a73: 5b           ld   e,e
4a74: 57           ld   d,a
4a75: 80           add  a,b
4a76: 80           add  a,b
4a77: 80           add  a,b
4a78: 80           add  a,b
4a79: 13           inc  de
4a7a: 80           add  a,b
4a7b: 80           add  a,b
4a7c: 80           add  a,b
4a7d: 80           add  a,b
4a7e: 13           inc  de
4a7f: 80           add  a,b
4a80: 00           nop
4a81: 00           nop
4a82: 00           nop
4a83: 80           add  a,b
4a84: 5a           ld   e,d
4a85: 1c           inc  e
4a86: 1c           inc  e
4a87: 1c           inc  e
4a88: 1c           inc  e
4a89: 5e           ld   e,(hl)
4a8a: 1c           inc  e
4a8b: 1c           inc  e
4a8c: 1c           inc  e
4a8d: 1c           inc  e
4a8e: 5e           ld   e,(hl)
4a8f: 5e           ld   e,(hl)
4a90: 5c           ld   e,h
4a91: 5e           ld   e,(hl)
4a92: 5c           ld   e,h
4a93: 5e           ld   e,(hl)
4a94: 5e           ld   e,(hl)
4a95: 1c           inc  e
4a96: 1c           inc  e
4a97: 1c           inc  e
4a98: 1c           inc  e
4a99: 5e           ld   e,(hl)
4a9a: 1c           inc  e
4a9b: 1c           inc  e
4a9c: 1c           inc  e
4a9d: 1c           inc  e
4a9e: 56           ld   d,(hl)
4a9f: 80           add  a,b
4aa0: 00           nop
4aa1: 00           nop
4aa2: 00           nop
4aa3: 80           add  a,b
4aa4: 80           add  a,b
4aa5: 80           add  a,b
4aa6: 80           add  a,b
4aa7: 80           add  a,b
4aa8: 80           add  a,b
4aa9: 80           add  a,b
4aaa: 80           add  a,b
4aab: 80           add  a,b
4aac: 80           add  a,b
4aad: 80           add  a,b
4aae: 80           add  a,b
4aaf: 80           add  a,b
4ab0: 80           add  a,b
4ab1: 80           add  a,b
4ab2: 80           add  a,b
4ab3: 80           add  a,b
4ab4: 80           add  a,b
4ab5: 80           add  a,b
4ab6: 80           add  a,b
4ab7: 80           add  a,b
4ab8: 80           add  a,b
4ab9: 80           add  a,b
4aba: 80           add  a,b
4abb: 80           add  a,b
4abc: 80           add  a,b
4abd: 80           add  a,b
4abe: 80           add  a,b
4abf: 80           add  a,b
4ac0: 00           nop
4ac1: 00           nop
4ac2: 00           nop
4ac3: 00           nop
4ac4: 00           nop
4ac5: 00           nop
4ac6: 00           nop
4ac7: 00           nop
4ac8: 00           nop
4ac9: 00           nop
4aca: 00           nop
4acb: 00           nop
4acc: 00           nop
4acd: 00           nop
4ace: 00           nop
4acf: 00           nop
4ad0: 00           nop
4ad1: 00           nop
4ad2: 00           nop
4ad3: 00           nop
4ad4: 00           nop
4ad5: 00           nop
4ad6: 00           nop
4ad7: 00           nop
4ad8: 00           nop
4ad9: 00           nop
4ada: 00           nop
4adb: 00           nop
4adc: 00           nop
4add: 00           nop
4ade: 00           nop
4adf: 00           nop
4ae0: 00           nop
4ae1: 00           nop
4ae2: 00           nop
4ae3: 00           nop
4ae4: 00           nop
4ae5: 00           nop
4ae6: 00           nop
4ae7: 00           nop
4ae8: 00           nop
4ae9: 00           nop
4aea: 00           nop
4aeb: 00           nop
4aec: 00           nop
4aed: 00           nop
4aee: 00           nop
4aef: 00           nop
4af0: 00           nop
4af1: 42           ld   b,d
4af2: 00           nop
4af3: 00           nop
4af4: 00           nop
4af5: 00           nop
4af6: 00           nop
4af7: 00           nop
4af8: 00           nop
4af9: 00           nop
4afa: 00           nop
4afb: 00           nop
4afc: 00           nop
4afd: 00           nop
4afe: 00           nop
4aff: 00           nop
4b00: 00           nop
4b01: 00           nop
4b02: 00           nop
4b03: 00           nop
4b04: 00           nop
4b05: 00           nop
4b06: 00           nop
4b07: 00           nop
4b08: 00           nop
4b09: 00           nop
4b0a: 00           nop
4b0b: 00           nop
4b0c: 00           nop
4b0d: 00           nop
4b0e: 00           nop
4b0f: 00           nop
4b10: 00           nop
4b11: 00           nop
4b12: 00           nop
4b13: 00           nop
4b14: 00           nop
4b15: 00           nop
4b16: 00           nop
4b17: 00           nop
4b18: 00           nop
4b19: 00           nop
4b1a: 00           nop
4b1b: 00           nop
4b1c: 00           nop
4b1d: 00           nop
4b1e: 00           nop
4b1f: 00           nop
4b20: 00           nop
4b21: 00           nop
4b22: 00           nop
4b23: 00           nop
4b24: 00           nop
4b25: 00           nop
4b26: 00           nop
4b27: 00           nop
4b28: 00           nop
4b29: 00           nop
4b2a: 00           nop
4b2b: 00           nop
4b2c: 00           nop
4b2d: 00           nop
4b2e: 00           nop
4b2f: 00           nop
4b30: 00           nop
4b31: 00           nop
4b32: 00           nop
4b33: 00           nop
4b34: 00           nop
4b35: 00           nop
4b36: 00           nop
4b37: 00           nop
4b38: 00           nop
4b39: 00           nop
4b3a: 00           nop
4b3b: 00           nop
4b3c: 00           nop
4b3d: 00           nop
4b3e: 00           nop
4b3f: 00           nop
4b40: 00           nop
4b41: 00           nop
4b42: 00           nop
4b43: 80           add  a,b
4b44: 80           add  a,b
4b45: 80           add  a,b
4b46: 80           add  a,b
4b47: 80           add  a,b
4b48: 80           add  a,b
4b49: 80           add  a,b
4b4a: 80           add  a,b
4b4b: 80           add  a,b
4b4c: 80           add  a,b
4b4d: 80           add  a,b
4b4e: 80           add  a,b
4b4f: 80           add  a,b
4b50: 80           add  a,b
4b51: 80           add  a,b
4b52: 80           add  a,b
4b53: 80           add  a,b
4b54: 80           add  a,b
4b55: 80           add  a,b
4b56: 80           add  a,b
4b57: 80           add  a,b
4b58: 80           add  a,b
4b59: 80           add  a,b
4b5a: 80           add  a,b
4b5b: 80           add  a,b
4b5c: 80           add  a,b
4b5d: 80           add  a,b
4b5e: 80           add  a,b
4b5f: 80           add  a,b
4b60: 00           nop
4b61: 00           nop
4b62: 00           nop
4b63: 80           add  a,b
4b64: 80           add  a,b
4b65: 80           add  a,b
4b66: 59           ld   e,c
4b67: 1c           inc  e
4b68: 1c           inc  e
4b69: 1c           inc  e
4b6a: 1c           inc  e
4b6b: 5d           ld   e,l
4b6c: 1c           inc  e
4b6d: 1c           inc  e
4b6e: 1c           inc  e
4b6f: 1c           inc  e
4b70: 1c           inc  e
4b71: 5d           ld   e,l
4b72: 1c           inc  e
4b73: 1c           inc  e
4b74: 1c           inc  e
4b75: 1c           inc  e
4b76: 1c           inc  e
4b77: 1c           inc  e
4b78: 5d           ld   e,l
4b79: 1c           inc  e
4b7a: 1c           inc  e
4b7b: 1c           inc  e
4b7c: 55           ld   d,l
4b7d: 80           add  a,b
4b7e: 80           add  a,b
4b7f: 80           add  a,b
4b80: 00           nop
4b81: 00           nop
4b82: 80           add  a,b
4b83: 80           add  a,b
4b84: 80           add  a,b
4b85: 80           add  a,b
4b86: 13           inc  de
4b87: 80           add  a,b
4b88: 80           add  a,b
4b89: 80           add  a,b
4b8a: 80           add  a,b
4b8b: 13           inc  de
4b8c: 80           add  a,b
4b8d: 80           add  a,b
4b8e: 80           add  a,b
4b8f: 80           add  a,b
4b90: 80           add  a,b
4b91: 13           inc  de
4b92: 80           add  a,b
4b93: 80           add  a,b
4b94: 80           add  a,b
4b95: 80           add  a,b
4b96: 80           add  a,b
4b97: 80           add  a,b
4b98: 13           inc  de
4b99: 80           add  a,b
4b9a: 80           add  a,b
4b9b: 80           add  a,b
4b9c: 13           inc  de
4b9d: 80           add  a,b
4b9e: 80           add  a,b
4b9f: 80           add  a,b
4ba0: 80           add  a,b
4ba1: 00           nop
4ba2: 80           add  a,b
4ba3: 80           add  a,b
4ba4: 80           add  a,b
4ba5: 80           add  a,b
4ba6: 13           inc  de
4ba7: 80           add  a,b
4ba8: 80           add  a,b
4ba9: 80           add  a,b
4baa: 80           add  a,b
4bab: 13           inc  de
4bac: 80           add  a,b
4bad: 80           add  a,b
4bae: 80           add  a,b
4baf: 80           add  a,b
4bb0: 80           add  a,b
4bb1: 13           inc  de
4bb2: 80           add  a,b
4bb3: 80           add  a,b
4bb4: 80           add  a,b
4bb5: c0           ret  nz
4bb6: 80           add  a,b
4bb7: 80           add  a,b
4bb8: 13           inc  de
4bb9: 80           add  a,b
4bba: 80           add  a,b
4bbb: 80           add  a,b
4bbc: 13           inc  de
4bbd: 80           add  a,b
4bbe: 80           add  a,b
4bbf: 80           add  a,b
4bc0: 80           add  a,b
4bc1: 00           nop
4bc2: 1c           inc  e
4bc3: 1c           inc  e
4bc4: 1c           inc  e
4bc5: 1c           inc  e
4bc6: 57           ld   d,a
4bc7: 80           add  a,b
4bc8: 80           add  a,b
4bc9: 59           ld   e,c
4bca: 1c           inc  e
4bcb: 6e           ld   l,(hl)
4bcc: 1c           inc  e
4bcd: 55           ld   d,l
4bce: 80           add  a,b
4bcf: 80           add  a,b
4bd0: 80           add  a,b
4bd1: 13           inc  de
4bd2: 80           add  a,b
4bd3: 80           add  a,b
4bd4: 80           add  a,b
4bd5: 59           ld   e,c
4bd6: 1c           inc  e
4bd7: 1c           inc  e
4bd8: 67           ld   h,a
4bd9: 80           add  a,b
4bda: 80           add  a,b
4bdb: 80           add  a,b
4bdc: 5b           ld   e,e
4bdd: 1c           inc  e
4bde: 1c           inc  e
4bdf: 1c           inc  e
4be0: 1c           inc  e
4be1: 0c           inc  c
4be2: 80           add  a,b
4be3: 80           add  a,b
4be4: 80           add  a,b
4be5: 80           add  a,b
4be6: 13           inc  de
4be7: 80           add  a,b
4be8: 80           add  a,b
4be9: 13           inc  de
4bea: 80           add  a,b
4beb: 80           add  a,b
4bec: 80           add  a,b
4bed: 13           inc  de
4bee: 80           add  a,b
4bef: 80           add  a,b
4bf0: 80           add  a,b
4bf1: 13           inc  de
4bf2: 80           add  a,b
4bf3: 80           add  a,b
4bf4: 80           add  a,b
4bf5: 13           inc  de
4bf6: 80           add  a,b
4bf7: 80           add  a,b
4bf8: 13           inc  de
4bf9: 80           add  a,b
4bfa: 80           add  a,b
4bfb: 80           add  a,b
4bfc: 13           inc  de
4bfd: 80           add  a,b
4bfe: 90           sub  b
4bff: 80           add  a,b
4c00: 80           add  a,b
4c01: 00           nop
4c02: 80           add  a,b
4c03: 80           add  a,b
4c04: 80           add  a,b
4c05: 80           add  a,b
4c06: 13           inc  de
4c07: 80           add  a,b
4c08: 80           add  a,b
4c09: 13           inc  de
4c0a: 80           add  a,b
4c0b: 80           add  a,b
4c0c: 80           add  a,b
4c0d: 5a           ld   e,d
4c0e: 1c           inc  e
4c0f: 5c           ld   e,h
4c10: 1c           inc  e
4c11: 5e           ld   e,(hl)
4c12: 1c           inc  e
4c13: 5c           ld   e,h
4c14: 1c           inc  e
4c15: 56           ld   d,(hl)
4c16: 90           sub  b
4c17: 90           sub  b
4c18: 5b           ld   e,e
4c19: 1c           inc  e
4c1a: 1c           inc  e
4c1b: 1c           inc  e
4c1c: 57           ld   d,a
4c1d: 80           add  a,b
4c1e: 90           sub  b
4c1f: 80           add  a,b
4c20: 80           add  a,b
4c21: 00           nop
4c22: 00           nop
4c23: 80           add  a,b
4c24: 80           add  a,b
4c25: 80           add  a,b
4c26: 13           inc  de
4c27: 80           add  a,b
4c28: 80           add  a,b
4c29: 13           inc  de
4c2a: 80           add  a,b
4c2b: 80           add  a,b
4c2c: 80           add  a,b
4c2d: 80           add  a,b
4c2e: 80           add  a,b
4c2f: 80           add  a,b
4c30: 80           add  a,b
4c31: 80           add  a,b
4c32: 80           add  a,b
4c33: 80           add  a,b
4c34: 80           add  a,b
4c35: 80           add  a,b
4c36: 80           add  a,b
4c37: 80           add  a,b
4c38: 13           inc  de
4c39: 80           add  a,b
4c3a: 80           add  a,b
4c3b: 80           add  a,b
4c3c: 13           inc  de
4c3d: 80           add  a,b
4c3e: 90           sub  b
4c3f: 80           add  a,b
4c40: 00           nop
4c41: 00           nop
4c42: 00           nop
4c43: 80           add  a,b
4c44: 80           add  a,b
4c45: 80           add  a,b
4c46: 13           inc  de
4c47: 80           add  a,b
4c48: 80           add  a,b
4c49: 13           inc  de
4c4a: 80           add  a,b
4c4b: 80           add  a,b
4c4c: 80           add  a,b
4c4d: 80           add  a,b
4c4e: 80           add  a,b
4c4f: 80           add  a,b
4c50: 80           add  a,b
4c51: 80           add  a,b
4c52: 80           add  a,b
4c53: 80           add  a,b
4c54: 80           add  a,b
4c55: 80           add  a,b
4c56: 80           add  a,b
4c57: 80           add  a,b
4c58: 13           inc  de
4c59: 80           add  a,b
4c5a: 80           add  a,b
4c5b: 80           add  a,b
4c5c: 13           inc  de
4c5d: 80           add  a,b
4c5e: 80           add  a,b
4c5f: 80           add  a,b
4c60: 00           nop
4c61: 00           nop
4c62: 00           nop
4c63: 80           add  a,b
4c64: 59           ld   e,c
4c65: 1c           inc  e
4c66: 5e           ld   e,(hl)
4c67: 1c           inc  e
4c68: 1c           inc  e
4c69: 5f           ld   e,a
4c6a: 1c           inc  e
4c6b: 1c           inc  e
4c6c: 1c           inc  e
4c6d: 4d           ld   c,l
4c6e: 1c           inc  e
4c6f: 5d           ld   e,l
4c70: 1c           inc  e
4c71: 5d           ld   e,l
4c72: 1c           inc  e
4c73: 5d           ld   e,l
4c74: 1c           inc  e
4c75: 4d           ld   c,l
4c76: 1c           inc  e
4c77: 1c           inc  e
4c78: 5f           ld   e,a
4c79: 1c           inc  e
4c7a: 1c           inc  e
4c7b: 1c           inc  e
4c7c: 5e           ld   e,(hl)
4c7d: 1c           inc  e
4c7e: 55           ld   d,l
4c7f: 80           add  a,b
4c80: 00           nop
4c81: 00           nop
4c82: 00           nop
4c83: 80           add  a,b
4c84: 13           inc  de
4c85: 80           add  a,b
4c86: 80           add  a,b
4c87: 80           add  a,b
4c88: 80           add  a,b
4c89: 13           inc  de
4c8a: 80           add  a,b
4c8b: 80           add  a,b
4c8c: 80           add  a,b
4c8d: 13           inc  de
4c8e: 80           add  a,b
4c8f: 13           inc  de
4c90: 80           add  a,b
4c91: 13           inc  de
4c92: 80           add  a,b
4c93: 13           inc  de
4c94: 80           add  a,b
4c95: 13           inc  de
4c96: 80           add  a,b
4c97: 80           add  a,b
4c98: 13           inc  de
4c99: 80           add  a,b
4c9a: 80           add  a,b
4c9b: 90           sub  b
4c9c: 80           add  a,b
4c9d: 80           add  a,b
4c9e: 13           inc  de
4c9f: 80           add  a,b
4ca0: 00           nop
4ca1: 00           nop
4ca2: 00           nop
4ca3: 80           add  a,b
4ca4: 13           inc  de
4ca5: 80           add  a,b
4ca6: 80           add  a,b
4ca7: 80           add  a,b
4ca8: 80           add  a,b
4ca9: 13           inc  de
4caa: 80           add  a,b
4cab: 80           add  a,b
4cac: 80           add  a,b
4cad: 5b           ld   e,e
4cae: 1c           inc  e
4caf: 5f           ld   e,a
4cb0: 1c           inc  e
4cb1: 5f           ld   e,a
4cb2: 1c           inc  e
4cb3: 5f           ld   e,a
4cb4: 1c           inc  e
4cb5: 57           ld   d,a
4cb6: 80           add  a,b
4cb7: 80           add  a,b
4cb8: 13           inc  de
4cb9: 80           add  a,b
4cba: 80           add  a,b
4cbb: 90           sub  b
4cbc: 80           add  a,b
4cbd: 80           add  a,b
4cbe: 13           inc  de
4cbf: 80           add  a,b
4cc0: 00           nop
4cc1: 00           nop
4cc2: 00           nop
4cc3: 80           add  a,b
4cc4: 13           inc  de
4cc5: 80           add  a,b
4cc6: 80           add  a,b
4cc7: 80           add  a,b
4cc8: 80           add  a,b
4cc9: 13           inc  de
4cca: 80           add  a,b
4ccb: 80           add  a,b
4ccc: 80           add  a,b
4ccd: 13           inc  de
4cce: 80           add  a,b
4ccf: 13           inc  de
4cd0: 80           add  a,b
4cd1: 13           inc  de
4cd2: 80           add  a,b
4cd3: 13           inc  de
4cd4: 80           add  a,b
4cd5: 13           inc  de
4cd6: 80           add  a,b
4cd7: 80           add  a,b
4cd8: 13           inc  de
4cd9: 80           add  a,b
4cda: 80           add  a,b
4cdb: 90           sub  b
4cdc: 80           add  a,b
4cdd: 80           add  a,b
4cde: 13           inc  de
4cdf: 80           add  a,b
4ce0: 00           nop
4ce1: 00           nop
4ce2: 00           nop
4ce3: 80           add  a,b
4ce4: 5b           ld   e,e
4ce5: 1c           inc  e
4ce6: 1c           inc  e
4ce7: 1c           inc  e
4ce8: 1c           inc  e
4ce9: 5e           ld   e,(hl)
4cea: 1c           inc  e
4ceb: 1c           inc  e
4cec: 1c           inc  e
4ced: 5f           ld   e,a
4cee: 1c           inc  e
4cef: 5f           ld   e,a
4cf0: 1c           inc  e
4cf1: 4f           ld   c,a
4cf2: 1c           inc  e
4cf3: 5f           ld   e,a
4cf4: 1c           inc  e
4cf5: 57           ld   d,a
4cf6: 80           add  a,b
4cf7: 80           add  a,b
4cf8: 5b           ld   e,e
4cf9: 1c           inc  e
4cfa: 1c           inc  e
4cfb: 1c           inc  e
4cfc: 1c           inc  e
4cfd: 1c           inc  e
4cfe: 57           ld   d,a
4cff: 80           add  a,b
4d00: 00           nop
4d01: 00           nop
4d02: 00           nop
4d03: 80           add  a,b
4d04: 13           inc  de
4d05: 80           add  a,b
4d06: 80           add  a,b
4d07: 80           add  a,b
4d08: 80           add  a,b
4d09: 80           add  a,b
4d0a: 80           add  a,b
4d0b: 80           add  a,b
4d0c: 80           add  a,b
4d0d: 13           inc  de
4d0e: 80           add  a,b
4d0f: 13           inc  de
4d10: 80           add  a,b
4d11: 13           inc  de
4d12: 80           add  a,b
4d13: 13           inc  de
4d14: 80           add  a,b
4d15: 13           inc  de
4d16: 80           add  a,b
4d17: 80           add  a,b
4d18: 13           inc  de
4d19: 80           add  a,b
4d1a: 80           add  a,b
4d1b: 90           sub  b
4d1c: 80           add  a,b
4d1d: 80           add  a,b
4d1e: 13           inc  de
4d1f: 80           add  a,b
4d20: 00           nop
4d21: 00           nop
4d22: 00           nop
4d23: 80           add  a,b
4d24: 13           inc  de
4d25: 80           add  a,b
4d26: 80           add  a,b
4d27: 80           add  a,b
4d28: 80           add  a,b
4d29: 80           add  a,b
4d2a: 80           add  a,b
4d2b: 80           add  a,b
4d2c: 80           add  a,b
4d2d: 5b           ld   e,e
4d2e: 1c           inc  e
4d2f: 5f           ld   e,a
4d30: 1c           inc  e
4d31: 5f           ld   e,a
4d32: 1c           inc  e
4d33: 5f           ld   e,a
4d34: 1c           inc  e
4d35: 5f           ld   e,a
4d36: 1c           inc  e
4d37: 1c           inc  e
4d38: 57           ld   d,a
4d39: 80           add  a,b
4d3a: 80           add  a,b
4d3b: 90           sub  b
4d3c: 80           add  a,b
4d3d: 80           add  a,b
4d3e: 13           inc  de
4d3f: 80           add  a,b
4d40: 00           nop
4d41: 00           nop
4d42: 00           nop
4d43: 80           add  a,b
4d44: 13           inc  de
4d45: 80           add  a,b
4d46: 80           add  a,b
4d47: 80           add  a,b
4d48: 80           add  a,b
4d49: 80           add  a,b
4d4a: 80           add  a,b
4d4b: 80           add  a,b
4d4c: 80           add  a,b
4d4d: 13           inc  de
4d4e: 80           add  a,b
4d4f: 13           inc  de
4d50: 80           add  a,b
4d51: 13           inc  de
4d52: 80           add  a,b
4d53: 13           inc  de
4d54: 80           add  a,b
4d55: 13           inc  de
4d56: 80           add  a,b
4d57: 80           add  a,b
4d58: 13           inc  de
4d59: 80           add  a,b
4d5a: 80           add  a,b
4d5b: 90           sub  b
4d5c: 80           add  a,b
4d5d: 80           add  a,b
4d5e: 13           inc  de
4d5f: 80           add  a,b
4d60: 00           nop
4d61: 00           nop
4d62: 00           nop
4d63: 80           add  a,b
4d64: 5b           ld   e,e
4d65: 1c           inc  e
4d66: 1c           inc  e
4d67: 5d           ld   e,l
4d68: 1c           inc  e
4d69: 1c           inc  e
4d6a: 1c           inc  e
4d6b: 1c           inc  e
4d6c: 1c           inc  e
4d6d: 4e           ld   c,(hl)
4d6e: 1c           inc  e
4d6f: 5f           ld   e,a
4d70: 1c           inc  e
4d71: 5f           ld   e,a
4d72: 1c           inc  e
4d73: 5f           ld   e,a
4d74: 1c           inc  e
4d75: 46           ld   b,(hl)
4d76: 80           add  a,b
4d77: 80           add  a,b
4d78: 13           inc  de
4d79: 80           add  a,b
4d7a: 80           add  a,b
4d7b: 59           ld   e,c
4d7c: 1c           inc  e
4d7d: 1c           inc  e
4d7e: 57           ld   d,a
4d7f: 80           add  a,b
4d80: 00           nop
4d81: 00           nop
4d82: 80           add  a,b
4d83: 80           add  a,b
4d84: 13           inc  de
4d85: 80           add  a,b
4d86: 80           add  a,b
4d87: 13           inc  de
4d88: 80           add  a,b
4d89: 80           add  a,b
4d8a: 80           add  a,b
4d8b: 80           add  a,b
4d8c: 80           add  a,b
4d8d: 80           add  a,b
4d8e: 80           add  a,b
4d8f: 13           inc  de
4d90: 80           add  a,b
4d91: 13           inc  de
4d92: 80           add  a,b
4d93: 13           inc  de
4d94: 80           add  a,b
4d95: 80           add  a,b
4d96: 80           add  a,b
4d97: 80           add  a,b
4d98: 13           inc  de
4d99: 80           add  a,b
4d9a: 80           add  a,b
4d9b: 13           inc  de
4d9c: 80           add  a,b
4d9d: 80           add  a,b
4d9e: 13           inc  de
4d9f: 80           add  a,b
4da0: 00           nop
4da1: 00           nop
4da2: 80           add  a,b
4da3: 80           add  a,b
4da4: 13           inc  de
4da5: 80           add  a,b
4da6: 80           add  a,b
4da7: 13           inc  de
4da8: 80           add  a,b
4da9: 80           add  a,b
4daa: 80           add  a,b
4dab: 80           add  a,b
4dac: 80           add  a,b
4dad: 80           add  a,b
4dae: 80           add  a,b
4daf: 13           inc  de
4db0: 80           add  a,b
4db1: 13           inc  de
4db2: 80           add  a,b
4db3: 13           inc  de
4db4: 80           add  a,b
4db5: 80           add  a,b
4db6: 80           add  a,b
4db7: 80           add  a,b
4db8: 13           inc  de
4db9: 80           add  a,b
4dba: 80           add  a,b
4dbb: 13           inc  de
4dbc: 80           add  a,b
4dbd: 80           add  a,b
4dbe: 13           inc  de
4dbf: 80           add  a,b
4dc0: 80           add  a,b
4dc1: 00           nop
4dc2: 1c           inc  e
4dc3: 1c           inc  e
4dc4: 57           ld   d,a
4dc5: 80           add  a,b
4dc6: 80           add  a,b
4dc7: 6b           ld   l,e
4dc8: 1c           inc  e
4dc9: 1c           inc  e
4dca: 1c           inc  e
4dcb: 1c           inc  e
4dcc: 1c           inc  e
4dcd: 1c           inc  e
4dce: 1c           inc  e
4dcf: 57           ld   d,a
4dd0: 80           add  a,b
4dd1: 13           inc  de
4dd2: 80           add  a,b
4dd3: 5b           ld   e,e
4dd4: 1c           inc  e
4dd5: 1c           inc  e
4dd6: 1c           inc  e
4dd7: 1c           inc  e
4dd8: 6e           ld   l,(hl)
4dd9: 1c           inc  e
4dda: 1c           inc  e
4ddb: 57           ld   d,a
4ddc: 80           add  a,b
4ddd: 80           add  a,b
4dde: 5b           ld   e,e
4ddf: 1c           inc  e
4de0: 1c           inc  e
4de1: 0c           inc  c
4de2: 80           add  a,b
4de3: 80           add  a,b
4de4: 13           inc  de
4de5: 80           add  a,b
4de6: 80           add  a,b
4de7: 13           inc  de
4de8: 80           add  a,b
4de9: 80           add  a,b
4dea: 80           add  a,b
4deb: 80           add  a,b
4dec: 80           add  a,b
4ded: 80           add  a,b
4dee: 80           add  a,b
4def: 13           inc  de
4df0: 80           add  a,b
4df1: 13           inc  de
4df2: 80           add  a,b
4df3: 13           inc  de
4df4: 80           add  a,b
4df5: 80           add  a,b
4df6: 80           add  a,b
4df7: 80           add  a,b
4df8: 80           add  a,b
4df9: 80           add  a,b
4dfa: 80           add  a,b
4dfb: 13           inc  de
4dfc: 80           add  a,b
4dfd: 80           add  a,b
4dfe: 13           inc  de
4dff: 80           add  a,b
4e00: 80           add  a,b
4e01: 00           nop
4e02: 80           add  a,b
4e03: 80           add  a,b
4e04: 13           inc  de
4e05: 80           add  a,b
4e06: 80           add  a,b
4e07: 13           inc  de
4e08: 80           add  a,b
4e09: 80           add  a,b
4e0a: 80           add  a,b
4e0b: 80           add  a,b
4e0c: 80           add  a,b
4e0d: 80           add  a,b
4e0e: 80           add  a,b
4e0f: 13           inc  de
4e10: 80           add  a,b
4e11: 13           inc  de
4e12: 80           add  a,b
4e13: 13           inc  de
4e14: 80           add  a,b
4e15: 80           add  a,b
4e16: 80           add  a,b
4e17: 80           add  a,b
4e18: 80           add  a,b
4e19: 80           add  a,b
4e1a: 80           add  a,b
4e1b: 13           inc  de
4e1c: 80           add  a,b
4e1d: 80           add  a,b
4e1e: 13           inc  de
4e1f: 80           add  a,b
4e20: 00           nop
4e21: 00           nop
4e22: 00           nop
4e23: 80           add  a,b
4e24: 13           inc  de
4e25: 80           add  a,b
4e26: 80           add  a,b
4e27: 5a           ld   e,d
4e28: 1c           inc  e
4e29: 55           ld   d,l
4e2a: 80           add  a,b
4e2b: 80           add  a,b
4e2c: 80           add  a,b
4e2d: 80           add  a,b
4e2e: 80           add  a,b
4e2f: 53           ld   d,e
4e30: c0           ret  nz
4e31: 53           ld   d,e
4e32: c0           ret  nz
4e33: 53           ld   d,e
4e34: 80           add  a,b
4e35: 80           add  a,b
4e36: 80           add  a,b
4e37: 80           add  a,b
4e38: 80           add  a,b
4e39: 59           ld   e,c
4e3a: 1c           inc  e
4e3b: 56           ld   d,(hl)
4e3c: 80           add  a,b
4e3d: 80           add  a,b
4e3e: 13           inc  de
4e3f: 80           add  a,b
4e40: 00           nop
4e41: 00           nop
4e42: 00           nop
4e43: 80           add  a,b
4e44: 13           inc  de
4e45: 80           add  a,b
4e46: 80           add  a,b
4e47: 80           add  a,b
4e48: 80           add  a,b
4e49: 13           inc  de
4e4a: 80           add  a,b
4e4b: 80           add  a,b
4e4c: 80           add  a,b
4e4d: 80           add  a,b
4e4e: 59           ld   e,c
4e4f: 57           ld   d,a
4e50: c0           ret  nz
4e51: 53           ld   d,e
4e52: c0           ret  nz
4e53: 5b           ld   e,e
4e54: 55           ld   d,l
4e55: 80           add  a,b
4e56: 80           add  a,b
4e57: 80           add  a,b
4e58: 80           add  a,b
4e59: 13           inc  de
4e5a: 80           add  a,b
4e5b: 80           add  a,b
4e5c: 80           add  a,b
4e5d: 80           add  a,b
4e5e: 13           inc  de
4e5f: 80           add  a,b
4e60: 00           nop
4e61: 00           nop
4e62: 00           nop
4e63: 80           add  a,b
4e64: 13           inc  de
4e65: 80           add  a,b
4e66: 80           add  a,b
4e67: 80           add  a,b
4e68: 80           add  a,b
4e69: 13           inc  de
4e6a: 80           add  a,b
4e6b: 80           add  a,b
4e6c: 80           add  a,b
4e6d: 80           add  a,b
4e6e: 5b           ld   e,e
4e6f: 57           ld   d,a
4e70: c0           ret  nz
4e71: 53           ld   d,e
4e72: c0           ret  nz
4e73: 5b           ld   e,e
4e74: 57           ld   d,a
4e75: 80           add  a,b
4e76: 80           add  a,b
4e77: 80           add  a,b
4e78: 80           add  a,b
4e79: 13           inc  de
4e7a: 80           add  a,b
4e7b: 80           add  a,b
4e7c: 80           add  a,b
4e7d: 80           add  a,b
4e7e: 13           inc  de
4e7f: 80           add  a,b
4e80: 00           nop
4e81: 00           nop
4e82: 00           nop
4e83: 80           add  a,b
4e84: 5a           ld   e,d
4e85: 1c           inc  e
4e86: 1c           inc  e
4e87: 1c           inc  e
4e88: 1c           inc  e
4e89: 5e           ld   e,(hl)
4e8a: 1c           inc  e
4e8b: 1c           inc  e
4e8c: 1c           inc  e
4e8d: 1c           inc  e
4e8e: 5e           ld   e,(hl)
4e8f: 5e           ld   e,(hl)
4e90: 5c           ld   e,h
4e91: 5e           ld   e,(hl)
4e92: 5c           ld   e,h
4e93: 5e           ld   e,(hl)
4e94: 5e           ld   e,(hl)
4e95: 1c           inc  e
4e96: 1c           inc  e
4e97: 1c           inc  e
4e98: 1c           inc  e
4e99: 5e           ld   e,(hl)
4e9a: 1c           inc  e
4e9b: 1c           inc  e
4e9c: 1c           inc  e
4e9d: 1c           inc  e
4e9e: 56           ld   d,(hl)
4e9f: 80           add  a,b
4ea0: 00           nop
4ea1: 00           nop
4ea2: 00           nop
4ea3: 80           add  a,b
4ea4: 80           add  a,b
4ea5: 80           add  a,b
4ea6: 80           add  a,b
4ea7: 80           add  a,b
4ea8: 80           add  a,b
4ea9: 80           add  a,b
4eaa: 80           add  a,b
4eab: 80           add  a,b
4eac: 80           add  a,b
4ead: 80           add  a,b
4eae: 80           add  a,b
4eaf: 80           add  a,b
4eb0: 80           add  a,b
4eb1: 80           add  a,b
4eb2: 80           add  a,b
4eb3: 80           add  a,b
4eb4: 80           add  a,b
4eb5: 80           add  a,b
4eb6: 80           add  a,b
4eb7: 80           add  a,b
4eb8: 80           add  a,b
4eb9: 80           add  a,b
4eba: 80           add  a,b
4ebb: 80           add  a,b
4ebc: 80           add  a,b
4ebd: 80           add  a,b
4ebe: 80           add  a,b
4ebf: 80           add  a,b
4ec0: 00           nop
4ec1: 00           nop
4ec2: 00           nop
4ec3: 00           nop
4ec4: 00           nop
4ec5: 00           nop
4ec6: 00           nop
4ec7: 00           nop
4ec8: 00           nop
4ec9: 00           nop
4eca: 00           nop
4ecb: 00           nop
4ecc: 00           nop
4ecd: 00           nop
4ece: 00           nop
4ecf: 00           nop
4ed0: 00           nop
4ed1: 00           nop
4ed2: 00           nop
4ed3: 00           nop
4ed4: 00           nop
4ed5: 00           nop
4ed6: 00           nop
4ed7: 00           nop
4ed8: 00           nop
4ed9: 00           nop
4eda: 00           nop
4edb: 00           nop
4edc: 00           nop
4edd: 00           nop
4ede: 00           nop
4edf: 00           nop
4ee0: 00           nop
4ee1: 00           nop
4ee2: 00           nop
4ee3: 00           nop
4ee4: 00           nop
4ee5: 00           nop
4ee6: 00           nop
4ee7: 00           nop
4ee8: 00           nop
4ee9: 00           nop
4eea: 00           nop
4eeb: 00           nop
4eec: 00           nop
4eed: 00           nop
4eee: 00           nop
4eef: 00           nop
4ef0: 00           nop
4ef1: 42           ld   b,d
4ef2: 00           nop
4ef3: 00           nop
4ef4: 00           nop
4ef5: 00           nop
4ef6: 00           nop
4ef7: 00           nop
4ef8: 00           nop
4ef9: 00           nop
4efa: 00           nop
4efb: 00           nop
4efc: 00           nop
4efd: 00           nop
4efe: 00           nop
4eff: 00           nop
4f00: 00           nop
4f01: 00           nop
4f02: 00           nop
4f03: 00           nop
4f04: 00           nop
4f05: 00           nop
4f06: 00           nop
4f07: 00           nop
4f08: 00           nop
4f09: 00           nop
4f0a: 00           nop
4f0b: 00           nop
4f0c: 00           nop
4f0d: 00           nop
4f0e: 00           nop
4f0f: 00           nop
4f10: 00           nop
4f11: 00           nop
4f12: 00           nop
4f13: 00           nop
4f14: 00           nop
4f15: 00           nop
4f16: 00           nop
4f17: 00           nop
4f18: 00           nop
4f19: 00           nop
4f1a: 00           nop
4f1b: 00           nop
4f1c: 00           nop
4f1d: 00           nop
4f1e: 00           nop
4f1f: 00           nop
4f20: 00           nop
4f21: 00           nop
4f22: 00           nop
4f23: 00           nop
4f24: 00           nop
4f25: 00           nop
4f26: 00           nop
4f27: 00           nop
4f28: 00           nop
4f29: 00           nop
4f2a: 00           nop
4f2b: 00           nop
4f2c: 00           nop
4f2d: 00           nop
4f2e: 00           nop
4f2f: 00           nop
4f30: 00           nop
4f31: 00           nop
4f32: 00           nop
4f33: 00           nop
4f34: 00           nop
4f35: 00           nop
4f36: 00           nop
4f37: 00           nop
4f38: 00           nop
4f39: 00           nop
4f3a: 00           nop
4f3b: 00           nop
4f3c: 00           nop
4f3d: 00           nop
4f3e: 00           nop
4f3f: 00           nop
4f40: 00           nop
4f41: 00           nop
4f42: 00           nop
4f43: 80           add  a,b
4f44: 80           add  a,b
4f45: 80           add  a,b
4f46: 80           add  a,b
4f47: 80           add  a,b
4f48: 80           add  a,b
4f49: 80           add  a,b
4f4a: 80           add  a,b
4f4b: 80           add  a,b
4f4c: 80           add  a,b
4f4d: 80           add  a,b
4f4e: 80           add  a,b
4f4f: 80           add  a,b
4f50: 80           add  a,b
4f51: 80           add  a,b
4f52: 80           add  a,b
4f53: 80           add  a,b
4f54: 80           add  a,b
4f55: 80           add  a,b
4f56: 80           add  a,b
4f57: 80           add  a,b
4f58: 80           add  a,b
4f59: 80           add  a,b
4f5a: 80           add  a,b
4f5b: 80           add  a,b
4f5c: 80           add  a,b
4f5d: 80           add  a,b
4f5e: 80           add  a,b
4f5f: 80           add  a,b
4f60: 00           nop
4f61: 00           nop
4f62: 00           nop
4f63: 80           add  a,b
4f64: 80           add  a,b
4f65: 80           add  a,b
4f66: 59           ld   e,c
4f67: 1c           inc  e
4f68: 1c           inc  e
4f69: 1c           inc  e
4f6a: 1c           inc  e
4f6b: 5d           ld   e,l
4f6c: 1c           inc  e
4f6d: 1c           inc  e
4f6e: 1c           inc  e
4f6f: 1c           inc  e
4f70: 1c           inc  e
4f71: 5c           ld   e,h
4f72: 1c           inc  e
4f73: 1c           inc  e
4f74: 1c           inc  e
4f75: 1c           inc  e
4f76: 1c           inc  e
4f77: 1c           inc  e
4f78: 5d           ld   e,l
4f79: 1c           inc  e
4f7a: 1c           inc  e
4f7b: 1c           inc  e
4f7c: 55           ld   d,l
4f7d: 80           add  a,b
4f7e: 80           add  a,b
4f7f: 80           add  a,b
4f80: 00           nop
4f81: 00           nop
4f82: 80           add  a,b
4f83: 80           add  a,b
4f84: 80           add  a,b
4f85: 80           add  a,b
4f86: 13           inc  de
4f87: 80           add  a,b
4f88: 80           add  a,b
4f89: 80           add  a,b
4f8a: 80           add  a,b
4f8b: 13           inc  de
4f8c: 80           add  a,b
4f8d: 80           add  a,b
4f8e: 80           add  a,b
4f8f: 80           add  a,b
4f90: 80           add  a,b
4f91: 80           add  a,b
4f92: 80           add  a,b
4f93: 80           add  a,b
4f94: 80           add  a,b
4f95: 80           add  a,b
4f96: 80           add  a,b
4f97: 80           add  a,b
4f98: 13           inc  de
4f99: 80           add  a,b
4f9a: 80           add  a,b
4f9b: 80           add  a,b
4f9c: 13           inc  de
4f9d: 80           add  a,b
4f9e: 80           add  a,b
4f9f: 80           add  a,b
4fa0: 80           add  a,b
4fa1: 00           nop
4fa2: 80           add  a,b
4fa3: 80           add  a,b
4fa4: 80           add  a,b
4fa5: 80           add  a,b
4fa6: 13           inc  de
4fa7: 80           add  a,b
4fa8: 80           add  a,b
4fa9: 80           add  a,b
4faa: 80           add  a,b
4fab: 13           inc  de
4fac: 80           add  a,b
4fad: 80           add  a,b
4fae: 80           add  a,b
4faf: 80           add  a,b
4fb0: 80           add  a,b
4fb1: 80           add  a,b
4fb2: 80           add  a,b
4fb3: 80           add  a,b
4fb4: 80           add  a,b
4fb5: c0           ret  nz
4fb6: 80           add  a,b
4fb7: 80           add  a,b
4fb8: 13           inc  de
4fb9: 80           add  a,b
4fba: 80           add  a,b
4fbb: 80           add  a,b
4fbc: 13           inc  de
4fbd: 80           add  a,b
4fbe: 80           add  a,b
4fbf: 80           add  a,b
4fc0: 80           add  a,b
4fc1: 00           nop
4fc2: 1c           inc  e
4fc3: 1c           inc  e
4fc4: 1c           inc  e
4fc5: 1c           inc  e
4fc6: 57           ld   d,a
4fc7: 80           add  a,b
4fc8: 80           add  a,b
4fc9: 59           ld   e,c
4fca: 1c           inc  e
4fcb: 6e           ld   l,(hl)
4fcc: 1c           inc  e
4fcd: 55           ld   d,l
4fce: 80           add  a,b
4fcf: 80           add  a,b
4fd0: 80           add  a,b
4fd1: 80           add  a,b
4fd2: 80           add  a,b
4fd3: 80           add  a,b
4fd4: 80           add  a,b
4fd5: 59           ld   e,c
4fd6: 1c           inc  e
4fd7: 1c           inc  e
4fd8: 67           ld   h,a
4fd9: 80           add  a,b
4fda: 80           add  a,b
4fdb: 80           add  a,b
4fdc: 5b           ld   e,e
4fdd: 1c           inc  e
4fde: 1c           inc  e
4fdf: 1c           inc  e
4fe0: 1c           inc  e
4fe1: 0c           inc  c
4fe2: 80           add  a,b
4fe3: 80           add  a,b
4fe4: 80           add  a,b
4fe5: 80           add  a,b
4fe6: 13           inc  de
4fe7: 80           add  a,b
4fe8: 80           add  a,b
4fe9: 13           inc  de
4fea: 80           add  a,b
4feb: 80           add  a,b
4fec: 80           add  a,b
4fed: 13           inc  de
4fee: 80           add  a,b
4fef: 80           add  a,b
4ff0: 80           add  a,b
4ff1: 80           add  a,b
4ff2: 80           add  a,b
4ff3: 80           add  a,b
4ff4: 80           add  a,b
4ff5: 13           inc  de
4ff6: 80           add  a,b
4ff7: 80           add  a,b
4ff8: 13           inc  de
4ff9: 80           add  a,b
4ffa: 80           add  a,b
4ffb: 80           add  a,b
4ffc: 13           inc  de
4ffd: 80           add  a,b
4ffe: 90           sub  b
4fff: 80           add  a,b
5000: 80           add  a,b
5001: 00           nop
5002: 80           add  a,b
5003: 80           add  a,b
5004: 80           add  a,b
5005: 80           add  a,b
5006: 13           inc  de
5007: 80           add  a,b
5008: 80           add  a,b
5009: 13           inc  de
500a: 80           add  a,b
500b: 80           add  a,b
500c: 80           add  a,b
500d: 5a           ld   e,d
500e: 1c           inc  e
500f: 5d           ld   e,l
5010: 1c           inc  e
5011: 5c           ld   e,h
5012: 1c           inc  e
5013: 5d           ld   e,l
5014: 1c           inc  e
5015: 56           ld   d,(hl)
5016: 90           sub  b
5017: 90           sub  b
5018: 5b           ld   e,e
5019: 1c           inc  e
501a: 1c           inc  e
501b: 1c           inc  e
501c: 57           ld   d,a
501d: 80           add  a,b
501e: 90           sub  b
501f: 80           add  a,b
5020: 80           add  a,b
5021: 00           nop
5022: 00           nop
5023: 80           add  a,b
5024: 80           add  a,b
5025: 80           add  a,b
5026: 13           inc  de
5027: 80           add  a,b
5028: 80           add  a,b
5029: 13           inc  de
502a: 80           add  a,b
502b: 80           add  a,b
502c: 80           add  a,b
502d: 80           add  a,b
502e: 80           add  a,b
502f: 13           inc  de
5030: 80           add  a,b
5031: 80           add  a,b
5032: 80           add  a,b
5033: 13           inc  de
5034: 80           add  a,b
5035: 80           add  a,b
5036: 80           add  a,b
5037: 80           add  a,b
5038: 13           inc  de
5039: 80           add  a,b
503a: 80           add  a,b
503b: 80           add  a,b
503c: 13           inc  de
503d: 80           add  a,b
503e: 90           sub  b
503f: 80           add  a,b
5040: 00           nop
5041: 00           nop
5042: 00           nop
5043: 80           add  a,b
5044: 80           add  a,b
5045: 80           add  a,b
5046: 13           inc  de
5047: 80           add  a,b
5048: 80           add  a,b
5049: 13           inc  de
504a: 80           add  a,b
504b: 80           add  a,b
504c: 80           add  a,b
504d: 80           add  a,b
504e: 80           add  a,b
504f: 13           inc  de
5050: 80           add  a,b
5051: 80           add  a,b
5052: 80           add  a,b
5053: 13           inc  de
5054: 80           add  a,b
5055: 80           add  a,b
5056: 80           add  a,b
5057: 80           add  a,b
5058: 13           inc  de
5059: 80           add  a,b
505a: 80           add  a,b
505b: 80           add  a,b
505c: 13           inc  de
505d: 80           add  a,b
505e: 80           add  a,b
505f: 80           add  a,b
5060: 00           nop
5061: 00           nop
5062: 00           nop
5063: 80           add  a,b
5064: 59           ld   e,c
5065: 1c           inc  e
5066: 5e           ld   e,(hl)
5067: 1c           inc  e
5068: 1c           inc  e
5069: 57           ld   d,a
506a: 80           add  a,b
506b: 80           add  a,b
506c: 80           add  a,b
506d: 49           ld   c,c
506e: 1c           inc  e
506f: 5f           ld   e,a
5070: 1c           inc  e
5071: 5d           ld   e,l
5072: 1c           inc  e
5073: 5f           ld   e,a
5074: 1c           inc  e
5075: 45           ld   b,l
5076: 80           add  a,b
5077: 80           add  a,b
5078: 5b           ld   e,e
5079: 1c           inc  e
507a: 1c           inc  e
507b: 1c           inc  e
507c: 5e           ld   e,(hl)
507d: 1c           inc  e
507e: 55           ld   d,l
507f: 80           add  a,b
5080: 00           nop
5081: 00           nop
5082: 00           nop
5083: 80           add  a,b
5084: 13           inc  de
5085: 80           add  a,b
5086: 80           add  a,b
5087: 80           add  a,b
5088: 80           add  a,b
5089: 13           inc  de
508a: 80           add  a,b
508b: 80           add  a,b
508c: 80           add  a,b
508d: 13           inc  de
508e: 80           add  a,b
508f: 13           inc  de
5090: 80           add  a,b
5091: 13           inc  de
5092: 80           add  a,b
5093: 13           inc  de
5094: 80           add  a,b
5095: 13           inc  de
5096: 80           add  a,b
5097: 80           add  a,b
5098: 13           inc  de
5099: 80           add  a,b
509a: 80           add  a,b
509b: 90           sub  b
509c: 80           add  a,b
509d: 80           add  a,b
509e: 13           inc  de
509f: 80           add  a,b
50a0: 00           nop
50a1: 00           nop
50a2: 00           nop
50a3: 80           add  a,b
50a4: 13           inc  de
50a5: 80           add  a,b
50a6: 80           add  a,b
50a7: 80           add  a,b
50a8: 80           add  a,b
50a9: 13           inc  de
50aa: 80           add  a,b
50ab: 80           add  a,b
50ac: 80           add  a,b
50ad: 5b           ld   e,e
50ae: 1c           inc  e
50af: 5f           ld   e,a
50b0: 1c           inc  e
50b1: 5f           ld   e,a
50b2: 1c           inc  e
50b3: 5f           ld   e,a
50b4: 1c           inc  e
50b5: 57           ld   d,a
50b6: 80           add  a,b
50b7: 80           add  a,b
50b8: 13           inc  de
50b9: 80           add  a,b
50ba: 80           add  a,b
50bb: 90           sub  b
50bc: 80           add  a,b
50bd: 80           add  a,b
50be: 13           inc  de
50bf: 80           add  a,b
50c0: 00           nop
50c1: 00           nop
50c2: 00           nop
50c3: 80           add  a,b
50c4: 13           inc  de
50c5: 80           add  a,b
50c6: 80           add  a,b
50c7: 80           add  a,b
50c8: 80           add  a,b
50c9: 13           inc  de
50ca: 80           add  a,b
50cb: 80           add  a,b
50cc: 80           add  a,b
50cd: 13           inc  de
50ce: 80           add  a,b
50cf: 13           inc  de
50d0: 80           add  a,b
50d1: 13           inc  de
50d2: 80           add  a,b
50d3: 13           inc  de
50d4: 80           add  a,b
50d5: 13           inc  de
50d6: 80           add  a,b
50d7: 80           add  a,b
50d8: 13           inc  de
50d9: 80           add  a,b
50da: 80           add  a,b
50db: 90           sub  b
50dc: 80           add  a,b
50dd: 80           add  a,b
50de: 13           inc  de
50df: 80           add  a,b
50e0: 00           nop
50e1: 00           nop
50e2: 00           nop
50e3: 80           add  a,b
50e4: 5b           ld   e,e
50e5: 1c           inc  e
50e6: 1c           inc  e
50e7: 1c           inc  e
50e8: 1c           inc  e
50e9: 5e           ld   e,(hl)
50ea: 1c           inc  e
50eb: 1c           inc  e
50ec: 1c           inc  e
50ed: 5f           ld   e,a
50ee: 1c           inc  e
50ef: 5f           ld   e,a
50f0: 1c           inc  e
50f1: 4f           ld   c,a
50f2: 1c           inc  e
50f3: 5f           ld   e,a
50f4: 1c           inc  e
50f5: 57           ld   d,a
50f6: 80           add  a,b
50f7: 80           add  a,b
50f8: 5b           ld   e,e
50f9: 1c           inc  e
50fa: 1c           inc  e
50fb: 1c           inc  e
50fc: 1c           inc  e
50fd: 1c           inc  e
50fe: 57           ld   d,a
50ff: 80           add  a,b
5100: 00           nop
5101: 00           nop
5102: 00           nop
5103: 80           add  a,b
5104: 13           inc  de
5105: 80           add  a,b
5106: 80           add  a,b
5107: 80           add  a,b
5108: 80           add  a,b
5109: 80           add  a,b
510a: 80           add  a,b
510b: 80           add  a,b
510c: 80           add  a,b
510d: 13           inc  de
510e: 80           add  a,b
510f: 13           inc  de
5110: 80           add  a,b
5111: 13           inc  de
5112: 80           add  a,b
5113: 13           inc  de
5114: 80           add  a,b
5115: 13           inc  de
5116: 80           add  a,b
5117: 80           add  a,b
5118: 13           inc  de
5119: 80           add  a,b
511a: 80           add  a,b
511b: 90           sub  b
511c: 80           add  a,b
511d: 80           add  a,b
511e: 13           inc  de
511f: 80           add  a,b
5120: 00           nop
5121: 00           nop
5122: 00           nop
5123: 80           add  a,b
5124: 13           inc  de
5125: 80           add  a,b
5126: 80           add  a,b
5127: 80           add  a,b
5128: 80           add  a,b
5129: 80           add  a,b
512a: 80           add  a,b
512b: 80           add  a,b
512c: 80           add  a,b
512d: 5b           ld   e,e
512e: 1c           inc  e
512f: 5f           ld   e,a
5130: 1c           inc  e
5131: 5f           ld   e,a
5132: 1c           inc  e
5133: 5f           ld   e,a
5134: 1c           inc  e
5135: 57           ld   d,a
5136: 80           add  a,b
5137: 80           add  a,b
5138: 53           ld   d,e
5139: 80           add  a,b
513a: 80           add  a,b
513b: 90           sub  b
513c: 80           add  a,b
513d: 80           add  a,b
513e: 13           inc  de
513f: 80           add  a,b
5140: 00           nop
5141: 00           nop
5142: 00           nop
5143: 80           add  a,b
5144: 13           inc  de
5145: 80           add  a,b
5146: 80           add  a,b
5147: 80           add  a,b
5148: 80           add  a,b
5149: 80           add  a,b
514a: 80           add  a,b
514b: 80           add  a,b
514c: 80           add  a,b
514d: 13           inc  de
514e: 80           add  a,b
514f: 13           inc  de
5150: 80           add  a,b
5151: 13           inc  de
5152: 80           add  a,b
5153: 13           inc  de
5154: 80           add  a,b
5155: 13           inc  de
5156: 80           add  a,b
5157: 80           add  a,b
5158: 13           inc  de
5159: 80           add  a,b
515a: 80           add  a,b
515b: 90           sub  b
515c: 80           add  a,b
515d: 80           add  a,b
515e: 13           inc  de
515f: 80           add  a,b
5160: 00           nop
5161: 00           nop
5162: 00           nop
5163: 80           add  a,b
5164: 5b           ld   e,e
5165: 1c           inc  e
5166: 1c           inc  e
5167: 5d           ld   e,l
5168: 1c           inc  e
5169: 1c           inc  e
516a: 1c           inc  e
516b: 1c           inc  e
516c: 1c           inc  e
516d: 4e           ld   c,(hl)
516e: 1c           inc  e
516f: 5f           ld   e,a
5170: 1c           inc  e
5171: 5f           ld   e,a
5172: 1c           inc  e
5173: 5f           ld   e,a
5174: 1c           inc  e
5175: 46           ld   b,(hl)
5176: 80           add  a,b
5177: 80           add  a,b
5178: 13           inc  de
5179: 80           add  a,b
517a: 80           add  a,b
517b: 59           ld   e,c
517c: 1c           inc  e
517d: 1c           inc  e
517e: 57           ld   d,a
517f: 80           add  a,b
5180: 00           nop
5181: 00           nop
5182: 80           add  a,b
5183: 80           add  a,b
5184: 13           inc  de
5185: 80           add  a,b
5186: 80           add  a,b
5187: 13           inc  de
5188: 80           add  a,b
5189: 80           add  a,b
518a: 80           add  a,b
518b: 80           add  a,b
518c: 80           add  a,b
518d: 80           add  a,b
518e: 80           add  a,b
518f: 13           inc  de
5190: 80           add  a,b
5191: 13           inc  de
5192: 80           add  a,b
5193: 13           inc  de
5194: 80           add  a,b
5195: 80           add  a,b
5196: 80           add  a,b
5197: 80           add  a,b
5198: 13           inc  de
5199: 80           add  a,b
519a: 80           add  a,b
519b: 13           inc  de
519c: 80           add  a,b
519d: 80           add  a,b
519e: 13           inc  de
519f: 80           add  a,b
51a0: 00           nop
51a1: 00           nop
51a2: 80           add  a,b
51a3: 80           add  a,b
51a4: 13           inc  de
51a5: 80           add  a,b
51a6: 80           add  a,b
51a7: 13           inc  de
51a8: 80           add  a,b
51a9: 80           add  a,b
51aa: 80           add  a,b
51ab: 80           add  a,b
51ac: 80           add  a,b
51ad: 80           add  a,b
51ae: 80           add  a,b
51af: 13           inc  de
51b0: 80           add  a,b
51b1: 13           inc  de
51b2: 80           add  a,b
51b3: 13           inc  de
51b4: 80           add  a,b
51b5: 80           add  a,b
51b6: 80           add  a,b
51b7: 80           add  a,b
51b8: 13           inc  de
51b9: 80           add  a,b
51ba: 80           add  a,b
51bb: 13           inc  de
51bc: 80           add  a,b
51bd: 80           add  a,b
51be: 13           inc  de
51bf: 80           add  a,b
51c0: 80           add  a,b
51c1: 00           nop
51c2: 1c           inc  e
51c3: 1c           inc  e
51c4: 57           ld   d,a
51c5: 80           add  a,b
51c6: 80           add  a,b
51c7: 6b           ld   l,e
51c8: 1c           inc  e
51c9: 1c           inc  e
51ca: 1c           inc  e
51cb: 1c           inc  e
51cc: 1c           inc  e
51cd: 1c           inc  e
51ce: 1c           inc  e
51cf: 56           ld   d,(hl)
51d0: 80           add  a,b
51d1: 13           inc  de
51d2: 80           add  a,b
51d3: 5a           ld   e,d
51d4: 1c           inc  e
51d5: 1c           inc  e
51d6: 1c           inc  e
51d7: 1c           inc  e
51d8: 6e           ld   l,(hl)
51d9: 1c           inc  e
51da: 1c           inc  e
51db: 57           ld   d,a
51dc: 80           add  a,b
51dd: 80           add  a,b
51de: 5b           ld   e,e
51df: 1c           inc  e
51e0: 1c           inc  e
51e1: 0c           inc  c
51e2: 80           add  a,b
51e3: 80           add  a,b
51e4: 13           inc  de
51e5: 80           add  a,b
51e6: 80           add  a,b
51e7: 13           inc  de
51e8: 80           add  a,b
51e9: 80           add  a,b
51ea: 80           add  a,b
51eb: 80           add  a,b
51ec: 80           add  a,b
51ed: 80           add  a,b
51ee: 80           add  a,b
51ef: 80           add  a,b
51f0: 80           add  a,b
51f1: 13           inc  de
51f2: 80           add  a,b
51f3: 80           add  a,b
51f4: 80           add  a,b
51f5: 80           add  a,b
51f6: 80           add  a,b
51f7: 80           add  a,b
51f8: 80           add  a,b
51f9: 80           add  a,b
51fa: 80           add  a,b
51fb: 13           inc  de
51fc: 80           add  a,b
51fd: 80           add  a,b
51fe: 13           inc  de
51ff: 80           add  a,b
5200: 80           add  a,b
5201: 00           nop
5202: 80           add  a,b
5203: 80           add  a,b
5204: 13           inc  de
5205: 80           add  a,b
5206: 80           add  a,b
5207: 13           inc  de
5208: 80           add  a,b
5209: 80           add  a,b
520a: 80           add  a,b
520b: 80           add  a,b
520c: 80           add  a,b
520d: 80           add  a,b
520e: 80           add  a,b
520f: 80           add  a,b
5210: 80           add  a,b
5211: 13           inc  de
5212: 80           add  a,b
5213: 80           add  a,b
5214: 80           add  a,b
5215: 80           add  a,b
5216: 80           add  a,b
5217: 80           add  a,b
5218: 80           add  a,b
5219: 80           add  a,b
521a: 80           add  a,b
521b: 13           inc  de
521c: 80           add  a,b
521d: 80           add  a,b
521e: 13           inc  de
521f: 80           add  a,b
5220: 00           nop
5221: 00           nop
5222: 00           nop
5223: 80           add  a,b
5224: 13           inc  de
5225: 80           add  a,b
5226: 80           add  a,b
5227: 5a           ld   e,d
5228: 1c           inc  e
5229: 55           ld   d,l
522a: 80           add  a,b
522b: 80           add  a,b
522c: 80           add  a,b
522d: 80           add  a,b
522e: 80           add  a,b
522f: c0           ret  nz
5230: c0           ret  nz
5231: 13           inc  de
5232: c0           ret  nz
5233: c0           ret  nz
5234: 80           add  a,b
5235: 80           add  a,b
5236: 80           add  a,b
5237: 80           add  a,b
5238: 80           add  a,b
5239: 59           ld   e,c
523a: 1c           inc  e
523b: 56           ld   d,(hl)
523c: 80           add  a,b
523d: 80           add  a,b
523e: 13           inc  de
523f: 80           add  a,b
5240: 00           nop
5241: 00           nop
5242: 00           nop
5243: 80           add  a,b
5244: 13           inc  de
5245: 80           add  a,b
5246: 80           add  a,b
5247: 80           add  a,b
5248: 80           add  a,b
5249: 13           inc  de
524a: 80           add  a,b
524b: 80           add  a,b
524c: 80           add  a,b
524d: 80           add  a,b
524e: c0           ret  nz
524f: c0           ret  nz
5250: c0           ret  nz
5251: 13           inc  de
5252: c0           ret  nz
5253: c0           ret  nz
5254: c0           ret  nz
5255: 80           add  a,b
5256: 80           add  a,b
5257: 80           add  a,b
5258: 80           add  a,b
5259: 13           inc  de
525a: 80           add  a,b
525b: 80           add  a,b
525c: 80           add  a,b
525d: 80           add  a,b
525e: 13           inc  de
525f: 80           add  a,b
5260: 00           nop
5261: 00           nop
5262: 00           nop
5263: 80           add  a,b
5264: 13           inc  de
5265: 80           add  a,b
5266: 80           add  a,b
5267: 80           add  a,b
5268: 80           add  a,b
5269: 13           inc  de
526a: 80           add  a,b
526b: 80           add  a,b
526c: 80           add  a,b
526d: 80           add  a,b
526e: c0           ret  nz
526f: c0           ret  nz
5270: c0           ret  nz
5271: 13           inc  de
5272: c0           ret  nz
5273: c0           ret  nz
5274: c0           ret  nz
5275: 80           add  a,b
5276: 80           add  a,b
5277: 80           add  a,b
5278: 80           add  a,b
5279: 13           inc  de
527a: 80           add  a,b
527b: 80           add  a,b
527c: 80           add  a,b
527d: 80           add  a,b
527e: 13           inc  de
527f: 80           add  a,b
5280: 00           nop
5281: 00           nop
5282: 00           nop
5283: 80           add  a,b
5284: 5a           ld   e,d
5285: 1c           inc  e
5286: 1c           inc  e
5287: 1c           inc  e
5288: 1c           inc  e
5289: 5e           ld   e,(hl)
528a: 1c           inc  e
528b: 1c           inc  e
528c: 1c           inc  e
528d: 1c           inc  e
528e: 1c           inc  e
528f: 1c           inc  e
5290: 1c           inc  e
5291: 5e           ld   e,(hl)
5292: 1c           inc  e
5293: 1c           inc  e
5294: 1c           inc  e
5295: 1c           inc  e
5296: 1c           inc  e
5297: 1c           inc  e
5298: 1c           inc  e
5299: 5e           ld   e,(hl)
529a: 1c           inc  e
529b: 1c           inc  e
529c: 1c           inc  e
529d: 1c           inc  e
529e: 56           ld   d,(hl)
529f: 80           add  a,b
52a0: 00           nop
52a1: 00           nop
52a2: 00           nop
52a3: 80           add  a,b
52a4: 80           add  a,b
52a5: 80           add  a,b
52a6: 80           add  a,b
52a7: 80           add  a,b
52a8: 80           add  a,b
52a9: 80           add  a,b
52aa: 80           add  a,b
52ab: 80           add  a,b
52ac: 80           add  a,b
52ad: 80           add  a,b
52ae: 80           add  a,b
52af: 80           add  a,b
52b0: 80           add  a,b
52b1: 80           add  a,b
52b2: 80           add  a,b
52b3: 80           add  a,b
52b4: 80           add  a,b
52b5: 80           add  a,b
52b6: 80           add  a,b
52b7: 80           add  a,b
52b8: 80           add  a,b
52b9: 80           add  a,b
52ba: 80           add  a,b
52bb: 80           add  a,b
52bc: 80           add  a,b
52bd: 80           add  a,b
52be: 80           add  a,b
52bf: 80           add  a,b
52c0: 00           nop
52c1: 00           nop
52c2: 00           nop
52c3: 00           nop
52c4: 00           nop
52c5: 00           nop
52c6: 00           nop
52c7: 00           nop
52c8: 00           nop
52c9: 00           nop
52ca: 00           nop
52cb: 00           nop
52cc: 00           nop
52cd: 00           nop
52ce: 00           nop
52cf: 00           nop
52d0: 00           nop
52d1: 00           nop
52d2: 00           nop
52d3: 00           nop
52d4: 00           nop
52d5: 00           nop
52d6: 00           nop
52d7: 00           nop
52d8: 00           nop
52d9: 00           nop
52da: 00           nop
52db: 00           nop
52dc: 00           nop
52dd: 00           nop
52de: 00           nop
52df: 00           nop
52e0: 00           nop
52e1: 00           nop
52e2: 00           nop
52e3: 00           nop
52e4: 00           nop
52e5: 00           nop
52e6: 00           nop
52e7: 00           nop
52e8: 00           nop
52e9: 00           nop
52ea: 00           nop
52eb: 00           nop
52ec: 00           nop
52ed: 00           nop
52ee: 00           nop
52ef: 00           nop
52f0: 00           nop
52f1: 42           ld   b,d
52f2: 00           nop
52f3: 00           nop
52f4: 00           nop
52f5: 00           nop
52f6: 00           nop
52f7: 00           nop
52f8: 00           nop
52f9: 00           nop
52fa: 00           nop
52fb: 00           nop
52fc: 00           nop
52fd: 00           nop
52fe: 00           nop
52ff: 00           nop
5300: 00           nop
5301: 00           nop
5302: 00           nop
5303: 00           nop
5304: 00           nop
5305: 00           nop
5306: 00           nop
5307: 00           nop
5308: 00           nop
5309: 00           nop
530a: 00           nop
530b: 00           nop
530c: 00           nop
530d: 00           nop
530e: 00           nop
530f: 00           nop
5310: 00           nop
5311: 00           nop
5312: 00           nop
5313: 00           nop
5314: 00           nop
5315: 00           nop
5316: 00           nop
5317: 00           nop
5318: 00           nop
5319: 00           nop
531a: 00           nop
531b: 00           nop
531c: 00           nop
531d: 00           nop
531e: 00           nop
531f: 00           nop
5320: 00           nop
5321: 00           nop
5322: 00           nop
5323: 00           nop
5324: 00           nop
5325: 00           nop
5326: 00           nop
5327: 00           nop
5328: 00           nop
5329: 00           nop
532a: 00           nop
532b: 00           nop
532c: 00           nop
532d: 00           nop
532e: 00           nop
532f: 00           nop
5330: 00           nop
5331: 00           nop
5332: 00           nop
5333: 00           nop
5334: 00           nop
5335: 00           nop
5336: 00           nop
5337: 00           nop
5338: 00           nop
5339: 00           nop
533a: 00           nop
533b: 00           nop
533c: 00           nop
533d: 00           nop
533e: 00           nop
533f: 00           nop
5340: 00           nop
5341: 00           nop
5342: 00           nop
5343: 80           add  a,b
5344: 80           add  a,b
5345: 80           add  a,b
5346: 80           add  a,b
5347: 80           add  a,b
5348: 80           add  a,b
5349: 80           add  a,b
534a: 80           add  a,b
534b: 80           add  a,b
534c: 80           add  a,b
534d: 80           add  a,b
534e: 80           add  a,b
534f: 80           add  a,b
5350: 80           add  a,b
5351: 80           add  a,b
5352: 80           add  a,b
5353: 80           add  a,b
5354: 80           add  a,b
5355: 80           add  a,b
5356: 80           add  a,b
5357: 80           add  a,b
5358: 80           add  a,b
5359: 80           add  a,b
535a: 80           add  a,b
535b: 80           add  a,b
535c: 80           add  a,b
535d: 80           add  a,b
535e: 80           add  a,b
535f: 80           add  a,b
5360: 00           nop
5361: 00           nop
5362: 00           nop
5363: 80           add  a,b
5364: 80           add  a,b
5365: 80           add  a,b
5366: 59           ld   e,c
5367: 1c           inc  e
5368: 1c           inc  e
5369: 1c           inc  e
536a: 1c           inc  e
536b: 5d           ld   e,l
536c: 1c           inc  e
536d: 1c           inc  e
536e: 1c           inc  e
536f: 1c           inc  e
5370: 5d           ld   e,l
5371: 5c           ld   e,h
5372: 5d           ld   e,l
5373: 1c           inc  e
5374: 1c           inc  e
5375: 1c           inc  e
5376: 1c           inc  e
5377: 1c           inc  e
5378: 5d           ld   e,l
5379: 1c           inc  e
537a: 1c           inc  e
537b: 1c           inc  e
537c: 55           ld   d,l
537d: 80           add  a,b
537e: 80           add  a,b
537f: 80           add  a,b
5380: 00           nop
5381: 00           nop
5382: 00           nop
5383: 80           add  a,b
5384: 80           add  a,b
5385: 80           add  a,b
5386: 13           inc  de
5387: 80           add  a,b
5388: 80           add  a,b
5389: 80           add  a,b
538a: 80           add  a,b
538b: 13           inc  de
538c: 80           add  a,b
538d: 80           add  a,b
538e: 80           add  a,b
538f: 80           add  a,b
5390: 13           inc  de
5391: 80           add  a,b
5392: 13           inc  de
5393: 80           add  a,b
5394: 80           add  a,b
5395: 80           add  a,b
5396: 80           add  a,b
5397: 80           add  a,b
5398: 13           inc  de
5399: 80           add  a,b
539a: 80           add  a,b
539b: 80           add  a,b
539c: 13           inc  de
539d: 80           add  a,b
539e: 80           add  a,b
539f: 80           add  a,b
53a0: 00           nop
53a1: 00           nop
53a2: 00           nop
53a3: 80           add  a,b
53a4: 80           add  a,b
53a5: 80           add  a,b
53a6: 13           inc  de
53a7: 80           add  a,b
53a8: 80           add  a,b
53a9: 80           add  a,b
53aa: 80           add  a,b
53ab: 13           inc  de
53ac: 80           add  a,b
53ad: 80           add  a,b
53ae: 80           add  a,b
53af: 80           add  a,b
53b0: 5b           ld   e,e
53b1: 1c           inc  e
53b2: 57           ld   d,a
53b3: 80           add  a,b
53b4: 80           add  a,b
53b5: c0           ret  nz
53b6: 80           add  a,b
53b7: 80           add  a,b
53b8: 13           inc  de
53b9: 80           add  a,b
53ba: 80           add  a,b
53bb: 80           add  a,b
53bc: 13           inc  de
53bd: 80           add  a,b
53be: 80           add  a,b
53bf: 80           add  a,b
53c0: 00           nop
53c1: 00           nop
53c2: 00           nop
53c3: 80           add  a,b
53c4: 80           add  a,b
53c5: 80           add  a,b
53c6: 53           ld   d,e
53c7: 80           add  a,b
53c8: 80           add  a,b
53c9: 59           ld   e,c
53ca: 1c           inc  e
53cb: 6f           ld   l,a
53cc: 1c           inc  e
53cd: 55           ld   d,l
53ce: 80           add  a,b
53cf: 80           add  a,b
53d0: 13           inc  de
53d1: 80           add  a,b
53d2: 13           inc  de
53d3: 80           add  a,b
53d4: 80           add  a,b
53d5: 59           ld   e,c
53d6: 1c           inc  e
53d7: 1c           inc  e
53d8: 67           ld   h,a
53d9: 80           add  a,b
53da: 80           add  a,b
53db: 80           add  a,b
53dc: 53           ld   d,e
53dd: 80           add  a,b
53de: 80           add  a,b
53df: 80           add  a,b
53e0: 00           nop
53e1: 00           nop
53e2: 00           nop
53e3: 80           add  a,b
53e4: 80           add  a,b
53e5: 80           add  a,b
53e6: 13           inc  de
53e7: 80           add  a,b
53e8: 80           add  a,b
53e9: 13           inc  de
53ea: 80           add  a,b
53eb: 13           inc  de
53ec: 80           add  a,b
53ed: 13           inc  de
53ee: 80           add  a,b
53ef: 80           add  a,b
53f0: 13           inc  de
53f1: 80           add  a,b
53f2: 13           inc  de
53f3: 80           add  a,b
53f4: 80           add  a,b
53f5: 13           inc  de
53f6: 80           add  a,b
53f7: 80           add  a,b
53f8: 13           inc  de
53f9: 80           add  a,b
53fa: 80           add  a,b
53fb: 80           add  a,b
53fc: 13           inc  de
53fd: 80           add  a,b
53fe: 90           sub  b
53ff: 80           add  a,b
5400: 00           nop
5401: 00           nop
5402: 00           nop
5403: 80           add  a,b
5404: 80           add  a,b
5405: 80           add  a,b
5406: 13           inc  de
5407: 80           add  a,b
5408: 80           add  a,b
5409: 13           inc  de
540a: 80           add  a,b
540b: 5b           ld   e,e
540c: 1c           inc  e
540d: 5e           ld   e,(hl)
540e: 1c           inc  e
540f: 5d           ld   e,l
5410: 5e           ld   e,(hl)
5411: 5c           ld   e,h
5412: 5e           ld   e,(hl)
5413: 5d           ld   e,l
5414: 1c           inc  e
5415: 56           ld   d,(hl)
5416: 90           sub  b
5417: 90           sub  b
5418: 5b           ld   e,e
5419: 1c           inc  e
541a: 1c           inc  e
541b: 1c           inc  e
541c: 57           ld   d,a
541d: 80           add  a,b
541e: 90           sub  b
541f: 80           add  a,b
5420: 00           nop
5421: 00           nop
5422: 00           nop
5423: 80           add  a,b
5424: 80           add  a,b
5425: 80           add  a,b
5426: 13           inc  de
5427: 80           add  a,b
5428: 80           add  a,b
5429: 13           inc  de
542a: 80           add  a,b
542b: 13           inc  de
542c: 80           add  a,b
542d: 80           add  a,b
542e: 80           add  a,b
542f: 13           inc  de
5430: 80           add  a,b
5431: 80           add  a,b
5432: 80           add  a,b
5433: 13           inc  de
5434: 80           add  a,b
5435: 80           add  a,b
5436: 80           add  a,b
5437: 80           add  a,b
5438: 13           inc  de
5439: 80           add  a,b
543a: 80           add  a,b
543b: 80           add  a,b
543c: 13           inc  de
543d: 80           add  a,b
543e: 90           sub  b
543f: 80           add  a,b
5440: 00           nop
5441: 00           nop
5442: 00           nop
5443: 80           add  a,b
5444: 80           add  a,b
5445: 80           add  a,b
5446: 13           inc  de
5447: 80           add  a,b
5448: 80           add  a,b
5449: 13           inc  de
544a: 80           add  a,b
544b: 13           inc  de
544c: 80           add  a,b
544d: 80           add  a,b
544e: 80           add  a,b
544f: 13           inc  de
5450: 80           add  a,b
5451: 80           add  a,b
5452: 80           add  a,b
5453: 13           inc  de
5454: 80           add  a,b
5455: 80           add  a,b
5456: 80           add  a,b
5457: 80           add  a,b
5458: 13           inc  de
5459: 80           add  a,b
545a: 80           add  a,b
545b: 80           add  a,b
545c: 13           inc  de
545d: 80           add  a,b
545e: 80           add  a,b
545f: 80           add  a,b
5460: 00           nop
5461: 00           nop
5462: 80           add  a,b
5463: 80           add  a,b
5464: 59           ld   e,c
5465: 1c           inc  e
5466: 5e           ld   e,(hl)
5467: 1c           inc  e
5468: 1c           inc  e
5469: 57           ld   d,a
546a: 80           add  a,b
546b: 5b           ld   e,e
546c: 1c           inc  e
546d: 5d           ld   e,l
546e: 1c           inc  e
546f: 5f           ld   e,a
5470: 1c           inc  e
5471: 5d           ld   e,l
5472: 1c           inc  e
5473: 5f           ld   e,a
5474: 1c           inc  e
5475: 55           ld   d,l
5476: 80           add  a,b
5477: 80           add  a,b
5478: 5b           ld   e,e
5479: 1c           inc  e
547a: 1c           inc  e
547b: 1c           inc  e
547c: 5e           ld   e,(hl)
547d: 1c           inc  e
547e: 55           ld   d,l
547f: 80           add  a,b
5480: 80           add  a,b
5481: 00           nop
5482: 80           add  a,b
5483: 80           add  a,b
5484: 13           inc  de
5485: 80           add  a,b
5486: 80           add  a,b
5487: 80           add  a,b
5488: 80           add  a,b
5489: 13           inc  de
548a: 80           add  a,b
548b: 13           inc  de
548c: 80           add  a,b
548d: 13           inc  de
548e: 80           add  a,b
548f: 13           inc  de
5490: 80           add  a,b
5491: 13           inc  de
5492: 80           add  a,b
5493: 13           inc  de
5494: 80           add  a,b
5495: 13           inc  de
5496: 80           add  a,b
5497: 80           add  a,b
5498: 13           inc  de
5499: 80           add  a,b
549a: 80           add  a,b
549b: 80           add  a,b
549c: 80           add  a,b
549d: 80           add  a,b
549e: 13           inc  de
549f: 80           add  a,b
54a0: 80           add  a,b
54a1: 00           nop
54a2: 1c           inc  e
54a3: 1c           inc  e
54a4: 57           ld   d,a
54a5: 80           add  a,b
54a6: 80           add  a,b
54a7: 80           add  a,b
54a8: 80           add  a,b
54a9: 13           inc  de
54aa: 80           add  a,b
54ab: 5b           ld   e,e
54ac: 1c           inc  e
54ad: 5f           ld   e,a
54ae: 1c           inc  e
54af: 5f           ld   e,a
54b0: 1c           inc  e
54b1: 5f           ld   e,a
54b2: 1c           inc  e
54b3: 5f           ld   e,a
54b4: 1c           inc  e
54b5: 57           ld   d,a
54b6: 80           add  a,b
54b7: 80           add  a,b
54b8: 13           inc  de
54b9: 80           add  a,b
54ba: 80           add  a,b
54bb: 80           add  a,b
54bc: 80           add  a,b
54bd: 80           add  a,b
54be: 5b           ld   e,e
54bf: 1c           inc  e
54c0: 1c           inc  e
54c1: 0c           inc  c
54c2: 80           add  a,b
54c3: 80           add  a,b
54c4: 13           inc  de
54c5: 80           add  a,b
54c6: 80           add  a,b
54c7: 80           add  a,b
54c8: 80           add  a,b
54c9: 13           inc  de
54ca: 80           add  a,b
54cb: 13           inc  de
54cc: 80           add  a,b
54cd: 13           inc  de
54ce: 80           add  a,b
54cf: 13           inc  de
54d0: 80           add  a,b
54d1: 13           inc  de
54d2: 80           add  a,b
54d3: 13           inc  de
54d4: 80           add  a,b
54d5: 13           inc  de
54d6: 80           add  a,b
54d7: 80           add  a,b
54d8: 13           inc  de
54d9: 80           add  a,b
54da: 80           add  a,b
54db: 80           add  a,b
54dc: 80           add  a,b
54dd: 80           add  a,b
54de: 13           inc  de
54df: 80           add  a,b
54e0: 80           add  a,b
54e1: 00           nop
54e2: 80           add  a,b
54e3: 80           add  a,b
54e4: 5b           ld   e,e
54e5: 1c           inc  e
54e6: 1c           inc  e
54e7: 1c           inc  e
54e8: 1c           inc  e
54e9: 5e           ld   e,(hl)
54ea: 1c           inc  e
54eb: 5f           ld   e,a
54ec: 1c           inc  e
54ed: 5f           ld   e,a
54ee: 1c           inc  e
54ef: 5f           ld   e,a
54f0: 1c           inc  e
54f1: 5f           ld   e,a
54f2: 1c           inc  e
54f3: 5f           ld   e,a
54f4: 1c           inc  e
54f5: 57           ld   d,a
54f6: 80           add  a,b
54f7: 80           add  a,b
54f8: 5b           ld   e,e
54f9: 1c           inc  e
54fa: 1c           inc  e
54fb: 1c           inc  e
54fc: 1c           inc  e
54fd: 1c           inc  e
54fe: 57           ld   d,a
54ff: 80           add  a,b
5500: 80           add  a,b
5501: 00           nop
5502: 00           nop
5503: 80           add  a,b
5504: 13           inc  de
5505: 80           add  a,b
5506: 80           add  a,b
5507: 80           add  a,b
5508: 80           add  a,b
5509: 80           add  a,b
550a: 80           add  a,b
550b: 13           inc  de
550c: 80           add  a,b
550d: 13           inc  de
550e: 80           add  a,b
550f: 13           inc  de
5510: 80           add  a,b
5511: 13           inc  de
5512: 80           add  a,b
5513: 13           inc  de
5514: 80           add  a,b
5515: 13           inc  de
5516: 80           add  a,b
5517: 80           add  a,b
5518: 13           inc  de
5519: 80           add  a,b
551a: 80           add  a,b
551b: 90           sub  b
551c: 80           add  a,b
551d: 80           add  a,b
551e: 13           inc  de
551f: 80           add  a,b
5520: 00           nop
5521: 00           nop
5522: 00           nop
5523: 80           add  a,b
5524: 13           inc  de
5525: 80           add  a,b
5526: 80           add  a,b
5527: 80           add  a,b
5528: 80           add  a,b
5529: 80           add  a,b
552a: 80           add  a,b
552b: 5b           ld   e,e
552c: 1c           inc  e
552d: 5f           ld   e,a
552e: 1c           inc  e
552f: 5f           ld   e,a
5530: 1c           inc  e
5531: 5f           ld   e,a
5532: 1c           inc  e
5533: 5f           ld   e,a
5534: 1c           inc  e
5535: 57           ld   d,a
5536: 80           add  a,b
5537: 80           add  a,b
5538: 53           ld   d,e
5539: 80           add  a,b
553a: 80           add  a,b
553b: 90           sub  b
553c: 80           add  a,b
553d: 80           add  a,b
553e: 13           inc  de
553f: 80           add  a,b
5540: 00           nop
5541: 00           nop
5542: 00           nop
5543: 80           add  a,b
5544: 13           inc  de
5545: 80           add  a,b
5546: 80           add  a,b
5547: 80           add  a,b
5548: 80           add  a,b
5549: 80           add  a,b
554a: 80           add  a,b
554b: 13           inc  de
554c: 80           add  a,b
554d: 13           inc  de
554e: 80           add  a,b
554f: 13           inc  de
5550: 80           add  a,b
5551: 13           inc  de
5552: 80           add  a,b
5553: 13           inc  de
5554: 80           add  a,b
5555: 13           inc  de
5556: 80           add  a,b
5557: 80           add  a,b
5558: 13           inc  de
5559: 80           add  a,b
555a: 80           add  a,b
555b: 90           sub  b
555c: 80           add  a,b
555d: 80           add  a,b
555e: 13           inc  de
555f: 80           add  a,b
5560: 00           nop
5561: 00           nop
5562: 00           nop
5563: 80           add  a,b
5564: 5b           ld   e,e
5565: 1c           inc  e
5566: 1c           inc  e
5567: 5d           ld   e,l
5568: 1c           inc  e
5569: 1c           inc  e
556a: 1c           inc  e
556b: 5f           ld   e,a
556c: 1c           inc  e
556d: 5e           ld   e,(hl)
556e: 1c           inc  e
556f: 5f           ld   e,a
5570: 1c           inc  e
5571: 5f           ld   e,a
5572: 1c           inc  e
5573: 5f           ld   e,a
5574: 1c           inc  e
5575: 56           ld   d,(hl)
5576: 80           add  a,b
5577: 80           add  a,b
5578: 13           inc  de
5579: 80           add  a,b
557a: 80           add  a,b
557b: 59           ld   e,c
557c: 1c           inc  e
557d: 1c           inc  e
557e: 57           ld   d,a
557f: 80           add  a,b
5580: 00           nop
5581: 00           nop
5582: 80           add  a,b
5583: 80           add  a,b
5584: 13           inc  de
5585: 80           add  a,b
5586: 80           add  a,b
5587: 13           inc  de
5588: 80           add  a,b
5589: 80           add  a,b
558a: 80           add  a,b
558b: 13           inc  de
558c: 80           add  a,b
558d: 80           add  a,b
558e: 80           add  a,b
558f: 13           inc  de
5590: 80           add  a,b
5591: 13           inc  de
5592: 80           add  a,b
5593: 13           inc  de
5594: 80           add  a,b
5595: 80           add  a,b
5596: 80           add  a,b
5597: 80           add  a,b
5598: 13           inc  de
5599: 80           add  a,b
559a: 80           add  a,b
559b: 13           inc  de
559c: 80           add  a,b
559d: 80           add  a,b
559e: 13           inc  de
559f: 80           add  a,b
55a0: 00           nop
55a1: 00           nop
55a2: 80           add  a,b
55a3: 80           add  a,b
55a4: 13           inc  de
55a5: 80           add  a,b
55a6: 80           add  a,b
55a7: 13           inc  de
55a8: 80           add  a,b
55a9: 80           add  a,b
55aa: 80           add  a,b
55ab: 13           inc  de
55ac: 80           add  a,b
55ad: 80           add  a,b
55ae: 80           add  a,b
55af: 13           inc  de
55b0: 80           add  a,b
55b1: 13           inc  de
55b2: 80           add  a,b
55b3: 13           inc  de
55b4: 80           add  a,b
55b5: 80           add  a,b
55b6: 80           add  a,b
55b7: 80           add  a,b
55b8: 13           inc  de
55b9: 80           add  a,b
55ba: 80           add  a,b
55bb: 13           inc  de
55bc: 80           add  a,b
55bd: 80           add  a,b
55be: 13           inc  de
55bf: 80           add  a,b
55c0: 80           add  a,b
55c1: 00           nop
55c2: 1c           inc  e
55c3: 1c           inc  e
55c4: 57           ld   d,a
55c5: 80           add  a,b
55c6: 80           add  a,b
55c7: 6b           ld   l,e
55c8: 1c           inc  e
55c9: 1c           inc  e
55ca: 1c           inc  e
55cb: 5f           ld   e,a
55cc: 1c           inc  e
55cd: 5d           ld   e,l
55ce: 1c           inc  e
55cf: 57           ld   d,a
55d0: 80           add  a,b
55d1: 13           inc  de
55d2: 80           add  a,b
55d3: 5b           ld   e,e
55d4: 1c           inc  e
55d5: 5d           ld   e,l
55d6: 1c           inc  e
55d7: 5d           ld   e,l
55d8: 6e           ld   l,(hl)
55d9: 1c           inc  e
55da: 1c           inc  e
55db: 57           ld   d,a
55dc: 80           add  a,b
55dd: 80           add  a,b
55de: 5b           ld   e,e
55df: 1c           inc  e
55e0: 1c           inc  e
55e1: 0c           inc  c
55e2: 80           add  a,b
55e3: 80           add  a,b
55e4: 13           inc  de
55e5: 80           add  a,b
55e6: 80           add  a,b
55e7: 13           inc  de
55e8: 80           add  a,b
55e9: 80           add  a,b
55ea: 80           add  a,b
55eb: 13           inc  de
55ec: 80           add  a,b
55ed: 13           inc  de
55ee: 80           add  a,b
55ef: 13           inc  de
55f0: 80           add  a,b
55f1: 13           inc  de
55f2: 80           add  a,b
55f3: 13           inc  de
55f4: 80           add  a,b
55f5: 13           inc  de
55f6: 80           add  a,b
55f7: 13           inc  de
55f8: 80           add  a,b
55f9: 80           add  a,b
55fa: 80           add  a,b
55fb: 13           inc  de
55fc: 80           add  a,b
55fd: 80           add  a,b
55fe: 13           inc  de
55ff: 80           add  a,b
5600: 80           add  a,b
5601: 00           nop
5602: 80           add  a,b
5603: 80           add  a,b
5604: 13           inc  de
5605: 80           add  a,b
5606: 80           add  a,b
5607: 13           inc  de
5608: 80           add  a,b
5609: 80           add  a,b
560a: 80           add  a,b
560b: 5b           ld   e,e
560c: 1c           inc  e
560d: 5f           ld   e,a
560e: 1c           inc  e
560f: 57           ld   d,a
5610: 80           add  a,b
5611: 13           inc  de
5612: 80           add  a,b
5613: 5b           ld   e,e
5614: 1c           inc  e
5615: 57           ld   d,a
5616: 80           add  a,b
5617: 13           inc  de
5618: 80           add  a,b
5619: 80           add  a,b
561a: 80           add  a,b
561b: 13           inc  de
561c: 80           add  a,b
561d: 80           add  a,b
561e: 13           inc  de
561f: 80           add  a,b
5620: 00           nop
5621: 00           nop
5622: 00           nop
5623: 80           add  a,b
5624: 13           inc  de
5625: 80           add  a,b
5626: 80           add  a,b
5627: 5a           ld   e,d
5628: 1c           inc  e
5629: 55           ld   d,l
562a: 80           add  a,b
562b: 13           inc  de
562c: 80           add  a,b
562d: 13           inc  de
562e: 80           add  a,b
562f: 13           inc  de
5630: c0           ret  nz
5631: 13           inc  de
5632: c0           ret  nz
5633: 13           inc  de
5634: 80           add  a,b
5635: 13           inc  de
5636: 80           add  a,b
5637: 13           inc  de
5638: 80           add  a,b
5639: 59           ld   e,c
563a: 1c           inc  e
563b: 56           ld   d,(hl)
563c: 80           add  a,b
563d: 80           add  a,b
563e: 13           inc  de
563f: 80           add  a,b
5640: 00           nop
5641: 00           nop
5642: 00           nop
5643: 80           add  a,b
5644: 13           inc  de
5645: 80           add  a,b
5646: 80           add  a,b
5647: 80           add  a,b
5648: 80           add  a,b
5649: 13           inc  de
564a: 80           add  a,b
564b: 5a           ld   e,d
564c: 1c           inc  e
564d: 5e           ld   e,(hl)
564e: 1c           inc  e
564f: 56           ld   d,(hl)
5650: c0           ret  nz
5651: 13           inc  de
5652: c0           ret  nz
5653: 5a           ld   e,d
5654: 1c           inc  e
5655: 5e           ld   e,(hl)
5656: 1c           inc  e
5657: 56           ld   d,(hl)
5658: 80           add  a,b
5659: 13           inc  de
565a: 80           add  a,b
565b: 80           add  a,b
565c: 80           add  a,b
565d: 80           add  a,b
565e: 13           inc  de
565f: 80           add  a,b
5660: 00           nop
5661: 00           nop
5662: 00           nop
5663: 80           add  a,b
5664: 13           inc  de
5665: 80           add  a,b
5666: 80           add  a,b
5667: 80           add  a,b
5668: 80           add  a,b
5669: 13           inc  de
566a: 80           add  a,b
566b: 80           add  a,b
566c: 80           add  a,b
566d: 80           add  a,b
566e: c0           ret  nz
566f: c0           ret  nz
5670: c0           ret  nz
5671: 13           inc  de
5672: c0           ret  nz
5673: c0           ret  nz
5674: c0           ret  nz
5675: 80           add  a,b
5676: 80           add  a,b
5677: 80           add  a,b
5678: 80           add  a,b
5679: 13           inc  de
567a: 80           add  a,b
567b: 80           add  a,b
567c: 80           add  a,b
567d: 80           add  a,b
567e: 13           inc  de
567f: 80           add  a,b
5680: 00           nop
5681: 00           nop
5682: 00           nop
5683: 80           add  a,b
5684: 5a           ld   e,d
5685: 1c           inc  e
5686: 1c           inc  e
5687: 1c           inc  e
5688: 1c           inc  e
5689: 5e           ld   e,(hl)
568a: 1c           inc  e
568b: 1c           inc  e
568c: 1c           inc  e
568d: 1c           inc  e
568e: 1c           inc  e
568f: 1c           inc  e
5690: 1c           inc  e
5691: 5e           ld   e,(hl)
5692: 1c           inc  e
5693: 1c           inc  e
5694: 1c           inc  e
5695: 1c           inc  e
5696: 1c           inc  e
5697: 1c           inc  e
5698: 1c           inc  e
5699: 5e           ld   e,(hl)
569a: 1c           inc  e
569b: 1c           inc  e
569c: 1c           inc  e
569d: 1c           inc  e
569e: 56           ld   d,(hl)
569f: 80           add  a,b
56a0: 00           nop
56a1: 00           nop
56a2: 00           nop
56a3: 80           add  a,b
56a4: 80           add  a,b
56a5: 80           add  a,b
56a6: 80           add  a,b
56a7: 80           add  a,b
56a8: 80           add  a,b
56a9: 80           add  a,b
56aa: 80           add  a,b
56ab: 80           add  a,b
56ac: 80           add  a,b
56ad: 80           add  a,b
56ae: 80           add  a,b
56af: 80           add  a,b
56b0: 80           add  a,b
56b1: 80           add  a,b
56b2: 80           add  a,b
56b3: 80           add  a,b
56b4: 80           add  a,b
56b5: 80           add  a,b
56b6: 80           add  a,b
56b7: 80           add  a,b
56b8: 80           add  a,b
56b9: 80           add  a,b
56ba: 80           add  a,b
56bb: 80           add  a,b
56bc: 80           add  a,b
56bd: 80           add  a,b
56be: 80           add  a,b
56bf: 80           add  a,b
56c0: 00           nop
56c1: 00           nop
56c2: 00           nop
56c3: 00           nop
56c4: 00           nop
56c5: 00           nop
56c6: 00           nop
56c7: 00           nop
56c8: 00           nop
56c9: 00           nop
56ca: 00           nop
56cb: 00           nop
56cc: 00           nop
56cd: 00           nop
56ce: 00           nop
56cf: 00           nop
56d0: 00           nop
56d1: 00           nop
56d2: 00           nop
56d3: 00           nop
56d4: 00           nop
56d5: 00           nop
56d6: 00           nop
56d7: 00           nop
56d8: 00           nop
56d9: 00           nop
56da: 00           nop
56db: 00           nop
56dc: 00           nop
56dd: 00           nop
56de: 00           nop
56df: 00           nop
56e0: 00           nop
56e1: 00           nop
56e2: 00           nop
56e3: 00           nop
56e4: 00           nop
56e5: 00           nop
56e6: 00           nop
56e7: 00           nop
56e8: 00           nop
56e9: 00           nop
56ea: 00           nop
56eb: 00           nop
56ec: 00           nop
56ed: 00           nop
56ee: 00           nop
56ef: 00           nop
56f0: 00           nop
56f1: 42           ld   b,d
56f2: 00           nop
56f3: 00           nop
56f4: 00           nop
56f5: 00           nop
56f6: 00           nop
56f7: 00           nop
56f8: 00           nop
56f9: 00           nop
56fa: 00           nop
56fb: 00           nop
56fc: 00           nop
56fd: 00           nop
56fe: 00           nop
56ff: 00           nop
5700: 00           nop
5701: 00           nop
5702: 00           nop
5703: 00           nop
5704: 00           nop
5705: 00           nop
5706: 00           nop
5707: 00           nop
5708: 00           nop
5709: 00           nop
570a: 00           nop
570b: 00           nop
570c: 00           nop
570d: 00           nop
570e: 00           nop
570f: 00           nop
5710: 00           nop
5711: 00           nop
5712: 00           nop
5713: 00           nop
5714: 00           nop
5715: 00           nop
5716: 00           nop
5717: 00           nop
5718: 00           nop
5719: 00           nop
571a: 00           nop
571b: 00           nop
571c: 00           nop
571d: 00           nop
571e: 00           nop
571f: 00           nop
5720: 00           nop
5721: 00           nop
5722: 00           nop
5723: 00           nop
5724: 00           nop
5725: 00           nop
5726: 00           nop
5727: 00           nop
5728: 00           nop
5729: 00           nop
572a: 00           nop
572b: 00           nop
572c: 00           nop
572d: 00           nop
572e: 00           nop
572f: 00           nop
5730: 00           nop
5731: 00           nop
5732: 00           nop
5733: 00           nop
5734: 00           nop
5735: 00           nop
5736: 00           nop
5737: 00           nop
5738: 00           nop
5739: 00           nop
573a: 00           nop
573b: 00           nop
573c: 00           nop
573d: 00           nop
573e: 00           nop
573f: 00           nop
5740: 00           nop
5741: 00           nop
5742: 00           nop
5743: 80           add  a,b
5744: 80           add  a,b
5745: 80           add  a,b
5746: 80           add  a,b
5747: 80           add  a,b
5748: 80           add  a,b
5749: 80           add  a,b
574a: 80           add  a,b
574b: 80           add  a,b
574c: 80           add  a,b
574d: 80           add  a,b
574e: 80           add  a,b
574f: 80           add  a,b
5750: 80           add  a,b
5751: 80           add  a,b
5752: 80           add  a,b
5753: 80           add  a,b
5754: 80           add  a,b
5755: 80           add  a,b
5756: 80           add  a,b
5757: 80           add  a,b
5758: 80           add  a,b
5759: 80           add  a,b
575a: 80           add  a,b
575b: 80           add  a,b
575c: 80           add  a,b
575d: 80           add  a,b
575e: 80           add  a,b
575f: 80           add  a,b
5760: 00           nop
5761: 00           nop
5762: 80           add  a,b
5763: 80           add  a,b
5764: 80           add  a,b
5765: 80           add  a,b
5766: 59           ld   e,c
5767: 1c           inc  e
5768: 1c           inc  e
5769: 1c           inc  e
576a: 1c           inc  e
576b: 5d           ld   e,l
576c: 1c           inc  e
576d: 1c           inc  e
576e: 1c           inc  e
576f: 1c           inc  e
5770: 5d           ld   e,l
5771: 1c           inc  e
5772: 5d           ld   e,l
5773: 1c           inc  e
5774: 1c           inc  e
5775: 1c           inc  e
5776: 1c           inc  e
5777: 1c           inc  e
5778: 5d           ld   e,l
5779: 1c           inc  e
577a: 1c           inc  e
577b: 1c           inc  e
577c: 55           ld   d,l
577d: 80           add  a,b
577e: 80           add  a,b
577f: 80           add  a,b
5780: 00           nop
5781: 00           nop
5782: 80           add  a,b
5783: 80           add  a,b
5784: 80           add  a,b
5785: 80           add  a,b
5786: 13           inc  de
5787: 80           add  a,b
5788: 80           add  a,b
5789: 80           add  a,b
578a: 80           add  a,b
578b: 13           inc  de
578c: 80           add  a,b
578d: 80           add  a,b
578e: 80           add  a,b
578f: 80           add  a,b
5790: 13           inc  de
5791: 80           add  a,b
5792: 13           inc  de
5793: 80           add  a,b
5794: 80           add  a,b
5795: 80           add  a,b
5796: 80           add  a,b
5797: 80           add  a,b
5798: 13           inc  de
5799: 80           add  a,b
579a: 80           add  a,b
579b: 80           add  a,b
579c: 13           inc  de
579d: 80           add  a,b
579e: 80           add  a,b
579f: 80           add  a,b
57a0: 00           nop
57a1: 00           nop
57a2: 1c           inc  e
57a3: 1c           inc  e
57a4: 1c           inc  e
57a5: 1c           inc  e
57a6: 57           ld   d,a
57a7: 80           add  a,b
57a8: 80           add  a,b
57a9: 80           add  a,b
57aa: 80           add  a,b
57ab: 13           inc  de
57ac: 80           add  a,b
57ad: 80           add  a,b
57ae: 80           add  a,b
57af: 80           add  a,b
57b0: 5b           ld   e,e
57b1: 1c           inc  e
57b2: 57           ld   d,a
57b3: 80           add  a,b
57b4: 80           add  a,b
57b5: c0           ret  nz
57b6: 80           add  a,b
57b7: 80           add  a,b
57b8: 13           inc  de
57b9: 80           add  a,b
57ba: 80           add  a,b
57bb: 80           add  a,b
57bc: 5b           ld   e,e
57bd: 1c           inc  e
57be: 1c           inc  e
57bf: 1c           inc  e
57c0: 1c           inc  e
57c1: 0c           inc  c
57c2: 80           add  a,b
57c3: 80           add  a,b
57c4: 80           add  a,b
57c5: 80           add  a,b
57c6: 13           inc  de
57c7: 80           add  a,b
57c8: 80           add  a,b
57c9: 59           ld   e,c
57ca: 1c           inc  e
57cb: 6f           ld   l,a
57cc: 1c           inc  e
57cd: 55           ld   d,l
57ce: 80           add  a,b
57cf: 80           add  a,b
57d0: 13           inc  de
57d1: 80           add  a,b
57d2: 5b           ld   e,e
57d3: 1c           inc  e
57d4: 1c           inc  e
57d5: 5d           ld   e,l
57d6: 1c           inc  e
57d7: 1c           inc  e
57d8: 67           ld   h,a
57d9: 80           add  a,b
57da: 80           add  a,b
57db: 80           add  a,b
57dc: 13           inc  de
57dd: 80           add  a,b
57de: 80           add  a,b
57df: 80           add  a,b
57e0: 00           nop
57e1: 00           nop
57e2: 80           add  a,b
57e3: 80           add  a,b
57e4: 80           add  a,b
57e5: 80           add  a,b
57e6: 13           inc  de
57e7: 80           add  a,b
57e8: 80           add  a,b
57e9: 13           inc  de
57ea: 80           add  a,b
57eb: 13           inc  de
57ec: 80           add  a,b
57ed: 13           inc  de
57ee: 80           add  a,b
57ef: 80           add  a,b
57f0: 13           inc  de
57f1: 80           add  a,b
57f2: 13           inc  de
57f3: 80           add  a,b
57f4: 80           add  a,b
57f5: 13           inc  de
57f6: 80           add  a,b
57f7: 80           add  a,b
57f8: 13           inc  de
57f9: 80           add  a,b
57fa: 80           add  a,b
57fb: 80           add  a,b
57fc: 13           inc  de
57fd: 80           add  a,b
57fe: 90           sub  b
57ff: 80           add  a,b
5800: 00           nop
5801: 00           nop
5802: 00           nop
5803: 80           add  a,b
5804: 80           add  a,b
5805: 80           add  a,b
5806: 13           inc  de
5807: 80           add  a,b
5808: 80           add  a,b
5809: 5b           ld   e,e
580a: 1c           inc  e
580b: 5f           ld   e,a
580c: 1c           inc  e
580d: 5e           ld   e,(hl)
580e: 1c           inc  e
580f: 5d           ld   e,l
5810: 5e           ld   e,(hl)
5811: 1c           inc  e
5812: 5e           ld   e,(hl)
5813: 5d           ld   e,l
5814: 1c           inc  e
5815: 57           ld   d,a
5816: 90           sub  b
5817: 90           sub  b
5818: 5b           ld   e,e
5819: 1c           inc  e
581a: 1c           inc  e
581b: 1c           inc  e
581c: 57           ld   d,a
581d: 80           add  a,b
581e: 90           sub  b
581f: 80           add  a,b
5820: 00           nop
5821: 00           nop
5822: 00           nop
5823: 80           add  a,b
5824: 80           add  a,b
5825: 80           add  a,b
5826: 13           inc  de
5827: 80           add  a,b
5828: 80           add  a,b
5829: 13           inc  de
582a: 80           add  a,b
582b: 13           inc  de
582c: 80           add  a,b
582d: 80           add  a,b
582e: 80           add  a,b
582f: 13           inc  de
5830: 80           add  a,b
5831: 80           add  a,b
5832: 80           add  a,b
5833: 13           inc  de
5834: 80           add  a,b
5835: 13           inc  de
5836: 80           add  a,b
5837: 80           add  a,b
5838: 13           inc  de
5839: 80           add  a,b
583a: 80           add  a,b
583b: 80           add  a,b
583c: 13           inc  de
583d: 80           add  a,b
583e: 90           sub  b
583f: 80           add  a,b
5840: 00           nop
5841: 00           nop
5842: 00           nop
5843: 80           add  a,b
5844: 80           add  a,b
5845: 80           add  a,b
5846: 13           inc  de
5847: 80           add  a,b
5848: 80           add  a,b
5849: 5b           ld   e,e
584a: 1c           inc  e
584b: 57           ld   d,a
584c: 80           add  a,b
584d: 80           add  a,b
584e: 80           add  a,b
584f: 13           inc  de
5850: 80           add  a,b
5851: 80           add  a,b
5852: 80           add  a,b
5853: 13           inc  de
5854: 80           add  a,b
5855: 13           inc  de
5856: 80           add  a,b
5857: 80           add  a,b
5858: 13           inc  de
5859: 80           add  a,b
585a: 80           add  a,b
585b: 80           add  a,b
585c: 13           inc  de
585d: 80           add  a,b
585e: 80           add  a,b
585f: 80           add  a,b
5860: 00           nop
5861: 00           nop
5862: 80           add  a,b
5863: 80           add  a,b
5864: 59           ld   e,c
5865: 1c           inc  e
5866: 5e           ld   e,(hl)
5867: 1c           inc  e
5868: 1c           inc  e
5869: 57           ld   d,a
586a: 80           add  a,b
586b: 5b           ld   e,e
586c: 1c           inc  e
586d: 5d           ld   e,l
586e: 1c           inc  e
586f: 5f           ld   e,a
5870: 1c           inc  e
5871: 5d           ld   e,l
5872: 1c           inc  e
5873: 5f           ld   e,a
5874: 1c           inc  e
5875: 57           ld   d,a
5876: 80           add  a,b
5877: 80           add  a,b
5878: 5b           ld   e,e
5879: 1c           inc  e
587a: 1c           inc  e
587b: 1c           inc  e
587c: 5e           ld   e,(hl)
587d: 1c           inc  e
587e: 55           ld   d,l
587f: 80           add  a,b
5880: 80           add  a,b
5881: 00           nop
5882: 80           add  a,b
5883: 80           add  a,b
5884: 13           inc  de
5885: 80           add  a,b
5886: 80           add  a,b
5887: 80           add  a,b
5888: 80           add  a,b
5889: 13           inc  de
588a: 80           add  a,b
588b: 13           inc  de
588c: 80           add  a,b
588d: 13           inc  de
588e: 80           add  a,b
588f: 13           inc  de
5890: 80           add  a,b
5891: 13           inc  de
5892: 80           add  a,b
5893: 13           inc  de
5894: 80           add  a,b
5895: 13           inc  de
5896: 80           add  a,b
5897: 80           add  a,b
5898: 13           inc  de
5899: 80           add  a,b
589a: 80           add  a,b
589b: 80           add  a,b
589c: 80           add  a,b
589d: 80           add  a,b
589e: 13           inc  de
589f: 80           add  a,b
58a0: 80           add  a,b
58a1: 00           nop
58a2: 1c           inc  e
58a3: 1c           inc  e
58a4: 5f           ld   e,a
58a5: 1c           inc  e
58a6: 1c           inc  e
58a7: 1c           inc  e
58a8: 1c           inc  e
58a9: 57           ld   d,a
58aa: 80           add  a,b
58ab: 5b           ld   e,e
58ac: 1c           inc  e
58ad: 5f           ld   e,a
58ae: 1c           inc  e
58af: 5f           ld   e,a
58b0: 1c           inc  e
58b1: 5f           ld   e,a
58b2: 1c           inc  e
58b3: 5f           ld   e,a
58b4: 1c           inc  e
58b5: 57           ld   d,a
58b6: 80           add  a,b
58b7: 80           add  a,b
58b8: 13           inc  de
58b9: 80           add  a,b
58ba: 80           add  a,b
58bb: 80           add  a,b
58bc: 80           add  a,b
58bd: 80           add  a,b
58be: 5b           ld   e,e
58bf: 1c           inc  e
58c0: 1c           inc  e
58c1: 0c           inc  c
58c2: 80           add  a,b
58c3: 80           add  a,b
58c4: 13           inc  de
58c5: 80           add  a,b
58c6: 80           add  a,b
58c7: 80           add  a,b
58c8: 80           add  a,b
58c9: 13           inc  de
58ca: 80           add  a,b
58cb: 13           inc  de
58cc: 80           add  a,b
58cd: 13           inc  de
58ce: 80           add  a,b
58cf: 13           inc  de
58d0: 80           add  a,b
58d1: 13           inc  de
58d2: 80           add  a,b
58d3: 13           inc  de
58d4: 80           add  a,b
58d5: 13           inc  de
58d6: 80           add  a,b
58d7: 80           add  a,b
58d8: 13           inc  de
58d9: 80           add  a,b
58da: 80           add  a,b
58db: 80           add  a,b
58dc: 80           add  a,b
58dd: 80           add  a,b
58de: 13           inc  de
58df: 80           add  a,b
58e0: 80           add  a,b
58e1: 00           nop
58e2: 80           add  a,b
58e3: 80           add  a,b
58e4: 5b           ld   e,e
58e5: 1c           inc  e
58e6: 1c           inc  e
58e7: 1c           inc  e
58e8: 1c           inc  e
58e9: 5e           ld   e,(hl)
58ea: 1c           inc  e
58eb: 5f           ld   e,a
58ec: 1c           inc  e
58ed: 5f           ld   e,a
58ee: 1c           inc  e
58ef: 5f           ld   e,a
58f0: 1c           inc  e
58f1: 5f           ld   e,a
58f2: 1c           inc  e
58f3: 5f           ld   e,a
58f4: 1c           inc  e
58f5: 57           ld   d,a
58f6: 80           add  a,b
58f7: 80           add  a,b
58f8: 5b           ld   e,e
58f9: 1c           inc  e
58fa: 1c           inc  e
58fb: 1c           inc  e
58fc: 1c           inc  e
58fd: 1c           inc  e
58fe: 57           ld   d,a
58ff: 80           add  a,b
5900: 80           add  a,b
5901: 00           nop
5902: 00           nop
5903: 80           add  a,b
5904: 13           inc  de
5905: 80           add  a,b
5906: 80           add  a,b
5907: 80           add  a,b
5908: 80           add  a,b
5909: 80           add  a,b
590a: 80           add  a,b
590b: 13           inc  de
590c: 80           add  a,b
590d: 13           inc  de
590e: 80           add  a,b
590f: 13           inc  de
5910: 80           add  a,b
5911: 13           inc  de
5912: 80           add  a,b
5913: 13           inc  de
5914: 80           add  a,b
5915: 13           inc  de
5916: 80           add  a,b
5917: 80           add  a,b
5918: 13           inc  de
5919: 80           add  a,b
591a: 80           add  a,b
591b: 90           sub  b
591c: 80           add  a,b
591d: 80           add  a,b
591e: 13           inc  de
591f: 80           add  a,b
5920: 00           nop
5921: 00           nop
5922: 00           nop
5923: 80           add  a,b
5924: 13           inc  de
5925: 80           add  a,b
5926: 80           add  a,b
5927: 80           add  a,b
5928: 80           add  a,b
5929: 80           add  a,b
592a: 80           add  a,b
592b: 5b           ld   e,e
592c: 1c           inc  e
592d: 5f           ld   e,a
592e: 1c           inc  e
592f: 5f           ld   e,a
5930: 1c           inc  e
5931: 5f           ld   e,a
5932: 1c           inc  e
5933: 5f           ld   e,a
5934: 1c           inc  e
5935: 57           ld   d,a
5936: 80           add  a,b
5937: 80           add  a,b
5938: 13           inc  de
5939: 80           add  a,b
593a: 80           add  a,b
593b: 90           sub  b
593c: 80           add  a,b
593d: 80           add  a,b
593e: 13           inc  de
593f: 80           add  a,b
5940: 00           nop
5941: 00           nop
5942: 00           nop
5943: 80           add  a,b
5944: 13           inc  de
5945: 80           add  a,b
5946: 80           add  a,b
5947: 80           add  a,b
5948: 80           add  a,b
5949: 80           add  a,b
594a: 80           add  a,b
594b: 13           inc  de
594c: 80           add  a,b
594d: 13           inc  de
594e: 80           add  a,b
594f: 13           inc  de
5950: 80           add  a,b
5951: 13           inc  de
5952: 80           add  a,b
5953: 13           inc  de
5954: 80           add  a,b
5955: 13           inc  de
5956: 80           add  a,b
5957: 80           add  a,b
5958: 13           inc  de
5959: 80           add  a,b
595a: 80           add  a,b
595b: 90           sub  b
595c: 80           add  a,b
595d: 80           add  a,b
595e: 13           inc  de
595f: 80           add  a,b
5960: 00           nop
5961: 00           nop
5962: 00           nop
5963: 80           add  a,b
5964: 5b           ld   e,e
5965: 1c           inc  e
5966: 1c           inc  e
5967: 5d           ld   e,l
5968: 1c           inc  e
5969: 1c           inc  e
596a: 1c           inc  e
596b: 5f           ld   e,a
596c: 1c           inc  e
596d: 5e           ld   e,(hl)
596e: 1c           inc  e
596f: 5f           ld   e,a
5970: 1c           inc  e
5971: 5f           ld   e,a
5972: 1c           inc  e
5973: 5f           ld   e,a
5974: 1c           inc  e
5975: 56           ld   d,(hl)
5976: 80           add  a,b
5977: 80           add  a,b
5978: 13           inc  de
5979: 80           add  a,b
597a: 80           add  a,b
597b: 59           ld   e,c
597c: 1c           inc  e
597d: 1c           inc  e
597e: 57           ld   d,a
597f: 80           add  a,b
5980: 00           nop
5981: 00           nop
5982: 80           add  a,b
5983: 80           add  a,b
5984: 13           inc  de
5985: 80           add  a,b
5986: 80           add  a,b
5987: 13           inc  de
5988: 80           add  a,b
5989: 80           add  a,b
598a: 80           add  a,b
598b: 13           inc  de
598c: 80           add  a,b
598d: 80           add  a,b
598e: 80           add  a,b
598f: 13           inc  de
5990: 80           add  a,b
5991: 13           inc  de
5992: 80           add  a,b
5993: 13           inc  de
5994: 80           add  a,b
5995: 80           add  a,b
5996: 80           add  a,b
5997: 80           add  a,b
5998: 13           inc  de
5999: 80           add  a,b
599a: 80           add  a,b
599b: 13           inc  de
599c: 80           add  a,b
599d: 80           add  a,b
599e: 13           inc  de
599f: 80           add  a,b
59a0: 00           nop
59a1: 00           nop
59a2: 80           add  a,b
59a3: 80           add  a,b
59a4: 13           inc  de
59a5: 80           add  a,b
59a6: 80           add  a,b
59a7: 13           inc  de
59a8: 80           add  a,b
59a9: 80           add  a,b
59aa: 80           add  a,b
59ab: 13           inc  de
59ac: 80           add  a,b
59ad: 80           add  a,b
59ae: 80           add  a,b
59af: 13           inc  de
59b0: 80           add  a,b
59b1: 13           inc  de
59b2: 80           add  a,b
59b3: 13           inc  de
59b4: 80           add  a,b
59b5: 80           add  a,b
59b6: 80           add  a,b
59b7: 80           add  a,b
59b8: 13           inc  de
59b9: 80           add  a,b
59ba: 80           add  a,b
59bb: 13           inc  de
59bc: 80           add  a,b
59bd: 80           add  a,b
59be: 13           inc  de
59bf: 80           add  a,b
59c0: 80           add  a,b
59c1: 00           nop
59c2: 1c           inc  e
59c3: 1c           inc  e
59c4: 57           ld   d,a
59c5: 80           add  a,b
59c6: 80           add  a,b
59c7: 6b           ld   l,e
59c8: 1c           inc  e
59c9: 1c           inc  e
59ca: 1c           inc  e
59cb: 5f           ld   e,a
59cc: 1c           inc  e
59cd: 5d           ld   e,l
59ce: 1c           inc  e
59cf: 57           ld   d,a
59d0: 80           add  a,b
59d1: 13           inc  de
59d2: 80           add  a,b
59d3: 5b           ld   e,e
59d4: 1c           inc  e
59d5: 5d           ld   e,l
59d6: 1c           inc  e
59d7: 5d           ld   e,l
59d8: 6e           ld   l,(hl)
59d9: 1c           inc  e
59da: 1c           inc  e
59db: 57           ld   d,a
59dc: 80           add  a,b
59dd: 80           add  a,b
59de: 5b           ld   e,e
59df: 1c           inc  e
59e0: 1c           inc  e
59e1: 0c           inc  c
59e2: 80           add  a,b
59e3: 80           add  a,b
59e4: 13           inc  de
59e5: 80           add  a,b
59e6: 80           add  a,b
59e7: 13           inc  de
59e8: 80           add  a,b
59e9: 80           add  a,b
59ea: 80           add  a,b
59eb: 13           inc  de
59ec: 80           add  a,b
59ed: 13           inc  de
59ee: 80           add  a,b
59ef: 13           inc  de
59f0: 80           add  a,b
59f1: 13           inc  de
59f2: 80           add  a,b
59f3: 13           inc  de
59f4: 80           add  a,b
59f5: 13           inc  de
59f6: 80           add  a,b
59f7: 13           inc  de
59f8: 80           add  a,b
59f9: 80           add  a,b
59fa: 80           add  a,b
59fb: 13           inc  de
59fc: 80           add  a,b
59fd: 80           add  a,b
59fe: 13           inc  de
59ff: 80           add  a,b
5a00: 80           add  a,b
5a01: 00           nop
5a02: 80           add  a,b
5a03: 80           add  a,b
5a04: 13           inc  de
5a05: 80           add  a,b
5a06: 80           add  a,b
5a07: 13           inc  de
5a08: 80           add  a,b
5a09: 80           add  a,b
5a0a: 80           add  a,b
5a0b: 5b           ld   e,e
5a0c: 1c           inc  e
5a0d: 5f           ld   e,a
5a0e: 1c           inc  e
5a0f: 57           ld   d,a
5a10: 80           add  a,b
5a11: 13           inc  de
5a12: 80           add  a,b
5a13: 5b           ld   e,e
5a14: 1c           inc  e
5a15: 57           ld   d,a
5a16: 80           add  a,b
5a17: 13           inc  de
5a18: 80           add  a,b
5a19: 80           add  a,b
5a1a: 80           add  a,b
5a1b: 13           inc  de
5a1c: 80           add  a,b
5a1d: 80           add  a,b
5a1e: 13           inc  de
5a1f: 80           add  a,b
5a20: 00           nop
5a21: 00           nop
5a22: 00           nop
5a23: 80           add  a,b
5a24: 13           inc  de
5a25: 80           add  a,b
5a26: 80           add  a,b
5a27: 5a           ld   e,d
5a28: 1c           inc  e
5a29: 55           ld   d,l
5a2a: 80           add  a,b
5a2b: 13           inc  de
5a2c: 80           add  a,b
5a2d: 13           inc  de
5a2e: 80           add  a,b
5a2f: 13           inc  de
5a30: c0           ret  nz
5a31: 13           inc  de
5a32: c0           ret  nz
5a33: 13           inc  de
5a34: 80           add  a,b
5a35: 13           inc  de
5a36: 80           add  a,b
5a37: 13           inc  de
5a38: 80           add  a,b
5a39: 59           ld   e,c
5a3a: 1c           inc  e
5a3b: 56           ld   d,(hl)
5a3c: 80           add  a,b
5a3d: 80           add  a,b
5a3e: 13           inc  de
5a3f: 80           add  a,b
5a40: 00           nop
5a41: 00           nop
5a42: 00           nop
5a43: 80           add  a,b
5a44: 13           inc  de
5a45: 80           add  a,b
5a46: 80           add  a,b
5a47: 80           add  a,b
5a48: 80           add  a,b
5a49: 13           inc  de
5a4a: 80           add  a,b
5a4b: 5a           ld   e,d
5a4c: 1c           inc  e
5a4d: 5e           ld   e,(hl)
5a4e: 1c           inc  e
5a4f: 56           ld   d,(hl)
5a50: c0           ret  nz
5a51: 13           inc  de
5a52: c0           ret  nz
5a53: 5a           ld   e,d
5a54: 1c           inc  e
5a55: 5e           ld   e,(hl)
5a56: 1c           inc  e
5a57: 56           ld   d,(hl)
5a58: 80           add  a,b
5a59: 13           inc  de
5a5a: 80           add  a,b
5a5b: 80           add  a,b
5a5c: 80           add  a,b
5a5d: 80           add  a,b
5a5e: 13           inc  de
5a5f: 80           add  a,b
5a60: 00           nop
5a61: 00           nop
5a62: 00           nop
5a63: 80           add  a,b
5a64: 13           inc  de
5a65: 80           add  a,b
5a66: 80           add  a,b
5a67: 80           add  a,b
5a68: 80           add  a,b
5a69: 13           inc  de
5a6a: 80           add  a,b
5a6b: 80           add  a,b
5a6c: 80           add  a,b
5a6d: 80           add  a,b
5a6e: c0           ret  nz
5a6f: c0           ret  nz
5a70: c0           ret  nz
5a71: 13           inc  de
5a72: c0           ret  nz
5a73: c0           ret  nz
5a74: c0           ret  nz
5a75: 80           add  a,b
5a76: 80           add  a,b
5a77: 80           add  a,b
5a78: 80           add  a,b
5a79: 13           inc  de
5a7a: 80           add  a,b
5a7b: 80           add  a,b
5a7c: 80           add  a,b
5a7d: 80           add  a,b
5a7e: 13           inc  de
5a7f: 80           add  a,b
5a80: 00           nop
5a81: 00           nop
5a82: 00           nop
5a83: 80           add  a,b
5a84: 5a           ld   e,d
5a85: 1c           inc  e
5a86: 1c           inc  e
5a87: 1c           inc  e
5a88: 1c           inc  e
5a89: 5e           ld   e,(hl)
5a8a: 1c           inc  e
5a8b: 1c           inc  e
5a8c: 1c           inc  e
5a8d: 1c           inc  e
5a8e: 1c           inc  e
5a8f: 1c           inc  e
5a90: 1c           inc  e
5a91: 5e           ld   e,(hl)
5a92: 1c           inc  e
5a93: 1c           inc  e
5a94: 1c           inc  e
5a95: 1c           inc  e
5a96: 1c           inc  e
5a97: 1c           inc  e
5a98: 1c           inc  e
5a99: 5e           ld   e,(hl)
5a9a: 1c           inc  e
5a9b: 1c           inc  e
5a9c: 1c           inc  e
5a9d: 1c           inc  e
5a9e: 56           ld   d,(hl)
5a9f: 80           add  a,b
5aa0: 00           nop
5aa1: 00           nop
5aa2: 00           nop
5aa3: 80           add  a,b
5aa4: 80           add  a,b
5aa5: 80           add  a,b
5aa6: 80           add  a,b
5aa7: 80           add  a,b
5aa8: 80           add  a,b
5aa9: 80           add  a,b
5aaa: 80           add  a,b
5aab: 80           add  a,b
5aac: 80           add  a,b
5aad: 80           add  a,b
5aae: 80           add  a,b
5aaf: 80           add  a,b
5ab0: 80           add  a,b
5ab1: 80           add  a,b
5ab2: 80           add  a,b
5ab3: 80           add  a,b
5ab4: 80           add  a,b
5ab5: 80           add  a,b
5ab6: 80           add  a,b
5ab7: 80           add  a,b
5ab8: 80           add  a,b
5ab9: 80           add  a,b
5aba: 80           add  a,b
5abb: 80           add  a,b
5abc: 80           add  a,b
5abd: 80           add  a,b
5abe: 80           add  a,b
5abf: 80           add  a,b
5ac0: 00           nop
5ac1: 00           nop
5ac2: 00           nop
5ac3: 00           nop
5ac4: 00           nop
5ac5: 00           nop
5ac6: 00           nop
5ac7: 00           nop
5ac8: 00           nop
5ac9: 00           nop
5aca: 00           nop
5acb: 00           nop
5acc: 00           nop
5acd: 00           nop
5ace: 00           nop
5acf: 00           nop
5ad0: 00           nop
5ad1: 00           nop
5ad2: 00           nop
5ad3: 00           nop
5ad4: 00           nop
5ad5: 00           nop
5ad6: 00           nop
5ad7: 00           nop
5ad8: 00           nop
5ad9: 00           nop
5ada: 00           nop
5adb: 00           nop
5adc: 00           nop
5add: 00           nop
5ade: 00           nop
5adf: 00           nop
5ae0: 00           nop
5ae1: 00           nop
5ae2: cd bd 0a     call $0ABD
5ae5: cd 4f 0b     call $0B4F
5ae8: 3e 10        ld   a,$10
5aea: d3 70        out  ($70),a
5aec: fd 21 00 c6  ld   iy,$C600
5af0: 21 54 62     ld   hl,$6254
5af3: 3e 13        ld   a,$13
5af5: d3 50        out  ($50),a
5af7: cd 84 0b     call $0B84
5afa: 21 a5 8a     ld   hl,$8AA5
5afd: 06 16        ld   b,$16
5aff: 36 00        ld   (hl),$00
5b01: 23           inc  hl
5b02: 10 fb        djnz $5AFF
5b04: 21 00 ca     ld   hl,$CA00
5b07: 22 0c 8b     ld   ($8B0C),hl
5b0a: 3e 00        ld   a,$00
5b0c: 32 ba 8a     ld   ($8ABA),a
5b0f: 3e 00        ld   a,$00
5b11: 32 b9 8a     ld   ($8AB9),a
5b14: 3a bb 8a     ld   a,($8ABB)
5b17: 3c           inc  a
5b18: 32 bb 8a     ld   ($8ABB),a
5b1b: e6 07        and  $07
5b1d: ca 14 5b     jp   z,$5B14
5b20: d3 50        out  ($50),a
5b22: cd 5f 5b     call $5B5F
5b25: 21 a5 8a     ld   hl,$8AA5
5b28: 3a b8 8a     ld   a,($8AB8)
5b2b: 5f           ld   e,a
5b2c: 16 00        ld   d,$00
5b2e: 19           add  hl,de
5b2f: 36 ff        ld   (hl),$FF
5b31: cd e0 5c     call $5CE0
5b34: cd ca 5c     call $5CCA
5b37: dd 2a 0c 8b  ld   ix,($8B0C)
5b3b: 11 00 02     ld   de,$0200
5b3e: dd 19        add  ix,de
5b40: dd 22 0c 8b  ld   ($8B0C),ix
5b44: 3a ba 8a     ld   a,($8ABA)
5b47: 3c           inc  a
5b48: 32 ba 8a     ld   ($8ABA),a
5b4b: fe 05        cp   $05
5b4d: c2 0f 5b     jp   nz,$5B0F
5b50: 3e f0        ld   a,$F0
5b52: cd 74 0b     call $0B74
5b55: cd bd 0a     call $0ABD
5b58: cd 4f 0b     call $0B4F
5b5b: cd d3 08     call $08D3
5b5e: c9           ret
5b5f: cd ca 5c     call $5CCA
5b62: 3e 00        ld   a,$00
5b64: 32 b9 8a     ld   ($8AB9),a
5b67: 3e 00        ld   a,$00
5b69: 32 b8 8a     ld   ($8AB8),a
5b6c: 3a b9 8a     ld   a,($8AB9)
5b6f: 6f           ld   l,a
5b70: 26 00        ld   h,$00
5b72: 29           add  hl,hl
5b73: 29           add  hl,hl
5b74: 29           add  hl,hl
5b75: 29           add  hl,hl
5b76: eb           ex   de,hl
5b77: dd 21 bc 8a  ld   ix,$8ABC
5b7b: dd 19        add  ix,de
5b7d: fd 21 af 8a  ld   iy,$8AAF
5b81: cd 52 5c     call $5C52
5b84: b7           or   a
5b85: c2 a4 5b     jp   nz,$5BA4
5b88: 06 09        ld   b,$09
5b8a: dd e5        push ix
5b8c: fd e5        push iy
5b8e: dd 7e 00     ld   a,(ix+$00)
5b91: fd 77 00     ld   (iy+$00),a
5b94: fd 23        inc  iy
5b96: dd 23        inc  ix
5b98: 10 f4        djnz $5B8E
5b9a: fd e1        pop  iy
5b9c: dd e1        pop  ix
5b9e: 3a b9 8a     ld   a,($8AB9)
5ba1: 32 b8 8a     ld   ($8AB8),a
5ba4: 3a b9 8a     ld   a,($8AB9)
5ba7: 3c           inc  a
5ba8: 32 b9 8a     ld   ($8AB9),a
5bab: fe 05        cp   $05
5bad: c2 6c 5b     jp   nz,$5B6C
5bb0: c9           ret
5bb1: cd d5 5c     call $5CD5
5bb4: 3e 00        ld   a,$00
5bb6: 32 b9 8a     ld   ($8AB9),a
5bb9: 3e 00        ld   a,$00
5bbb: 32 b8 8a     ld   ($8AB8),a
5bbe: 3a b9 8a     ld   a,($8AB9)
5bc1: 6f           ld   l,a
5bc2: 26 00        ld   h,$00
5bc4: 29           add  hl,hl
5bc5: 29           add  hl,hl
5bc6: 29           add  hl,hl
5bc7: 29           add  hl,hl
5bc8: eb           ex   de,hl
5bc9: dd 21 bc 8a  ld   ix,$8ABC
5bcd: dd 19        add  ix,de
5bcf: fd 21 af 8a  ld   iy,$8AAF
5bd3: fd e5        push iy
5bd5: dd e5        push ix
5bd7: fd e1        pop  iy
5bd9: dd e1        pop  ix
5bdb: cd 52 5c     call $5C52
5bde: fd e5        push iy
5be0: dd e5        push ix
5be2: fd e1        pop  iy
5be4: dd e1        pop  ix
5be6: b7           or   a
5be7: c2 06 5c     jp   nz,$5C06
5bea: 06 09        ld   b,$09
5bec: dd e5        push ix
5bee: fd e5        push iy
5bf0: dd 7e 00     ld   a,(ix+$00)
5bf3: fd 77 00     ld   (iy+$00),a
5bf6: fd 23        inc  iy
5bf8: dd 23        inc  ix
5bfa: 10 f4        djnz $5BF0
5bfc: fd e1        pop  iy
5bfe: dd e1        pop  ix
5c00: 3a b9 8a     ld   a,($8AB9)
5c03: 32 b8 8a     ld   ($8AB8),a
5c06: 3a b9 8a     ld   a,($8AB9)
5c09: 3c           inc  a
5c0a: 32 b9 8a     ld   ($8AB9),a
5c0d: fe 05        cp   $05
5c0f: c2 be 5b     jp   nz,$5BBE
5c12: c9           ret
5c13: 0e 05        ld   c,$05
5c15: 21 bc 8a     ld   hl,$8ABC
5c18: 11 3d 5c     ld   de,$5C3D
5c1b: e5           push hl
5c1c: d5           push de
5c1d: 11 4c 5c     ld   de,$5C4C
5c20: 06 06        ld   b,$06
5c22: 1a           ld   a,(de)
5c23: 77           ld   (hl),a
5c24: 23           inc  hl
5c25: 13           inc  de
5c26: 10 fa        djnz $5C22
5c28: d1           pop  de
5c29: 06 03        ld   b,$03
5c2b: 1a           ld   a,(de)
5c2c: 77           ld   (hl),a
5c2d: 23           inc  hl
5c2e: 13           inc  de
5c2f: 10 fa        djnz $5C2B
5c31: e1           pop  hl
5c32: d5           push de
5c33: 11 10 00     ld   de,$0010
5c36: 19           add  hl,de
5c37: d1           pop  de
5c38: 0d           dec  c
5c39: c2 1b 5c     jp   nz,$5C1B
5c3c: c9           ret
5c3d: 42           ld   b,d
5c3e: 44           ld   b,h
5c3f: 53           ld   d,e
5c40: 52           ld   d,d
5c41: 53           ld   d,e
5c42: 4d           ld   c,l
5c43: 42           ld   b,d
5c44: 44           ld   b,h
5c45: 53           ld   d,e
5c46: 44           ld   b,h
5c47: 4d           ld   c,l
5c48: 4c           ld   c,h
5c49: 50           ld   d,b
5c4a: 4c           ld   c,h
5c4b: 20 30        jr   nz,$5C7D
5c4d: 31 35 30     ld   sp,$3035
5c50: 30 30        jr   nc,$5C82
5c52: 21 a5 8a     ld   hl,$8AA5
5c55: 3a b9 8a     ld   a,($8AB9)
5c58: 5f           ld   e,a
5c59: 16 00        ld   d,$00
5c5b: 19           add  hl,de
5c5c: 7e           ld   a,(hl)
5c5d: b7           or   a
5c5e: c2 c7 5c     jp   nz,$5CC7
5c61: fd 7e 00     ld   a,(iy+$00)
5c64: dd 46 00     ld   b,(ix+$00)
5c67: 90           sub  b
5c68: ca 71 5c     jp   z,$5C71
5c6b: da c4 5c     jp   c,$5CC4
5c6e: c3 c7 5c     jp   $5CC7
5c71: fd 7e 01     ld   a,(iy+$01)
5c74: dd 46 01     ld   b,(ix+$01)
5c77: 90           sub  b
5c78: ca 81 5c     jp   z,$5C81
5c7b: da c4 5c     jp   c,$5CC4
5c7e: c3 c7 5c     jp   $5CC7
5c81: fd 7e 02     ld   a,(iy+$02)
5c84: dd 46 02     ld   b,(ix+$02)
5c87: 90           sub  b
5c88: ca 91 5c     jp   z,$5C91
5c8b: da c4 5c     jp   c,$5CC4
5c8e: c3 c7 5c     jp   $5CC7
5c91: fd 7e 03     ld   a,(iy+$03)
5c94: dd 46 03     ld   b,(ix+$03)
5c97: 90           sub  b
5c98: ca a1 5c     jp   z,$5CA1
5c9b: da c4 5c     jp   c,$5CC4
5c9e: c3 c7 5c     jp   $5CC7
5ca1: fd 7e 04     ld   a,(iy+$04)
5ca4: dd 46 04     ld   b,(ix+$04)
5ca7: 90           sub  b
5ca8: ca b1 5c     jp   z,$5CB1
5cab: da c4 5c     jp   c,$5CC4
5cae: c3 c7 5c     jp   $5CC7
5cb1: fd 7e 05     ld   a,(iy+$05)
5cb4: dd 46 05     ld   b,(ix+$05)
5cb7: 90           sub  b
5cb8: ca c1 5c     jp   z,$5CC1
5cbb: da c4 5c     jp   c,$5CC4
5cbe: c3 c7 5c     jp   $5CC7
5cc1: c3 c4 5c     jp   $5CC4
5cc4: 3e 00        ld   a,$00
5cc6: c9           ret
5cc7: 3e ff        ld   a,$FF
5cc9: c9           ret
5cca: 21 af 8a     ld   hl,$8AAF
5ccd: 06 09        ld   b,$09
5ccf: 36 00        ld   (hl),$00
5cd1: 23           inc  hl
5cd2: 10 fb        djnz $5CCF
5cd4: c9           ret
5cd5: 21 af 8a     ld   hl,$8AAF
5cd8: 06 09        ld   b,$09
5cda: 36 39        ld   (hl),$39
5cdc: 23           inc  hl
5cdd: 10 fb        djnz $5CDA
5cdf: c9           ret
5ce0: 21 0f 8b     ld   hl,$8B0F
5ce3: 06 1f        ld   b,$1F
5ce5: 36 20        ld   (hl),$20
5ce7: 23           inc  hl
5ce8: 10 fb        djnz $5CE5
5cea: 36 00        ld   (hl),$00
5cec: dd 21 0f 8b  ld   ix,$8B0F
5cf0: 11 07 00     ld   de,$0007
5cf3: dd 19        add  ix,de
5cf5: 21 b5 8a     ld   hl,$8AB5
5cf8: 06 03        ld   b,$03
5cfa: 7e           ld   a,(hl)
5cfb: fe 00        cp   $00
5cfd: c2 02 5d     jp   nz,$5D02
5d00: 3e 2d        ld   a,$2D
5d02: fe 40        cp   $40
5d04: c2 09 5d     jp   nz,$5D09
5d07: 3e 20        ld   a,$20
5d09: dd 77 00     ld   (ix+$00),a
5d0c: 23           inc  hl
5d0d: dd 23        inc  ix
5d0f: 10 e9        djnz $5CFA
5d11: 06 06        ld   b,$06
5d13: dd 21 0f 8b  ld   ix,$8B0F
5d17: 11 12 00     ld   de,$0012
5d1a: dd 19        add  ix,de
5d1c: 21 af 8a     ld   hl,$8AAF
5d1f: 7e           ld   a,(hl)
5d20: fe 30        cp   $30
5d22: ca 2e 5d     jp   z,$5D2E
5d25: 7e           ld   a,(hl)
5d26: fe 00        cp   $00
5d28: ca 36 5d     jp   z,$5D36
5d2b: c3 42 5d     jp   $5D42
5d2e: 23           inc  hl
5d2f: dd 23        inc  ix
5d31: 10 f2        djnz $5D25
5d33: c3 4d 5d     jp   $5D4D
5d36: dd 36 00 2d  ld   (ix+$00),$2D
5d3a: 23           inc  hl
5d3b: dd 23        inc  ix
5d3d: 10 e6        djnz $5D25
5d3f: c3 4d 5d     jp   $5D4D
5d42: dd 77 00     ld   (ix+$00),a
5d45: 23           inc  hl
5d46: dd 23        inc  ix
5d48: 10 db        djnz $5D25
5d4a: c3 4d 5d     jp   $5D4D
5d4d: fd 2a 0c 8b  ld   iy,($8B0C)
5d51: 21 0f 8b     ld   hl,$8B0F
5d54: cd 84 0b     call $0B84
5d57: c9           ret
5d58: cd 09 61     call $6109
5d5b: cd ca 5c     call $5CCA
5d5e: 3e 00        ld   a,$00
5d60: 32 b9 8a     ld   ($8AB9),a
5d63: 3e 00        ld   a,$00
5d65: 32 b8 8a     ld   ($8AB8),a
5d68: cd c2 60     call $60C2
5d6b: cd b1 5b     call $5BB1
5d6e: cd 09 61     call $6109
5d71: dd 2a 94 8a  ld   ix,($8A94)
5d75: fd 21 af 8a  ld   iy,$8AAF
5d79: cd 52 5c     call $5C52
5d7c: b7           or   a
5d7d: c2 e1 5e     jp   nz,$5EE1
5d80: cd bd 0a     call $0ABD
5d83: cd 18 35     call $3518
5d86: 21 40 40     ld   hl,$4040
5d89: 22 ff 83     ld   ($83FF),hl
5d8c: cd 14 30     call $3014
5d8f: d3 00        out  ($00),a
5d91: cd 18 35     call $3518
5d94: 21 c0 c0     ld   hl,$C0C0
5d97: 22 ff 83     ld   ($83FF),hl
5d9a: cd 14 30     call $3014
5d9d: d3 00        out  ($00),a
5d9f: cd 18 35     call $3518
5da2: 21 c0 40     ld   hl,$40C0
5da5: 22 ff 83     ld   ($83FF),hl
5da8: cd 14 30     call $3014
5dab: d3 00        out  ($00),a
5dad: cd 18 35     call $3518
5db0: 21 40 c0     ld   hl,$C040
5db3: 22 ff 83     ld   ($83FF),hl
5db6: cd 14 30     call $3014
5db9: d3 00        out  ($00),a
5dbb: cd 18 35     call $3518
5dbe: 21 80 80     ld   hl,$8080
5dc1: 22 ff 83     ld   ($83FF),hl
5dc4: cd 14 30     call $3014
5dc7: d3 00        out  ($00),a
5dc9: 3e 02        ld   a,$02
5dcb: 32 41 86     ld   ($8641),a
5dce: 3e 04        ld   a,$04
5dd0: 32 42 86     ld   ($8642),a
5dd3: fd 21 00 c8  ld   iy,$C800
5dd7: 21 27 5e     ld   hl,$5E27
5dda: 3e 13        ld   a,$13
5ddc: d3 50        out  ($50),a
5dde: cd f8 36     call $36F8
5de1: 3a b7 82     ld   a,($82B7)
5de4: cb 47        bit  0,a
5de6: c2 fa 5d     jp   nz,$5DFA
5de9: fd 21 00 d0  ld   iy,$D000
5ded: 21 0b 5e     ld   hl,$5E0B
5df0: 3e 27        ld   a,$27
5df2: d3 50        out  ($50),a
5df4: cd f8 36     call $36F8
5df7: c3 37 5e     jp   $5E37
5dfa: fd 21 00 d0  ld   iy,$D000
5dfe: 21 19 5e     ld   hl,$5E19
5e01: 3e 27        ld   a,$27
5e03: d3 50        out  ($50),a
5e05: cd f8 36     call $36F8
5e08: c3 37 5e     jp   $5E37
5e0b: 20 20        jr   nz,$5E2D
5e0d: 42           ld   b,d
5e0e: 59           ld   e,c
5e0f: 20 50        jr   nz,$5E61
5e11: 4c           ld   c,h
5e12: 41           ld   b,c
5e13: 59           ld   e,c
5e14: 45           ld   b,l
5e15: 52           ld   d,d
5e16: 20 31        jr   nz,$5E49
5e18: 00           nop
5e19: 20 20        jr   nz,$5E3B
5e1b: 42           ld   b,d
5e1c: 59           ld   e,c
5e1d: 20 50        jr   nz,$5E6F
5e1f: 4c           ld   c,h
5e20: 41           ld   b,c
5e21: 59           ld   e,c
5e22: 45           ld   b,l
5e23: 52           ld   d,d
5e24: 20 32        jr   nz,$5E58
5e26: 00           nop
5e27: 20 4e        jr   nz,$5E77
5e29: 45           ld   b,l
5e2a: 57           ld   d,a
5e2b: 20 48        jr   nz,$5E75
5e2d: 49           ld   c,c
5e2e: 47           ld   b,a
5e2f: 48           ld   c,b
5e30: 20 53        jr   nz,$5E85
5e32: 43           ld   b,e
5e33: 4f           ld   c,a
5e34: 52           ld   d,d
5e35: 45           ld   b,l
5e36: 00           nop
5e37: 3e 0c        ld   a,$0C
5e39: d3 33        out  ($33),a
5e3b: 06 14        ld   b,$14
5e3d: 3e 03        ld   a,$03
5e3f: d3 70        out  ($70),a
5e41: cd 4f 0b     call $0B4F
5e44: cd 4f 0b     call $0B4F
5e47: 3e 30        ld   a,$30
5e49: d3 70        out  ($70),a
5e4b: cd 4f 0b     call $0B4F
5e4e: cd 4f 0b     call $0B4F
5e51: cd 4f 0b     call $0B4F
5e54: 10 e7        djnz $5E3D
5e56: 3e 0d        ld   a,$0D
5e58: d3 33        out  ($33),a
5e5a: 3e 00        ld   a,$00
5e5c: d3 70        out  ($70),a
5e5e: cd 09 61     call $6109
5e61: 3e 00        ld   a,$00
5e63: 32 b9 8a     ld   ($8AB9),a
5e66: 3e 00        ld   a,$00
5e68: 32 b8 8a     ld   ($8AB8),a
5e6b: dd 21 af 8a  ld   ix,$8AAF
5e6f: fd 21 bc 8a  ld   iy,$8ABC
5e73: 3a b9 8a     ld   a,($8AB9)
5e76: 6f           ld   l,a
5e77: 26 00        ld   h,$00
5e79: 29           add  hl,hl
5e7a: 29           add  hl,hl
5e7b: 29           add  hl,hl
5e7c: 29           add  hl,hl
5e7d: eb           ex   de,hl
5e7e: fd 19        add  iy,de
5e80: cd 52 5c     call $5C52
5e83: b7           or   a
5e84: c2 a3 5e     jp   nz,$5EA3
5e87: 3a b9 8a     ld   a,($8AB9)
5e8a: 32 b8 8a     ld   ($8AB8),a
5e8d: 06 06        ld   b,$06
5e8f: fd e5        push iy
5e91: dd e5        push ix
5e93: fd 7e 00     ld   a,(iy+$00)
5e96: dd 77 00     ld   (ix+$00),a
5e99: dd 23        inc  ix
5e9b: fd 23        inc  iy
5e9d: 10 f4        djnz $5E93
5e9f: dd e1        pop  ix
5ea1: fd e1        pop  iy
5ea3: 3a b9 8a     ld   a,($8AB9)
5ea6: 3c           inc  a
5ea7: 32 b9 8a     ld   ($8AB9),a
5eaa: fe 05        cp   $05
5eac: c2 6b 5e     jp   nz,$5E6B
5eaf: 3a b8 8a     ld   a,($8AB8)
5eb2: 6f           ld   l,a
5eb3: 26 00        ld   h,$00
5eb5: 29           add  hl,hl
5eb6: 29           add  hl,hl
5eb7: 29           add  hl,hl
5eb8: 29           add  hl,hl
5eb9: eb           ex   de,hl
5eba: dd 21 bc 8a  ld   ix,$8ABC
5ebe: dd 19        add  ix,de
5ec0: dd 22 96 8a  ld   ($8A96),ix
5ec4: fd 2a 94 8a  ld   iy,($8A94)
5ec8: 06 06        ld   b,$06
5eca: fd e5        push iy
5ecc: dd e5        push ix
5ece: fd 7e 00     ld   a,(iy+$00)
5ed1: dd 77 00     ld   (ix+$00),a
5ed4: dd 23        inc  ix
5ed6: fd 23        inc  iy
5ed8: 10 f4        djnz $5ECE
5eda: dd e1        pop  ix
5edc: fd e1        pop  iy
5ede: c3 e2 5e     jp   $5EE2
5ee1: c9           ret
5ee2: 21 91 8a     ld   hl,$8A91
5ee5: 06 03        ld   b,$03
5ee7: 36 40        ld   (hl),$40
5ee9: 23           inc  hl
5eea: 10 fb        djnz $5EE7
5eec: 3e 00        ld   a,$00
5eee: 32 90 8a     ld   ($8A90),a
5ef1: 3e 00        ld   a,$00
5ef3: 32 b9 8a     ld   ($8AB9),a
5ef6: 3e 00        ld   a,$00
5ef8: 32 a4 8a     ld   ($8AA4),a
5efb: cd c2 60     call $60C2
5efe: cd bd 0a     call $0ABD
5f01: 21 00 c6     ld   hl,$C600
5f04: 22 99 8a     ld   ($8A99),hl
5f07: fd 21 00 c6  ld   iy,$C600
5f0b: 3e 13        ld   a,$13
5f0d: d3 50        out  ($50),a
5f0f: 21 19 61     ld   hl,$6119
5f12: cd 84 0b     call $0B84
5f15: 3e 26        ld   a,$26
5f17: d3 50        out  ($50),a
5f19: 21 38 61     ld   hl,$6138
5f1c: cd 84 0b     call $0B84
5f1f: 3e 01        ld   a,$01
5f21: d3 50        out  ($50),a
5f23: 21 57 61     ld   hl,$6157
5f26: cd 84 0b     call $0B84
5f29: 3e 27        ld   a,$27
5f2b: d3 50        out  ($50),a
5f2d: 21 8c 61     ld   hl,$618C
5f30: cd 84 0b     call $0B84
5f33: 3e 13        ld   a,$13
5f35: d3 50        out  ($50),a
5f37: 21 aa 61     ld   hl,$61AA
5f3a: cd 84 0b     call $0B84
5f3d: 3e 27        ld   a,$27
5f3f: d3 50        out  ($50),a
5f41: 21 e1 61     ld   hl,$61E1
5f44: cd 84 0b     call $0B84
5f47: 3e 24        ld   a,$24
5f49: d3 50        out  ($50),a
5f4b: 21 ff 61     ld   hl,$61FF
5f4e: cd 84 0b     call $0B84
5f51: 3e 12        ld   a,$12
5f53: d3 50        out  ($50),a
5f55: 3e 00        ld   a,$00
5f57: 32 a2 8a     ld   ($8AA2),a
5f5a: 3a 9b 8a     ld   a,($8A9B)
5f5d: 5f           ld   e,a
5f5e: 16 00        ld   d,$00
5f60: 21 9d 8a     ld   hl,$8A9D
5f63: cd 7e 0a     call $0A7E
5f66: 21 a1 8a     ld   hl,$8AA1
5f69: fd 21 68 c9  ld   iy,$C968
5f6d: cd 84 0b     call $0B84
5f70: cd 85 5f     call $5F85
5f73: cd 2e 60     call $602E
5f76: cd cd 60     call $60CD
5f79: cd 4f 0b     call $0B4F
5f7c: 3a 90 8a     ld   a,($8A90)
5f7f: b7           or   a
5f80: c2 eb 60     jp   nz,$60EB
5f83: 18 cc        jr   $5F51
5f85: 3a 9c 8a     ld   a,($8A9C)
5f88: e6 0f        and  $0F
5f8a: fe 0f        cp   $0F
5f8c: c0           ret  nz
5f8d: 3a 09 80     ld   a,($8009)
5f90: cb 77        bit  6,a
5f92: ca a3 5f     jp   z,$5FA3
5f95: 3a b7 82     ld   a,($82B7)
5f98: cb 47        bit  0,a
5f9a: ca a3 5f     jp   z,$5FA3
5f9d: 3a 0c 80     ld   a,($800C)
5fa0: c3 a6 5f     jp   $5FA6
5fa3: 3a 0b 80     ld   a,($800B)
5fa6: 2f           cpl
5fa7: cb 47        bit  0,a
5fa9: c2 c7 5f     jp   nz,$5FC7
5fac: cb 4f        bit  1,a
5fae: c2 dd 5f     jp   nz,$5FDD
5fb1: cb 5f        bit  3,a
5fb3: c2 f3 5f     jp   nz,$5FF3
5fb6: cb 57        bit  2,a
5fb8: c2 0c 60     jp   nz,$600C
5fbb: 3e 00        ld   a,$00
5fbd: 32 a4 8a     ld   ($8AA4),a
5fc0: c9           ret
5fc1: 3e ff        ld   a,$FF
5fc3: 32 90 8a     ld   ($8A90),a
5fc6: c9           ret
5fc7: 3a b9 8a     ld   a,($8AB9)
5fca: 5f           ld   e,a
5fcb: 16 00        ld   d,$00
5fcd: 21 91 8a     ld   hl,$8A91
5fd0: 19           add  hl,de
5fd1: 7e           ld   a,(hl)
5fd2: 3c           inc  a
5fd3: fe 5b        cp   $5B
5fd5: ca da 5f     jp   z,$5FDA
5fd8: 77           ld   (hl),a
5fd9: c9           ret
5fda: 36 40        ld   (hl),$40
5fdc: c9           ret
5fdd: 3a b9 8a     ld   a,($8AB9)
5fe0: 5f           ld   e,a
5fe1: 16 00        ld   d,$00
5fe3: 21 91 8a     ld   hl,$8A91
5fe6: 19           add  hl,de
5fe7: 7e           ld   a,(hl)
5fe8: 3d           dec  a
5fe9: fe 3f        cp   $3F
5feb: ca f0 5f     jp   z,$5FF0
5fee: 77           ld   (hl),a
5fef: c9           ret
5ff0: 36 5a        ld   (hl),$5A
5ff2: c9           ret
5ff3: 3a a4 8a     ld   a,($8AA4)
5ff6: b7           or   a
5ff7: c2 0b 60     jp   nz,$600B
5ffa: 3e ff        ld   a,$FF
5ffc: 32 a4 8a     ld   ($8AA4),a
5fff: 3a b9 8a     ld   a,($8AB9)
6002: 3c           inc  a
6003: 32 b9 8a     ld   ($8AB9),a
6006: fe 03        cp   $03
6008: ca c1 5f     jp   z,$5FC1
600b: c9           ret
600c: 3a a4 8a     ld   a,($8AA4)
600f: b7           or   a
6010: c2 22 60     jp   nz,$6022
6013: 3e ff        ld   a,$FF
6015: 32 a4 8a     ld   ($8AA4),a
6018: 3a b9 8a     ld   a,($8AB9)
601b: 3d           dec  a
601c: 32 b9 8a     ld   ($8AB9),a
601f: fa 23 60     jp   m,$6023
6022: c9           ret
6023: af           xor  a
6024: 32 b9 8a     ld   ($8AB9),a
6027: c9           ret
6028: 3e 02        ld   a,$02
602a: 32 b9 8a     ld   ($8AB9),a
602d: c9           ret
602e: 21 8e 8a     ld   hl,$8A8E
6031: 36 00        ld   (hl),$00
6033: 23           inc  hl
6034: 36 00        ld   (hl),$00
6036: 3e 00        ld   a,$00
6038: 32 98 8a     ld   ($8A98),a
603b: 3a 98 8a     ld   a,($8A98)
603e: 5f           ld   e,a
603f: 16 00        ld   d,$00
6041: 21 91 8a     ld   hl,$8A91
6044: 19           add  hl,de
6045: 7e           ld   a,(hl)
6046: fe 40        cp   $40
6048: c2 4d 60     jp   nz,$604D
604b: 3e 2a        ld   a,$2A
604d: 32 8e 8a     ld   ($8A8E),a
6050: fd 21 0d d7  ld   iy,$D70D
6054: 3a 98 8a     ld   a,($8A98)
6057: 5f           ld   e,a
6058: 16 00        ld   d,$00
605a: fd 19        add  iy,de
605c: fd e5        push iy
605e: 3e 27        ld   a,$27
6060: d3 50        out  ($50),a
6062: 3a 8e 8a     ld   a,($8A8E)
6065: 32 9d 8a     ld   ($8A9D),a
6068: 3e 20        ld   a,$20
606a: 32 8e 8a     ld   ($8A8E),a
606d: 21 8e 8a     ld   hl,$8A8E
6070: cd 84 0b     call $0B84
6073: 3a 9d 8a     ld   a,($8A9D)
6076: 32 8e 8a     ld   ($8A8E),a
6079: fd e1        pop  iy
607b: 3a b9 8a     ld   a,($8AB9)
607e: 47           ld   b,a
607f: 3a 98 8a     ld   a,($8A98)
6082: 90           sub  b
6083: ca 89 60     jp   z,$6089
6086: c3 9c 60     jp   $609C
6089: 3a b6 82     ld   a,($82B6)
608c: e6 10        and  $10
608e: c2 98 60     jp   nz,$6098
6091: 3e 27        ld   a,$27
6093: d3 50        out  ($50),a
6095: c3 9c 60     jp   $609C
6098: 3e 01        ld   a,$01
609a: d3 50        out  ($50),a
609c: 21 8e 8a     ld   hl,$8A8E
609f: cd 84 0b     call $0B84
60a2: 3a 98 8a     ld   a,($8A98)
60a5: 3c           inc  a
60a6: 32 98 8a     ld   ($8A98),a
60a9: fe 03        cp   $03
60ab: c2 3b 60     jp   nz,$603B
60ae: 3e 27        ld   a,$27
60b0: d3 50        out  ($50),a
60b2: 21 b9 60     ld   hl,$60B9
60b5: cd 84 0b     call $0B84
60b8: c9           ret
60b9: 20 20        jr   nz,$60DB
60bb: 3c           inc  a
60bc: 44           ld   b,h
60bd: 4f           ld   c,a
60be: 4e           ld   c,(hl)
60bf: 45           ld   b,l
60c0: 3e 00        ld   a,$00
60c2: 3e 3c        ld   a,$3C
60c4: 32 9b 8a     ld   ($8A9B),a
60c7: 3e 3c        ld   a,$3C
60c9: 32 9c 8a     ld   ($8A9C),a
60cc: c9           ret
60cd: 3a 9c 8a     ld   a,($8A9C)
60d0: 3d           dec  a
60d1: 32 9c 8a     ld   ($8A9C),a
60d4: ca d8 60     jp   z,$60D8
60d7: c9           ret
60d8: 3e 3c        ld   a,$3C
60da: 32 9c 8a     ld   ($8A9C),a
60dd: 3a 9b 8a     ld   a,($8A9B)
60e0: 3d           dec  a
60e1: 32 9b 8a     ld   ($8A9B),a
60e4: c0           ret  nz
60e5: 3e ff        ld   a,$FF
60e7: 32 90 8a     ld   ($8A90),a
60ea: c9           ret
60eb: fd 2a 96 8a  ld   iy,($8A96)
60ef: 11 06 00     ld   de,$0006
60f2: fd 19        add  iy,de
60f4: 21 91 8a     ld   hl,$8A91
60f7: 06 03        ld   b,$03
60f9: 7e           ld   a,(hl)
60fa: fd 77 00     ld   (iy+$00),a
60fd: 23           inc  hl
60fe: fd 23        inc  iy
6100: 10 f7        djnz $60F9
6102: cd bd 0a     call $0ABD
6105: cd e2 5a     call $5AE2
6108: c9           ret
6109: 21 a5 8a     ld   hl,$8AA5
610c: 06 0a        ld   b,$0A
610e: 36 00        ld   (hl),$00
6110: 23           inc  hl
6111: 10 fb        djnz $610E
6113: 3e 00        ld   a,$00
6115: 32 b9 8a     ld   ($8AB9),a
6118: c9           ret
6119: 20 20        jr   nz,$613B
611b: 20 20        jr   nz,$613D
611d: 3e 3e        ld   a,$3E
611f: 20 48        jr   nz,$6169
6121: 20 49        jr   nz,$616C
6123: 20 47        jr   nz,$616C
6125: 20 48        jr   nz,$616F
6127: 20 20        jr   nz,$6149
6129: 53           ld   d,e
612a: 20 43        jr   nz,$616F
612c: 20 4f        jr   nz,$617D
612e: 20 52        jr   nz,$6182
6130: 20 45        jr   nz,$6177
6132: 20 3c        jr   nz,$6170
6134: 3c           inc  a
6135: 0d           dec  c
6136: 0a           ld   a,(bc)
6137: 00           nop
6138: 20 20        jr   nz,$615A
613a: 20 2d        jr   nz,$6169
613c: 3e 20        ld   a,$20
613e: 53           ld   d,e
613f: 41           ld   b,c
6140: 56           ld   d,(hl)
6141: 45           ld   b,l
6142: 20 59        jr   nz,$619D
6144: 4f           ld   c,a
6145: 55           ld   d,l
6146: 52           ld   d,d
6147: 20 33        jr   nz,$617C
6149: 20 4c        jr   nz,$6197
614b: 45           ld   b,l
614c: 54           ld   d,h
614d: 54           ld   d,h
614e: 45           ld   b,l
614f: 52           ld   d,d
6150: 53           ld   d,e
6151: 20 3c        jr   nz,$618F
6153: 2d           dec  l
6154: 0d           dec  c
6155: 0a           ld   a,(bc)
6156: 00           nop
6157: 20 20        jr   nz,$6179
6159: 20 20        jr   nz,$617B
615b: 20 20        jr   nz,$617D
615d: 20 59        jr   nz,$61B8
615f: 4f           ld   c,a
6160: 55           ld   d,l
6161: 20 4e        jr   nz,$61B1
6163: 4f           ld   c,a
6164: 57           ld   d,a
6165: 20 48        jr   nz,$61AF
6167: 41           ld   b,c
6168: 56           ld   d,(hl)
6169: 45           ld   b,l
616a: 0d           dec  c
616b: 0a           ld   a,(bc)
616c: 20 20        jr   nz,$618E
616e: 20 20        jr   nz,$6190
6170: 20 20        jr   nz,$6192
6172: 20 20        jr   nz,$6194
6174: 20 20        jr   nz,$6196
6176: 20 20        jr   nz,$6198
6178: 53           ld   d,e
6179: 45           ld   b,l
617a: 43           ld   b,e
617b: 4f           ld   c,a
617c: 4e           ld   c,(hl)
617d: 44           ld   b,h
617e: 53           ld   d,e
617f: 20 4c        jr   nz,$61CD
6181: 45           ld   b,l
6182: 46           ld   b,(hl)
6183: 54           ld   d,h
6184: 2e 0d        ld   l,$0D
6186: 0a           ld   a,(bc)
6187: 0d           dec  c
6188: 0a           ld   a,(bc)
6189: 0d           dec  c
618a: 0a           ld   a,(bc)
618b: 00           nop
618c: 20 20        jr   nz,$61AE
618e: 20 2d        jr   nz,$61BD
6190: 2d           dec  l
6191: 2d           dec  l
6192: 2d           dec  l
6193: 2d           dec  l
6194: 2d           dec  l
6195: 2d           dec  l
6196: 2d           dec  l
6197: 2d           dec  l
6198: 2d           dec  l
6199: 2d           dec  l
619a: 2d           dec  l
619b: 2d           dec  l
619c: 2d           dec  l
619d: 2d           dec  l
619e: 2d           dec  l
619f: 2d           dec  l
61a0: 2d           dec  l
61a1: 2d           dec  l
61a2: 2d           dec  l
61a3: 2d           dec  l
61a4: 2d           dec  l
61a5: 2d           dec  l
61a6: 2d           dec  l
61a7: 0d           dec  c
61a8: 0a           ld   a,(bc)
61a9: 00           nop
61aa: 20 20        jr   nz,$61CC
61ac: 20 31        jr   nz,$61DF
61ae: 2e 20        ld   l,$20
61b0: 4d           ld   c,l
61b1: 4f           ld   c,a
61b2: 56           ld   d,(hl)
61b3: 45           ld   b,l
61b4: 20 48        jr   nz,$61FE
61b6: 41           ld   b,c
61b7: 4e           ld   c,(hl)
61b8: 44           ld   b,h
61b9: 4c           ld   c,h
61ba: 45           ld   b,l
61bb: 20 55        jr   nz,$6212
61bd: 50           ld   d,b
61be: 20 4f        jr   nz,$620F
61c0: 52           ld   d,d
61c1: 0d           dec  c
61c2: 0a           ld   a,(bc)
61c3: 20 20        jr   nz,$61E5
61c5: 20 20        jr   nz,$61E7
61c7: 20 44        jr   nz,$620D
61c9: 4f           ld   c,a
61ca: 57           ld   d,a
61cb: 4e           ld   c,(hl)
61cc: 20 54        jr   nz,$6222
61ce: 4f           ld   c,a
61cf: 20 43        jr   nz,$6214
61d1: 48           ld   c,b
61d2: 41           ld   b,c
61d3: 4e           ld   c,(hl)
61d4: 47           ld   b,a
61d5: 45           ld   b,l
61d6: 20 4c        jr   nz,$6224
61d8: 45           ld   b,l
61d9: 54           ld   d,h
61da: 54           ld   d,h
61db: 45           ld   b,l
61dc: 52           ld   d,d
61dd: 2e 0d        ld   l,$0D
61df: 0a           ld   a,(bc)
61e0: 00           nop
61e1: 20 20        jr   nz,$6203
61e3: 20 2d        jr   nz,$6212
61e5: 2d           dec  l
61e6: 2d           dec  l
61e7: 2d           dec  l
61e8: 2d           dec  l
61e9: 2d           dec  l
61ea: 2d           dec  l
61eb: 2d           dec  l
61ec: 2d           dec  l
61ed: 2d           dec  l
61ee: 2d           dec  l
61ef: 2d           dec  l
61f0: 2d           dec  l
61f1: 2d           dec  l
61f2: 2d           dec  l
61f3: 2d           dec  l
61f4: 2d           dec  l
61f5: 2d           dec  l
61f6: 2d           dec  l
61f7: 2d           dec  l
61f8: 2d           dec  l
61f9: 2d           dec  l
61fa: 2d           dec  l
61fb: 2d           dec  l
61fc: 0d           dec  c
61fd: 0a           ld   a,(bc)
61fe: 00           nop
61ff: 20 20        jr   nz,$6221
6201: 20 32        jr   nz,$6235
6203: 2e 20        ld   l,$20
6205: 4d           ld   c,l
6206: 4f           ld   c,a
6207: 56           ld   d,(hl)
6208: 45           ld   b,l
6209: 20 4c        jr   nz,$6257
620b: 45           ld   b,l
620c: 46           ld   b,(hl)
620d: 54           ld   d,h
620e: 20 26        jr   nz,$6236
6210: 20 52        jr   nz,$6264
6212: 49           ld   c,c
6213: 47           ld   b,a
6214: 48           ld   c,b
6215: 54           ld   d,h
6216: 20 20        jr   nz,$6238
6218: 20 0d        jr   nz,$6227
621a: 0a           ld   a,(bc)
621b: 20 20        jr   nz,$623D
621d: 20 20        jr   nz,$623F
621f: 20 20        jr   nz,$6241
6221: 46           ld   b,(hl)
6222: 4f           ld   c,a
6223: 52           ld   d,d
6224: 20 4e        jr   nz,$6274
6226: 45           ld   b,l
6227: 58           ld   e,b
6228: 54           ld   d,h
6229: 20 45        jr   nz,$6270
622b: 4e           ld   c,(hl)
622c: 54           ld   d,h
622d: 52           ld   d,d
622e: 59           ld   e,c
622f: 2e 20        ld   l,$20
6231: 20 20        jr   nz,$6253
6233: 20 20        jr   nz,$6255
6235: 20 0d        jr   nz,$6244
6237: 0a           ld   a,(bc)
6238: 20 20        jr   nz,$625A
623a: 20 2d        jr   nz,$6269
623c: 2d           dec  l
623d: 2d           dec  l
623e: 2d           dec  l
623f: 2d           dec  l
6240: 2d           dec  l
6241: 2d           dec  l
6242: 2d           dec  l
6243: 2d           dec  l
6244: 2d           dec  l
6245: 2d           dec  l
6246: 2d           dec  l
6247: 2d           dec  l
6248: 2d           dec  l
6249: 2d           dec  l
624a: 2d           dec  l
624b: 2d           dec  l
624c: 2d           dec  l
624d: 2d           dec  l
624e: 2d           dec  l
624f: 2d           dec  l
6250: 2d           dec  l
6251: 2d           dec  l
6252: 2d           dec  l
6253: 00           nop
6254: 20 20        jr   nz,$6276
6256: 20 20        jr   nz,$6278
6258: 54           ld   d,h
6259: 48           ld   c,b
625a: 45           ld   b,l
625b: 20 46        jr   nz,$62A3
625d: 49           ld   c,c
625e: 56           ld   d,(hl)
625f: 45           ld   b,l
6260: 20 48        jr   nz,$62AA
6262: 49           ld   c,c
6263: 47           ld   b,a
6264: 48           ld   c,b
6265: 45           ld   b,l
6266: 53           ld   d,e
6267: 54           ld   d,h
6268: 20 53        jr   nz,$62BD
626a: 43           ld   b,e
626b: 4f           ld   c,a
626c: 52           ld   d,d
626d: 45           ld   b,l
626e: 53           ld   d,e
626f: 20 20        jr   nz,$6291
6271: 20 20        jr   nz,$6293
6273: 0d           dec  c
6274: 0a           ld   a,(bc)
6275: 20 20        jr   nz,$6297
6277: 20 20        jr   nz,$6299
6279: 2a 2a 2a     ld   hl,($2A2A)
627c: 2a 2a 2a     ld   hl,($2A2A)
627f: 2a 2a 2a     ld   hl,($2A2A)
6282: 2a 2a 2a     ld   hl,($2A2A)
6285: 2a 2a 2a     ld   hl,($2A2A)
6288: 2a 2a 2a     ld   hl,($2A2A)
628b: 2a 2a 2a     ld   hl,($2A2A)
628e: 2a 2a 20     ld   hl,($202A)
6291: 20 20        jr   nz,$62B3
6293: 20 0d        jr   nz,$62A2
6295: 0a           ld   a,(bc)
6296: 00           nop
6297: 3e 00        ld   a,$00
6299: 32 2f 8b     ld   ($8B2F),a
629c: fd 21 00 c2  ld   iy,$C200
62a0: 3e 13        ld   a,$13
62a2: d3 50        out  ($50),a
62a4: 21 93 64     ld   hl,$6493
62a7: cd 84 0b     call $0B84
62aa: 3a 09 80     ld   a,($8009)
62ad: e6 03        and  $03
62af: 11 fd 62     ld   de,$62FD
62b2: cd 01 65     call $6501
62b5: 3a 09 80     ld   a,($8009)
62b8: 1f           rra
62b9: 1f           rra
62ba: e6 03        and  $03
62bc: 11 5d 63     ld   de,$635D
62bf: cd 01 65     call $6501
62c2: 3a 09 80     ld   a,($8009)
62c5: 1f           rra
62c6: 1f           rra
62c7: 1f           rra
62c8: 1f           rra
62c9: 1f           rra
62ca: 1f           rra
62cb: e6 01        and  $01
62cd: 11 a5 63     ld   de,$63A5
62d0: cd 01 65     call $6501
62d3: 3a 0a 80     ld   a,($800A)
62d6: 1f           rra
62d7: 1f           rra
62d8: 1f           rra
62d9: e6 01        and  $01
62db: 11 d5 63     ld   de,$63D5
62de: cd 01 65     call $6501
62e1: 3a 0a 80     ld   a,($800A)
62e4: cb 5f        bit  3,a
62e6: c8           ret  z
62e7: 1f           rra
62e8: 1f           rra
62e9: e6 01        and  $01
62eb: 11 fb 63     ld   de,$63FB
62ee: cd 01 65     call $6501
62f1: 3a 0a 80     ld   a,($800A)
62f4: e6 03        and  $03
62f6: 11 37 64     ld   de,$6437
62f9: cd 01 65     call $6501
62fc: c9           ret
62fd: 05           dec  b
62fe: 63           ld   h,e
62ff: 1b           dec  de
6300: 63           ld   h,e
6301: 31 63 47     ld   sp,$4763
6304: 63           ld   h,e
6305: 31 20 47     ld   sp,$4720
6308: 41           ld   b,c
6309: 4d           ld   c,l
630a: 45           ld   b,l
630b: 20 50        jr   nz,$635D
630d: 45           ld   b,l
630e: 52           ld   d,d
630f: 20 43        jr   nz,$6354
6311: 4f           ld   c,a
6312: 49           ld   c,c
6313: 4e           ld   c,(hl)
6314: 20 20        jr   nz,$6336
6316: 20 20        jr   nz,$6338
6318: 20 20        jr   nz,$633A
631a: 00           nop
631b: 31 20 47     ld   sp,$4720
631e: 41           ld   b,c
631f: 4d           ld   c,l
6320: 45           ld   b,l
6321: 20 50        jr   nz,$6373
6323: 45           ld   b,l
6324: 52           ld   d,d
6325: 20 32        jr   nz,$6359
6327: 20 43        jr   nz,$636C
6329: 4f           ld   c,a
632a: 49           ld   c,c
632b: 4e           ld   c,(hl)
632c: 53           ld   d,e
632d: 20 20        jr   nz,$634F
632f: 20 00        jr   nz,$6331
6331: 32 20 47     ld   ($4720),a
6334: 41           ld   b,c
6335: 4d           ld   c,l
6336: 45           ld   b,l
6337: 53           ld   d,e
6338: 20 50        jr   nz,$638A
633a: 45           ld   b,l
633b: 52           ld   d,d
633c: 20 43        jr   nz,$6381
633e: 4f           ld   c,a
633f: 49           ld   c,c
6340: 4e           ld   c,(hl)
6341: 20 20        jr   nz,$6363
6343: 20 20        jr   nz,$6365
6345: 20 00        jr   nz,$6347
6347: 31 20 47     ld   sp,$4720
634a: 41           ld   b,c
634b: 4d           ld   c,l
634c: 45           ld   b,l
634d: 2f           cpl
634e: 43           ld   b,e
634f: 4f           ld   c,a
6350: 49           ld   c,c
6351: 4e           ld   c,(hl)
6352: 20 26        jr   nz,$637A
6354: 20 33        jr   nz,$6389
6356: 20 46        jr   nz,$639E
6358: 4f           ld   c,a
6359: 52           ld   d,d
635a: 20 32        jr   nz,$638E
635c: 00           nop
635d: 65           ld   h,l
635e: 63           ld   h,e
635f: 75           ld   (hl),l
6360: 63           ld   h,e
6361: 85           add  a,l
6362: 63           ld   h,e
6363: 95           sub  l
6364: 63           ld   h,e
6365: 33           inc  sp
6366: 20 43        jr   nz,$63AB
6368: 41           ld   b,c
6369: 52           ld   d,d
636a: 53           ld   d,e
636b: 20 50        jr   nz,$63BD
636d: 45           ld   b,l
636e: 52           ld   d,d
636f: 20 47        jr   nz,$63B8
6371: 41           ld   b,c
6372: 4d           ld   c,l
6373: 45           ld   b,l
6374: 00           nop
6375: 34           inc  (hl)
6376: 20 43        jr   nz,$63BB
6378: 41           ld   b,c
6379: 52           ld   d,d
637a: 53           ld   d,e
637b: 20 50        jr   nz,$63CD
637d: 45           ld   b,l
637e: 52           ld   d,d
637f: 20 47        jr   nz,$63C8
6381: 41           ld   b,c
6382: 4d           ld   c,l
6383: 45           ld   b,l
6384: 00           nop
6385: 35           dec  (hl)
6386: 20 43        jr   nz,$63CB
6388: 41           ld   b,c
6389: 52           ld   d,d
638a: 53           ld   d,e
638b: 20 50        jr   nz,$63DD
638d: 45           ld   b,l
638e: 52           ld   d,d
638f: 20 47        jr   nz,$63D8
6391: 41           ld   b,c
6392: 4d           ld   c,l
6393: 45           ld   b,l
6394: 00           nop
6395: 37           scf
6396: 20 43        jr   nz,$63DB
6398: 41           ld   b,c
6399: 52           ld   d,d
639a: 53           ld   d,e
639b: 20 50        jr   nz,$63ED
639d: 45           ld   b,l
639e: 52           ld   d,d
639f: 20 47        jr   nz,$63E8
63a1: 41           ld   b,c
63a2: 4d           ld   c,l
63a3: 45           ld   b,l
63a4: 00           nop
63a5: a9           xor  c
63a6: 63           ld   h,e
63a7: bf           cp   a
63a8: 63           ld   h,e
63a9: 55           ld   d,l
63aa: 50           ld   d,b
63ab: 52           ld   d,d
63ac: 49           ld   c,c
63ad: 47           ld   b,a
63ae: 48           ld   c,b
63af: 54           ld   d,h
63b0: 20 47        jr   nz,$63F9
63b2: 41           ld   b,c
63b3: 4d           ld   c,l
63b4: 45           ld   b,l
63b5: 20 56        jr   nz,$640D
63b7: 45           ld   b,l
63b8: 52           ld   d,d
63b9: 53           ld   d,e
63ba: 49           ld   c,c
63bb: 4f           ld   c,a
63bc: 4e           ld   c,(hl)
63bd: 20 00        jr   nz,$63BF
63bf: 43           ld   b,e
63c0: 4f           ld   c,a
63c1: 43           ld   b,e
63c2: 4b           ld   c,e
63c3: 54           ld   d,h
63c4: 41           ld   b,c
63c5: 49           ld   c,c
63c6: 4c           ld   c,h
63c7: 20 47        jr   nz,$6410
63c9: 41           ld   b,c
63ca: 4d           ld   c,l
63cb: 45           ld   b,l
63cc: 20 56        jr   nz,$6424
63ce: 45           ld   b,l
63cf: 52           ld   d,d
63d0: 53           ld   d,e
63d1: 49           ld   c,c
63d2: 4f           ld   c,a
63d3: 4e           ld   c,(hl)
63d4: 00           nop
63d5: d9           exx
63d6: 63           ld   h,e
63d7: ea 63 4e     jp   pe,$4E63
63da: 4f           ld   c,a
63db: 20 42        jr   nz,$641F
63dd: 4f           ld   c,a
63de: 4e           ld   c,(hl)
63df: 55           ld   d,l
63e0: 53           ld   d,e
63e1: 20 43        jr   nz,$6426
63e3: 41           ld   b,c
63e4: 52           ld   d,d
63e5: 53           ld   d,e
63e6: 20 20        jr   nz,$6408
63e8: 20 00        jr   nz,$63EA
63ea: 42           ld   b,d
63eb: 4f           ld   c,a
63ec: 4e           ld   c,(hl)
63ed: 55           ld   d,l
63ee: 53           ld   d,e
63ef: 20 43        jr   nz,$6434
63f1: 41           ld   b,c
63f2: 52           ld   d,d
63f3: 53           ld   d,e
63f4: 20 47        jr   nz,$643D
63f6: 49           ld   c,c
63f7: 56           ld   d,(hl)
63f8: 45           ld   b,l
63f9: 4e           ld   c,(hl)
63fa: 00           nop
63fb: 1b           dec  de
63fc: 64           ld   h,h
63fd: ff           rst  $38
63fe: 63           ld   h,e
63ff: 4f           ld   c,a
6400: 4e           ld   c,(hl)
6401: 4c           ld   c,h
6402: 59           ld   e,c
6403: 20 4f        jr   nz,$6454
6405: 4e           ld   c,(hl)
6406: 45           ld   b,l
6407: 20 43        jr   nz,$644C
6409: 41           ld   b,c
640a: 52           ld   d,d
640b: 20 45        jr   nz,$6452
640d: 58           ld   e,b
640e: 54           ld   d,h
640f: 52           ld   d,d
6410: 41           ld   b,c
6411: 20 50        jr   nz,$6463
6413: 45           ld   b,l
6414: 52           ld   d,d
6415: 20 47        jr   nz,$645E
6417: 41           ld   b,c
6418: 4d           ld   c,l
6419: 45           ld   b,l
641a: 00           nop
641b: 4d           ld   c,l
641c: 55           ld   d,l
641d: 4c           ld   c,h
641e: 54           ld   d,h
641f: 49           ld   c,c
6420: 50           ld   d,b
6421: 4c           ld   c,h
6422: 45           ld   b,l
6423: 20 43        jr   nz,$6468
6425: 41           ld   b,c
6426: 52           ld   d,d
6427: 53           ld   d,e
6428: 20 50        jr   nz,$647A
642a: 45           ld   b,l
642b: 52           ld   d,d
642c: 20 47        jr   nz,$6475
642e: 41           ld   b,c
642f: 4d           ld   c,l
6430: 45           ld   b,l
6431: 20 20        jr   nz,$6453
6433: 20 20        jr   nz,$6455
6435: 20 00        jr   nz,$6437
6437: 3f           ccf
6438: 64           ld   h,h
6439: 54           ld   d,h
643a: 64           ld   h,h
643b: 69           ld   l,c
643c: 64           ld   h,h
643d: 7e           ld   a,(hl)
643e: 64           ld   h,h
643f: 31 30 2c     ld   sp,$2C30
6442: 30 30        jr   nc,$6474
6444: 30 20        jr   nc,$6466
6446: 50           ld   d,b
6447: 45           ld   b,l
6448: 52           ld   d,d
6449: 20 42        jr   nz,$648D
644b: 4f           ld   c,a
644c: 4e           ld   c,(hl)
644d: 55           ld   d,l
644e: 53           ld   d,e
644f: 20 43        jr   nz,$6494
6451: 41           ld   b,c
6452: 52           ld   d,d
6453: 00           nop
6454: 32 30 2c     ld   ($2C30),a
6457: 30 30        jr   nc,$6489
6459: 30 20        jr   nc,$647B
645b: 50           ld   d,b
645c: 45           ld   b,l
645d: 52           ld   d,d
645e: 20 42        jr   nz,$64A2
6460: 4f           ld   c,a
6461: 4e           ld   c,(hl)
6462: 55           ld   d,l
6463: 53           ld   d,e
6464: 20 43        jr   nz,$64A9
6466: 41           ld   b,c
6467: 52           ld   d,d
6468: 00           nop
6469: 33           inc  sp
646a: 30 2c        jr   nc,$6498
646c: 30 30        jr   nc,$649E
646e: 30 20        jr   nc,$6490
6470: 50           ld   d,b
6471: 45           ld   b,l
6472: 52           ld   d,d
6473: 20 42        jr   nz,$64B7
6475: 4f           ld   c,a
6476: 4e           ld   c,(hl)
6477: 55           ld   d,l
6478: 53           ld   d,e
6479: 20 43        jr   nz,$64BE
647b: 41           ld   b,c
647c: 52           ld   d,d
647d: 00           nop
647e: 34           inc  (hl)
647f: 30 2c        jr   nc,$64AD
6481: 30 30        jr   nc,$64B3
6483: 30 20        jr   nc,$64A5
6485: 50           ld   d,b
6486: 45           ld   b,l
6487: 52           ld   d,d
6488: 20 42        jr   nz,$64CC
648a: 4f           ld   c,a
648b: 4e           ld   c,(hl)
648c: 55           ld   d,l
648d: 53           ld   d,e
648e: 20 43        jr   nz,$64D3
6490: 41           ld   b,c
6491: 52           ld   d,d
6492: 00           nop
6493: 20 20        jr   nz,$64B5
6495: 20 2a        jr   nz,$64C1
6497: 2a 2a 20     ld   hl,($202A)
649a: 4f           ld   c,a
649b: 50           ld   d,b
649c: 54           ld   d,h
649d: 49           ld   c,c
649e: 4f           ld   c,a
649f: 4e           ld   c,(hl)
64a0: 53           ld   d,e
64a1: 20 53        jr   nz,$64F6
64a3: 45           ld   b,l
64a4: 54           ld   d,h
64a5: 20 2a        jr   nz,$64D1
64a7: 2a 2a 2a     ld   hl,($2A2A)
64aa: 0d           dec  c
64ab: 0a           ld   a,(bc)
64ac: 20 46        jr   nz,$64F4
64ae: 4f           ld   c,a
64af: 52           ld   d,d
64b0: 20 53        jr   nz,$6505
64b2: 4f           ld   c,a
64b3: 46           ld   b,(hl)
64b4: 54           ld   d,h
64b5: 57           ld   d,a
64b6: 41           ld   b,c
64b7: 52           ld   d,d
64b8: 45           ld   b,l
64b9: 20 56        jr   nz,$6511
64bb: 45           ld   b,l
64bc: 52           ld   d,d
64bd: 53           ld   d,e
64be: 49           ld   c,c
64bf: 4f           ld   c,a
64c0: 4e           ld   c,(hl)
64c1: 20 30        jr   nz,$64F3
64c3: 31 30 33     ld   sp,$3330
64c6: 38 32        jr   c,$64FA
64c8: 0d           dec  c
64c9: 0a           ld   a,(bc)
64ca: 0d           dec  c
64cb: 0a           ld   a,(bc)
64cc: 20 20        jr   nz,$64EE
64ce: 20 42        jr   nz,$6512
64d0: 41           ld   b,c
64d1: 53           ld   d,e
64d2: 45           ld   b,l
64d3: 44           ld   b,h
64d4: 20 4f        jr   nz,$6525
64d6: 4e           ld   c,(hl)
64d7: 20 44        jr   nz,$651D
64d9: 49           ld   c,c
64da: 50           ld   d,b
64db: 53           ld   d,e
64dc: 57           ld   d,a
64dd: 49           ld   c,c
64de: 54           ld   d,h
64df: 43           ld   b,e
64e0: 48           ld   c,b
64e1: 45           ld   b,l
64e2: 53           ld   d,e
64e3: 0d           dec  c
64e4: 0a           ld   a,(bc)
64e5: 20 20        jr   nz,$6507
64e7: 20 4c        jr   nz,$6535
64e9: 4f           ld   c,a
64ea: 43           ld   b,e
64eb: 41           ld   b,c
64ec: 54           ld   d,h
64ed: 45           ld   b,l
64ee: 44           ld   b,h
64ef: 20 4f        jr   nz,$6540
64f1: 4e           ld   c,(hl)
64f2: 20 49        jr   nz,$653D
64f4: 2f           cpl
64f5: 4f           ld   c,a
64f6: 20 42        jr   nz,$653A
64f8: 4f           ld   c,a
64f9: 41           ld   b,c
64fa: 52           ld   d,d
64fb: 44           ld   b,h
64fc: 0d           dec  c
64fd: 0a           ld   a,(bc)
64fe: 0d           dec  c
64ff: 0a           ld   a,(bc)
6500: 00           nop
6501: 6f           ld   l,a
6502: 26 00        ld   h,$00
6504: 29           add  hl,hl
6505: 19           add  hl,de
6506: 5e           ld   e,(hl)
6507: 23           inc  hl
6508: 56           ld   d,(hl)
6509: eb           ex   de,hl
650a: e5           push hl
650b: 21 29 65     ld   hl,$6529
650e: cd 84 0b     call $0B84
6511: e1           pop  hl
6512: 3a 2f 8b     ld   a,($8B2F)
6515: 3c           inc  a
6516: 32 2f 8b     ld   ($8B2F),a
6519: e6 07        and  $07
651b: ca 12 65     jp   z,$6512
651e: d3 50        out  ($50),a
6520: 11 04 00     ld   de,$0004
6523: fd 19        add  iy,de
6525: cd 84 0b     call $0B84
6528: c9           ret
6529: 0d           dec  c
652a: 0a           ld   a,(bc)
652b: 0d           dec  c
652c: 0a           ld   a,(bc)
652d: 00           nop
652e: a1           and  c
652f: 5f           ld   e,a
6530: 1c           inc  e
6531: 5f           ld   e,a
6532: 1c           inc  e
6533: 5f           ld   e,a
6534: 1c           inc  e
6535: 57           ld   d,a
6536: 80           add  a,b
6537: 80           add  a,b
6538: 53           ld   d,e
6539: 80           add  a,b
653a: 80           add  a,b
653b: 90           sub  b
653c: 80           add  a,b
653d: 80           add  a,b
653e: 13           inc  de
653f: 80           add  a,b
6540: 00           nop
6541: 00           nop
6542: 00           nop
6543: 80           add  a,b
6544: 13           inc  de
6545: 80           add  a,b
6546: 80           add  a,b
6547: 80           add  a,b
6548: 80           add  a,b
6549: 80           add  a,b
654a: 80           add  a,b
654b: 13           inc  de
654c: 80           add  a,b
654d: 13           inc  de
654e: 80           add  a,b
654f: 13           inc  de
6550: 80           add  a,b
6551: 13           inc  de
6552: 80           add  a,b
6553: 13           inc  de
6554: 80           add  a,b
6555: 13           inc  de
6556: 80           add  a,b
6557: 80           add  a,b
6558: 13           inc  de
6559: 80           add  a,b
655a: 80           add  a,b
655b: 90           sub  b
655c: 80           add  a,b
655d: 80           add  a,b
655e: 13           inc  de
655f: 80           add  a,b
6560: 00           nop
6561: 00           nop
6562: 00           nop
6563: 80           add  a,b
6564: 5b           ld   e,e
6565: 1c           inc  e
6566: 1c           inc  e
6567: 5d           ld   e,l
6568: 1c           inc  e
6569: 1c           inc  e
656a: 1c           inc  e
656b: 5f           ld   e,a
656c: 1c           inc  e
656d: 5e           ld   e,(hl)
656e: 1c           inc  e
656f: 5f           ld   e,a
6570: 1c           inc  e
6571: 5f           ld   e,a
6572: 1c           inc  e
6573: 5f           ld   e,a
6574: 1c           inc  e
6575: 56           ld   d,(hl)
6576: 80           add  a,b
6577: 80           add  a,b
6578: 13           inc  de
6579: 80           add  a,b
657a: 80           add  a,b
657b: 59           ld   e,c
657c: 1c           inc  e
657d: 1c           inc  e
657e: 57           ld   d,a
657f: 80           add  a,b
6580: 00           nop
6581: 00           nop
6582: 80           add  a,b
6583: 80           add  a,b
6584: 13           inc  de
6585: 80           add  a,b
6586: 80           add  a,b
6587: 13           inc  de
6588: 80           add  a,b
6589: 80           add  a,b
658a: 80           add  a,b
658b: 13           inc  de
658c: 80           add  a,b
658d: 80           add  a,b
658e: 80           add  a,b
658f: 13           inc  de
6590: 80           add  a,b
6591: 13           inc  de
6592: 80           add  a,b
6593: 13           inc  de
6594: 80           add  a,b
6595: 80           add  a,b
6596: 80           add  a,b
6597: 80           add  a,b
6598: 13           inc  de
6599: 80           add  a,b
659a: 80           add  a,b
659b: 13           inc  de
659c: 80           add  a,b
659d: 80           add  a,b
659e: 13           inc  de
659f: 80           add  a,b
65a0: 00           nop
65a1: 00           nop
65a2: 80           add  a,b
65a3: 80           add  a,b
65a4: 13           inc  de
65a5: 80           add  a,b
65a6: 80           add  a,b
65a7: 13           inc  de
65a8: 80           add  a,b
65a9: 80           add  a,b
65aa: 80           add  a,b
65ab: 13           inc  de
65ac: 80           add  a,b
65ad: 80           add  a,b
65ae: 80           add  a,b
65af: 13           inc  de
65b0: 80           add  a,b
65b1: 13           inc  de
65b2: 80           add  a,b
65b3: 13           inc  de
65b4: 80           add  a,b
65b5: 80           add  a,b
65b6: 80           add  a,b
65b7: 80           add  a,b
65b8: 13           inc  de
65b9: 80           add  a,b
65ba: 80           add  a,b
65bb: 13           inc  de
65bc: 80           add  a,b
65bd: 80           add  a,b
65be: 13           inc  de
65bf: 80           add  a,b
65c0: 80           add  a,b
65c1: 00           nop
65c2: 1c           inc  e
65c3: 1c           inc  e
65c4: 57           ld   d,a
65c5: 80           add  a,b
65c6: 80           add  a,b
65c7: 6b           ld   l,e
65c8: 1c           inc  e
65c9: 1c           inc  e
65ca: 1c           inc  e
65cb: 5f           ld   e,a
65cc: 1c           inc  e
65cd: 5d           ld   e,l
65ce: 1c           inc  e
65cf: 57           ld   d,a
65d0: 80           add  a,b
65d1: 13           inc  de
65d2: 80           add  a,b
65d3: 5b           ld   e,e
65d4: 1c           inc  e
65d5: 5d           ld   e,l
65d6: 1c           inc  e
65d7: 5d           ld   e,l
65d8: 6e           ld   l,(hl)
65d9: 1c           inc  e
65da: 1c           inc  e
65db: 57           ld   d,a
65dc: 80           add  a,b
65dd: 80           add  a,b
65de: 5b           ld   e,e
65df: 1c           inc  e
65e0: 1c           inc  e
65e1: 0c           inc  c
65e2: 80           add  a,b
65e3: 80           add  a,b
65e4: 13           inc  de
65e5: 80           add  a,b
65e6: 80           add  a,b
65e7: 13           inc  de
65e8: 80           add  a,b
65e9: 80           add  a,b
65ea: 80           add  a,b
65eb: 13           inc  de
65ec: 80           add  a,b
65ed: 13           inc  de
65ee: 80           add  a,b
65ef: 13           inc  de
65f0: 80           add  a,b
65f1: 13           inc  de
65f2: 80           add  a,b
65f3: 13           inc  de
65f4: 80           add  a,b
65f5: 13           inc  de
65f6: 80           add  a,b
65f7: 13           inc  de
65f8: 80           add  a,b
65f9: 80           add  a,b
65fa: 80           add  a,b
65fb: 13           inc  de
65fc: 80           add  a,b
65fd: 80           add  a,b
65fe: 13           inc  de
65ff: 80           add  a,b
6600: 80           add  a,b
6601: 00           nop
6602: 80           add  a,b
6603: 80           add  a,b
6604: 13           inc  de
6605: 80           add  a,b
6606: 80           add  a,b
6607: 13           inc  de
6608: 80           add  a,b
6609: 80           add  a,b
660a: 80           add  a,b
660b: 5b           ld   e,e
660c: 1c           inc  e
660d: 5f           ld   e,a
660e: 1c           inc  e
660f: 57           ld   d,a
6610: 80           add  a,b
6611: 13           inc  de
6612: 80           add  a,b
6613: 5b           ld   e,e
6614: 1c           inc  e
6615: 57           ld   d,a
6616: 80           add  a,b
6617: 13           inc  de
6618: 80           add  a,b
6619: 80           add  a,b
661a: 80           add  a,b
661b: 13           inc  de
661c: 80           add  a,b
661d: 80           add  a,b
661e: 13           inc  de
661f: 80           add  a,b
6620: 00           nop
6621: 00           nop
6622: 00           nop
6623: 80           add  a,b
6624: 13           inc  de
6625: 80           add  a,b
6626: 80           add  a,b
6627: 5a           ld   e,d
6628: 1c           inc  e
6629: 55           ld   d,l
662a: 80           add  a,b
662b: 13           inc  de
662c: 80           add  a,b
662d: 13           inc  de
662e: 80           add  a,b
662f: 13           inc  de
6630: c0           ret  nz
6631: 13           inc  de
6632: c0           ret  nz
6633: 13           inc  de
6634: 80           add  a,b
6635: 13           inc  de
6636: 80           add  a,b
6637: 13           inc  de
6638: 80           add  a,b
6639: 59           ld   e,c
663a: 1c           inc  e
663b: 56           ld   d,(hl)
663c: 80           add  a,b
663d: 80           add  a,b
663e: 13           inc  de
663f: 80           add  a,b
6640: 00           nop
6641: 00           nop
6642: 00           nop
6643: 80           add  a,b
6644: 13           inc  de
6645: 80           add  a,b
6646: 80           add  a,b
6647: 80           add  a,b
6648: 80           add  a,b
6649: 13           inc  de
664a: 80           add  a,b
664b: 5a           ld   e,d
664c: 1c           inc  e
664d: 5e           ld   e,(hl)
664e: 1c           inc  e
664f: 56           ld   d,(hl)
6650: c0           ret  nz
6651: 13           inc  de
6652: c0           ret  nz
6653: 5a           ld   e,d
6654: 1c           inc  e
6655: 5e           ld   e,(hl)
6656: 1c           inc  e
6657: 56           ld   d,(hl)
6658: 80           add  a,b
6659: 13           inc  de
665a: 80           add  a,b
665b: 80           add  a,b
665c: 80           add  a,b
665d: 80           add  a,b
665e: 13           inc  de
665f: 80           add  a,b
6660: 00           nop
6661: 00           nop
6662: 00           nop
6663: 80           add  a,b
6664: 13           inc  de
6665: 80           add  a,b
6666: 80           add  a,b
6667: 80           add  a,b
6668: 80           add  a,b
6669: 13           inc  de
666a: 80           add  a,b
666b: 80           add  a,b
666c: 80           add  a,b
666d: 80           add  a,b
666e: c0           ret  nz
666f: c0           ret  nz
6670: c0           ret  nz
6671: 13           inc  de
6672: c0           ret  nz
6673: c0           ret  nz
6674: c0           ret  nz
6675: 80           add  a,b
6676: 80           add  a,b
6677: 80           add  a,b
6678: 80           add  a,b
6679: 13           inc  de
667a: 80           add  a,b
667b: 80           add  a,b
667c: 80           add  a,b
667d: 80           add  a,b
667e: 13           inc  de
667f: 80           add  a,b
6680: 00           nop
6681: 00           nop
6682: 00           nop
6683: 80           add  a,b
6684: 5a           ld   e,d
6685: 1c           inc  e
6686: 1c           inc  e
6687: 1c           inc  e
6688: 1c           inc  e
6689: 5e           ld   e,(hl)
668a: 1c           inc  e
668b: 1c           inc  e
668c: 1c           inc  e
668d: 1c           inc  e
668e: 1c           inc  e
668f: 1c           inc  e
6690: 1c           inc  e
6691: 5e           ld   e,(hl)
6692: 1c           inc  e
6693: 1c           inc  e
6694: 1c           inc  e
6695: 1c           inc  e
6696: 1c           inc  e
6697: 1c           inc  e
6698: 1c           inc  e
6699: 5e           ld   e,(hl)
669a: 1c           inc  e
669b: 1c           inc  e
669c: 1c           inc  e
669d: 1c           inc  e
669e: 56           ld   d,(hl)
669f: 80           add  a,b
66a0: 00           nop
66a1: 00           nop
66a2: 00           nop
66a3: 80           add  a,b
66a4: 80           add  a,b
66a5: 80           add  a,b
66a6: 80           add  a,b
66a7: 80           add  a,b
66a8: 80           add  a,b
66a9: 80           add  a,b
66aa: 80           add  a,b
66ab: 80           add  a,b
66ac: 80           add  a,b
66ad: 80           add  a,b
66ae: 80           add  a,b
66af: 80           add  a,b
66b0: 80           add  a,b
66b1: 80           add  a,b
66b2: 80           add  a,b
66b3: 80           add  a,b
66b4: 80           add  a,b
66b5: 80           add  a,b
66b6: 80           add  a,b
66b7: 80           add  a,b
66b8: 80           add  a,b
66b9: 80           add  a,b
66ba: 80           add  a,b
66bb: 80           add  a,b
66bc: 80           add  a,b
66bd: 80           add  a,b
66be: 80           add  a,b
66bf: 80           add  a,b
66c0: 00           nop
66c1: 00           nop
66c2: 00           nop
66c3: 00           nop
66c4: 00           nop
66c5: 00           nop
66c6: 00           nop
66c7: 00           nop
66c8: 00           nop
66c9: 00           nop
66ca: 00           nop
66cb: 00           nop
66cc: 00           nop
66cd: 00           nop
66ce: 00           nop
66cf: 00           nop
66d0: 00           nop
66d1: 00           nop
66d2: 00           nop
66d3: 00           nop
66d4: 00           nop
66d5: 00           nop
66d6: 00           nop
66d7: 00           nop
66d8: 00           nop
66d9: 00           nop
66da: 00           nop
66db: 00           nop
66dc: 00           nop
66dd: 00           nop
66de: 00           nop
66df: 00           nop
66e0: 00           nop
66e1: 00           nop
66e2: 00           nop
66e3: 00           nop
66e4: 00           nop
66e5: 00           nop
66e6: 00           nop
66e7: 00           nop
66e8: 00           nop
66e9: 00           nop
66ea: 00           nop
66eb: 00           nop
66ec: 00           nop
66ed: 00           nop
66ee: 00           nop
66ef: 00           nop
66f0: 00           nop
66f1: 42           ld   b,d
66f2: 00           nop
66f3: 00           nop
66f4: 00           nop
66f5: 00           nop
66f6: 00           nop
66f7: 00           nop
66f8: 00           nop
66f9: 00           nop
66fa: 00           nop
66fb: 00           nop
66fc: 00           nop
66fd: 00           nop
66fe: 00           nop
66ff: 00           nop
6700: 00           nop
6701: 00           nop
6702: 00           nop
6703: 00           nop
6704: 00           nop
6705: 00           nop
6706: 00           nop
6707: 00           nop
6708: 00           nop
6709: 00           nop
670a: 00           nop
670b: 00           nop
670c: 00           nop
670d: 00           nop
670e: 00           nop
670f: 00           nop
6710: 00           nop
6711: 00           nop
6712: 00           nop
6713: 00           nop
6714: 00           nop
6715: 00           nop
6716: 00           nop
6717: 00           nop
6718: 00           nop
6719: 00           nop
671a: 00           nop
671b: 00           nop
671c: 00           nop
671d: 00           nop
671e: 00           nop
671f: 00           nop
6720: 00           nop
6721: 00           nop
6722: 00           nop
6723: 00           nop
6724: 00           nop
6725: 00           nop
6726: 00           nop
6727: 00           nop
6728: 00           nop
6729: 00           nop
672a: 00           nop
672b: 00           nop
672c: 00           nop
672d: 00           nop
672e: 00           nop
672f: 00           nop
6730: 00           nop
6731: 00           nop
6732: 00           nop
6733: 00           nop
6734: 00           nop
6735: 00           nop
6736: 00           nop
6737: 00           nop
6738: 00           nop
6739: 00           nop
673a: 00           nop
673b: 00           nop
673c: 00           nop
673d: 00           nop
673e: 00           nop
673f: 00           nop
6740: 00           nop
6741: 00           nop
6742: 00           nop
6743: 80           add  a,b
6744: 80           add  a,b
6745: 80           add  a,b
6746: 80           add  a,b
6747: 80           add  a,b
6748: 80           add  a,b
6749: 80           add  a,b
674a: 80           add  a,b
674b: 80           add  a,b
674c: 80           add  a,b
674d: 80           add  a,b
674e: 80           add  a,b
674f: 80           add  a,b
6750: 80           add  a,b
6751: 80           add  a,b
6752: 80           add  a,b
6753: 80           add  a,b
6754: 80           add  a,b
6755: 80           add  a,b
6756: 80           add  a,b
6757: 80           add  a,b
6758: 80           add  a,b
6759: 80           add  a,b
675a: 80           add  a,b
675b: 80           add  a,b
675c: 80           add  a,b
675d: 80           add  a,b
675e: 80           add  a,b
675f: 80           add  a,b
6760: 00           nop
6761: 00           nop
6762: 80           add  a,b
6763: 80           add  a,b
6764: 80           add  a,b
6765: 80           add  a,b
6766: 59           ld   e,c
6767: 1c           inc  e
6768: 1c           inc  e
6769: 1c           inc  e
676a: 1c           inc  e
676b: 5d           ld   e,l
676c: 1c           inc  e
676d: 1c           inc  e
676e: 1c           inc  e
676f: 1c           inc  e
6770: 5d           ld   e,l
6771: 1c           inc  e
6772: 5d           ld   e,l
6773: 1c           inc  e
6774: 1c           inc  e
6775: 1c           inc  e
6776: 1c           inc  e
6777: 1c           inc  e
6778: 5d           ld   e,l
6779: 1c           inc  e
677a: 1c           inc  e
677b: 1c           inc  e
677c: 55           ld   d,l
677d: 80           add  a,b
677e: 80           add  a,b
677f: 80           add  a,b
6780: 00           nop
6781: 00           nop
6782: 80           add  a,b
6783: 80           add  a,b
6784: 80           add  a,b
6785: 80           add  a,b
6786: 13           inc  de
6787: 80           add  a,b
6788: 80           add  a,b
6789: 80           add  a,b
678a: 80           add  a,b
678b: 13           inc  de
678c: 80           add  a,b
678d: 80           add  a,b
678e: 80           add  a,b
678f: 80           add  a,b
6790: 13           inc  de
6791: 80           add  a,b
6792: 13           inc  de
6793: 80           add  a,b
6794: 80           add  a,b
6795: 80           add  a,b
6796: 80           add  a,b
6797: 80           add  a,b
6798: 13           inc  de
6799: 80           add  a,b
679a: 80           add  a,b
679b: 80           add  a,b
679c: 13           inc  de
679d: 80           add  a,b
679e: 80           add  a,b
679f: 80           add  a,b
67a0: 00           nop
67a1: 00           nop
67a2: 1c           inc  e
67a3: 1c           inc  e
67a4: 1c           inc  e
67a5: 1c           inc  e
67a6: 57           ld   d,a
67a7: 80           add  a,b
67a8: 80           add  a,b
67a9: 80           add  a,b
67aa: 80           add  a,b
67ab: 13           inc  de
67ac: 80           add  a,b
67ad: 80           add  a,b
67ae: 80           add  a,b
67af: 80           add  a,b
67b0: 5b           ld   e,e
67b1: 1c           inc  e
67b2: 57           ld   d,a
67b3: 80           add  a,b
67b4: 80           add  a,b
67b5: c0           ret  nz
67b6: 80           add  a,b
67b7: 80           add  a,b
67b8: 13           inc  de
67b9: 80           add  a,b
67ba: 80           add  a,b
67bb: 80           add  a,b
67bc: 5b           ld   e,e
67bd: 1c           inc  e
67be: 1c           inc  e
67bf: 1c           inc  e
67c0: 1c           inc  e
67c1: 0c           inc  c
67c2: 80           add  a,b
67c3: 80           add  a,b
67c4: 80           add  a,b
67c5: 80           add  a,b
67c6: 13           inc  de
67c7: 80           add  a,b
67c8: 80           add  a,b
67c9: 59           ld   e,c
67ca: 1c           inc  e
67cb: 6f           ld   l,a
67cc: 1c           inc  e
67cd: 55           ld   d,l
67ce: 80           add  a,b
67cf: 80           add  a,b
67d0: 13           inc  de
67d1: 80           add  a,b
67d2: 5b           ld   e,e
67d3: 1c           inc  e
67d4: 1c           inc  e
67d5: 5d           ld   e,l
67d6: 1c           inc  e
67d7: 1c           inc  e
67d8: 67           ld   h,a
67d9: 80           add  a,b
67da: 80           add  a,b
67db: 80           add  a,b
67dc: 13           inc  de
67dd: 80           add  a,b
67de: 80           add  a,b
67df: 80           add  a,b
67e0: 00           nop
67e1: 00           nop
67e2: 80           add  a,b
67e3: 80           add  a,b
67e4: 80           add  a,b
67e5: 80           add  a,b
67e6: 13           inc  de
67e7: 80           add  a,b
67e8: 80           add  a,b
67e9: 13           inc  de
67ea: 80           add  a,b
67eb: 13           inc  de
67ec: 80           add  a,b
67ed: 13           inc  de
67ee: 80           add  a,b
67ef: 80           add  a,b
67f0: 13           inc  de
67f1: 80           add  a,b
67f2: 13           inc  de
67f3: 80           add  a,b
67f4: 80           add  a,b
67f5: 13           inc  de
67f6: 80           add  a,b
67f7: 80           add  a,b
67f8: 13           inc  de
67f9: 80           add  a,b
67fa: 80           add  a,b
67fb: 80           add  a,b
67fc: 13           inc  de
67fd: 80           add  a,b
67fe: 90           sub  b
67ff: 80           add  a,b
6800: 00           nop
6801: 00           nop
6802: 00           nop
6803: 80           add  a,b
6804: 80           add  a,b
6805: 80           add  a,b
6806: 13           inc  de
6807: 80           add  a,b
6808: 80           add  a,b
6809: 5b           ld   e,e
680a: 1c           inc  e
680b: 5f           ld   e,a
680c: 1c           inc  e
680d: 5e           ld   e,(hl)
680e: 1c           inc  e
680f: 5d           ld   e,l
6810: 5e           ld   e,(hl)
6811: 1c           inc  e
6812: 5e           ld   e,(hl)
6813: 5d           ld   e,l
6814: 1c           inc  e
6815: 57           ld   d,a
6816: 90           sub  b
6817: 90           sub  b
6818: 5b           ld   e,e
6819: 1c           inc  e
681a: 1c           inc  e
681b: 1c           inc  e
681c: 57           ld   d,a
681d: 80           add  a,b
681e: 90           sub  b
681f: 80           add  a,b
6820: 00           nop
6821: 00           nop
6822: 00           nop
6823: 80           add  a,b
6824: 80           add  a,b
6825: 80           add  a,b
6826: 13           inc  de
6827: 80           add  a,b
6828: 80           add  a,b
6829: 13           inc  de
682a: 80           add  a,b
682b: 13           inc  de
682c: 80           add  a,b
682d: 80           add  a,b
682e: 80           add  a,b
682f: 13           inc  de
6830: 80           add  a,b
6831: 80           add  a,b
6832: 80           add  a,b
6833: 13           inc  de
6834: 80           add  a,b
6835: 13           inc  de
6836: 80           add  a,b
6837: 80           add  a,b
6838: 13           inc  de
6839: 80           add  a,b
683a: 80           add  a,b
683b: 80           add  a,b
683c: 13           inc  de
683d: 80           add  a,b
683e: 90           sub  b
683f: 80           add  a,b
6840: 00           nop
6841: 00           nop
6842: 00           nop
6843: 80           add  a,b
6844: 80           add  a,b
6845: 80           add  a,b
6846: 13           inc  de
6847: 80           add  a,b
6848: 80           add  a,b
6849: 5b           ld   e,e
684a: 1c           inc  e
684b: 57           ld   d,a
684c: 80           add  a,b
684d: 80           add  a,b
684e: 80           add  a,b
684f: 13           inc  de
6850: 80           add  a,b
6851: 80           add  a,b
6852: 80           add  a,b
6853: 13           inc  de
6854: 80           add  a,b
6855: 13           inc  de
6856: 80           add  a,b
6857: 80           add  a,b
6858: 13           inc  de
6859: 80           add  a,b
685a: 80           add  a,b
685b: 80           add  a,b
685c: 13           inc  de
685d: 80           add  a,b
685e: 80           add  a,b
685f: 80           add  a,b
6860: 00           nop
6861: 00           nop
6862: 80           add  a,b
6863: 80           add  a,b
6864: 59           ld   e,c
6865: 1c           inc  e
6866: 5e           ld   e,(hl)
6867: 1c           inc  e
6868: 1c           inc  e
6869: 57           ld   d,a
686a: 80           add  a,b
686b: 5b           ld   e,e
686c: 1c           inc  e
686d: 5d           ld   e,l
686e: 1c           inc  e
686f: 5f           ld   e,a
6870: 1c           inc  e
6871: 5d           ld   e,l
6872: 1c           inc  e
6873: 5f           ld   e,a
6874: 1c           inc  e
6875: 57           ld   d,a
6876: 80           add  a,b
6877: 80           add  a,b
6878: 5b           ld   e,e
6879: 1c           inc  e
687a: 1c           inc  e
687b: 1c           inc  e
687c: 5e           ld   e,(hl)
687d: 1c           inc  e
687e: 55           ld   d,l
687f: 80           add  a,b
6880: 80           add  a,b
6881: 00           nop
6882: 80           add  a,b
6883: 80           add  a,b
6884: 13           inc  de
6885: 80           add  a,b
6886: 80           add  a,b
6887: 80           add  a,b
6888: 80           add  a,b
6889: 13           inc  de
688a: 80           add  a,b
688b: 13           inc  de
688c: 80           add  a,b
688d: 13           inc  de
688e: 80           add  a,b
688f: 13           inc  de
6890: 80           add  a,b
6891: 13           inc  de
6892: 80           add  a,b
6893: 13           inc  de
6894: 80           add  a,b
6895: 13           inc  de
6896: 80           add  a,b
6897: 80           add  a,b
6898: 13           inc  de
6899: 80           add  a,b
689a: 80           add  a,b
689b: 80           add  a,b
689c: 80           add  a,b
689d: 80           add  a,b
689e: 13           inc  de
689f: 80           add  a,b
68a0: 80           add  a,b
68a1: 00           nop
68a2: 1c           inc  e
68a3: 1c           inc  e
68a4: 5f           ld   e,a
68a5: 1c           inc  e
68a6: 1c           inc  e
68a7: 1c           inc  e
68a8: 1c           inc  e
68a9: 57           ld   d,a
68aa: 80           add  a,b
68ab: 5b           ld   e,e
68ac: 1c           inc  e
68ad: 5f           ld   e,a
68ae: 1c           inc  e
68af: 5f           ld   e,a
68b0: 1c           inc  e
68b1: 5f           ld   e,a
68b2: 1c           inc  e
68b3: 5f           ld   e,a
68b4: 1c           inc  e
68b5: 57           ld   d,a
68b6: 80           add  a,b
68b7: 80           add  a,b
68b8: 13           inc  de
68b9: 80           add  a,b
68ba: 80           add  a,b
68bb: 80           add  a,b
68bc: 80           add  a,b
68bd: 80           add  a,b
68be: 5b           ld   e,e
68bf: 1c           inc  e
68c0: 1c           inc  e
68c1: 0c           inc  c
68c2: 80           add  a,b
68c3: 80           add  a,b
68c4: 13           inc  de
68c5: 80           add  a,b
68c6: 80           add  a,b
68c7: 80           add  a,b
68c8: 80           add  a,b
68c9: 13           inc  de
68ca: 80           add  a,b
68cb: 13           inc  de
68cc: 80           add  a,b
68cd: 13           inc  de
68ce: 80           add  a,b
68cf: 13           inc  de
68d0: 80           add  a,b
68d1: 13           inc  de
68d2: 80           add  a,b
68d3: 13           inc  de
68d4: 80           add  a,b
68d5: 13           inc  de
68d6: 80           add  a,b
68d7: 80           add  a,b
68d8: 13           inc  de
68d9: 80           add  a,b
68da: 80           add  a,b
68db: 80           add  a,b
68dc: 80           add  a,b
68dd: 80           add  a,b
68de: 13           inc  de
68df: 80           add  a,b
68e0: 80           add  a,b
68e1: 00           nop
68e2: 80           add  a,b
68e3: 80           add  a,b
68e4: 5b           ld   e,e
68e5: 1c           inc  e
68e6: 1c           inc  e
68e7: 1c           inc  e
68e8: 1c           inc  e
68e9: 5e           ld   e,(hl)
68ea: 1c           inc  e
68eb: 5f           ld   e,a
68ec: 1c           inc  e
68ed: 5f           ld   e,a
68ee: 1c           inc  e
68ef: 5f           ld   e,a
68f0: 1c           inc  e
68f1: 5f           ld   e,a
68f2: 1c           inc  e
68f3: 5f           ld   e,a
68f4: 1c           inc  e
68f5: 57           ld   d,a
68f6: 80           add  a,b
68f7: 80           add  a,b
68f8: 5b           ld   e,e
68f9: 1c           inc  e
68fa: 1c           inc  e
68fb: 1c           inc  e
68fc: 1c           inc  e
68fd: 1c           inc  e
68fe: 57           ld   d,a
68ff: 80           add  a,b
6900: 80           add  a,b
6901: 00           nop
6902: 00           nop
6903: 80           add  a,b
6904: 13           inc  de
6905: 80           add  a,b
6906: 80           add  a,b
6907: 80           add  a,b
6908: 80           add  a,b
6909: 80           add  a,b
690a: 80           add  a,b
690b: 13           inc  de
690c: 80           add  a,b
690d: 13           inc  de
690e: 80           add  a,b
690f: 13           inc  de
6910: 80           add  a,b
6911: 13           inc  de
6912: 80           add  a,b
6913: 13           inc  de
6914: 80           add  a,b
6915: 13           inc  de
6916: 80           add  a,b
6917: 80           add  a,b
6918: 13           inc  de
6919: 80           add  a,b
691a: 80           add  a,b
691b: 90           sub  b
691c: 80           add  a,b
691d: 80           add  a,b
691e: 13           inc  de
691f: 80           add  a,b
6920: 00           nop
6921: 00           nop
6922: 00           nop
6923: 80           add  a,b
6924: 13           inc  de
6925: 80           add  a,b
6926: 80           add  a,b
6927: 80           add  a,b
6928: 80           add  a,b
6929: 80           add  a,b
692a: 80           add  a,b
692b: 5b           ld   e,e
692c: 1c           inc  e
692d: 5f           ld   e,a
692e: 1c           inc  e
692f: 5f           ld   e,a
6930: 1c           inc  e
6931: 5f           ld   e,a
6932: 1c           inc  e
6933: 5f           ld   e,a
6934: 1c           inc  e
6935: 57           ld   d,a
6936: 80           add  a,b
6937: 80           add  a,b
6938: 13           inc  de
6939: 80           add  a,b
693a: 80           add  a,b
693b: 90           sub  b
693c: 80           add  a,b
693d: 80           add  a,b
693e: 13           inc  de
693f: 80           add  a,b
6940: 00           nop
6941: 00           nop
6942: 00           nop
6943: 80           add  a,b
6944: 13           inc  de
6945: 80           add  a,b
6946: 80           add  a,b
6947: 80           add  a,b
6948: 80           add  a,b
6949: 80           add  a,b
694a: 80           add  a,b
694b: 13           inc  de
694c: 80           add  a,b
694d: 13           inc  de
694e: 80           add  a,b
694f: 13           inc  de
6950: 80           add  a,b
6951: 13           inc  de
6952: 80           add  a,b
6953: 13           inc  de
6954: 80           add  a,b
6955: 13           inc  de
6956: 80           add  a,b
6957: 80           add  a,b
6958: 13           inc  de
6959: 80           add  a,b
695a: 80           add  a,b
695b: 90           sub  b
695c: 80           add  a,b
695d: 80           add  a,b
695e: 13           inc  de
695f: 80           add  a,b
6960: 00           nop
6961: 00           nop
6962: 00           nop
6963: 80           add  a,b
6964: 5b           ld   e,e
6965: 1c           inc  e
6966: 1c           inc  e
6967: 5d           ld   e,l
6968: 1c           inc  e
6969: 1c           inc  e
696a: 1c           inc  e
696b: 5f           ld   e,a
696c: 1c           inc  e
696d: 5e           ld   e,(hl)
696e: 1c           inc  e
696f: 5f           ld   e,a
6970: 1c           inc  e
6971: 5f           ld   e,a
6972: 1c           inc  e
6973: 5f           ld   e,a
6974: 1c           inc  e
6975: 56           ld   d,(hl)
6976: 80           add  a,b
6977: 80           add  a,b
6978: 13           inc  de
6979: 80           add  a,b
697a: 80           add  a,b
697b: 59           ld   e,c
697c: 1c           inc  e
697d: 1c           inc  e
697e: 57           ld   d,a
697f: 80           add  a,b
6980: 00           nop
6981: 00           nop
6982: 80           add  a,b
6983: 80           add  a,b
6984: 13           inc  de
6985: 80           add  a,b
6986: 80           add  a,b
6987: 13           inc  de
6988: 80           add  a,b
6989: 80           add  a,b
698a: 80           add  a,b
698b: 13           inc  de
698c: 80           add  a,b
698d: 80           add  a,b
698e: 80           add  a,b
698f: 13           inc  de
6990: 80           add  a,b
6991: 13           inc  de
6992: 80           add  a,b
6993: 13           inc  de
6994: 80           add  a,b
6995: 80           add  a,b
6996: 80           add  a,b
6997: 80           add  a,b
6998: 13           inc  de
6999: 80           add  a,b
699a: 80           add  a,b
699b: 13           inc  de
699c: 80           add  a,b
699d: 80           add  a,b
699e: 13           inc  de
699f: 80           add  a,b
69a0: 00           nop
69a1: 00           nop
69a2: 80           add  a,b
69a3: 80           add  a,b
69a4: 13           inc  de
69a5: 80           add  a,b
69a6: 80           add  a,b
69a7: 13           inc  de
69a8: 80           add  a,b
69a9: 80           add  a,b
69aa: 80           add  a,b
69ab: 13           inc  de
69ac: 80           add  a,b
69ad: 80           add  a,b
69ae: 80           add  a,b
69af: 13           inc  de
69b0: 80           add  a,b
69b1: 13           inc  de
69b2: 80           add  a,b
69b3: 13           inc  de
69b4: 80           add  a,b
69b5: 80           add  a,b
69b6: 80           add  a,b
69b7: 80           add  a,b
69b8: 13           inc  de
69b9: 80           add  a,b
69ba: 80           add  a,b
69bb: 13           inc  de
69bc: 80           add  a,b
69bd: 80           add  a,b
69be: 13           inc  de
69bf: 80           add  a,b
69c0: 80           add  a,b
69c1: 00           nop
69c2: 1c           inc  e
69c3: 1c           inc  e
69c4: 57           ld   d,a
69c5: 80           add  a,b
69c6: 80           add  a,b
69c7: 6b           ld   l,e
69c8: 1c           inc  e
69c9: 1c           inc  e
69ca: 1c           inc  e
69cb: 5f           ld   e,a
69cc: 1c           inc  e
69cd: 5d           ld   e,l
69ce: 1c           inc  e
69cf: 57           ld   d,a
69d0: 80           add  a,b
69d1: 13           inc  de
69d2: 80           add  a,b
69d3: 5b           ld   e,e
69d4: 1c           inc  e
69d5: 5d           ld   e,l
69d6: 1c           inc  e
69d7: 5d           ld   e,l
69d8: 6e           ld   l,(hl)
69d9: 1c           inc  e
69da: 1c           inc  e
69db: 57           ld   d,a
69dc: 80           add  a,b
69dd: 80           add  a,b
69de: 5b           ld   e,e
69df: 1c           inc  e
69e0: 1c           inc  e
69e1: 0c           inc  c
69e2: 80           add  a,b
69e3: 80           add  a,b
69e4: 13           inc  de
69e5: 80           add  a,b
69e6: 80           add  a,b
69e7: 13           inc  de
69e8: 80           add  a,b
69e9: 80           add  a,b
69ea: 80           add  a,b
69eb: 13           inc  de
69ec: 80           add  a,b
69ed: 13           inc  de
69ee: 80           add  a,b
69ef: 13           inc  de
69f0: 80           add  a,b
69f1: 13           inc  de
69f2: 80           add  a,b
69f3: 13           inc  de
69f4: 80           add  a,b
69f5: 13           inc  de
69f6: 80           add  a,b
69f7: 13           inc  de
69f8: 80           add  a,b
69f9: 80           add  a,b
69fa: 80           add  a,b
69fb: 13           inc  de
69fc: 80           add  a,b
69fd: 80           add  a,b
69fe: 13           inc  de
69ff: 80           add  a,b
6a00: 80           add  a,b
6a01: 00           nop
6a02: 80           add  a,b
6a03: 80           add  a,b
6a04: 13           inc  de
6a05: 80           add  a,b
6a06: 80           add  a,b
6a07: 13           inc  de
6a08: 80           add  a,b
6a09: 80           add  a,b
6a0a: 80           add  a,b
6a0b: 5b           ld   e,e
6a0c: 1c           inc  e
6a0d: 5f           ld   e,a
6a0e: 1c           inc  e
6a0f: 57           ld   d,a
6a10: 80           add  a,b
6a11: 13           inc  de
6a12: 80           add  a,b
6a13: 5b           ld   e,e
6a14: 1c           inc  e
6a15: 57           ld   d,a
6a16: 80           add  a,b
6a17: 13           inc  de
6a18: 80           add  a,b
6a19: 80           add  a,b
6a1a: 80           add  a,b
6a1b: 13           inc  de
6a1c: 80           add  a,b
6a1d: 80           add  a,b
6a1e: 13           inc  de
6a1f: 80           add  a,b
6a20: 00           nop
6a21: 00           nop
6a22: 00           nop
6a23: 80           add  a,b
6a24: 13           inc  de
6a25: 80           add  a,b
6a26: 80           add  a,b
6a27: 5a           ld   e,d
6a28: 1c           inc  e
6a29: 55           ld   d,l
6a2a: 80           add  a,b
6a2b: 13           inc  de
6a2c: 80           add  a,b
6a2d: 13           inc  de
6a2e: 80           add  a,b
6a2f: 13           inc  de
6a30: c0           ret  nz
6a31: 13           inc  de
6a32: c0           ret  nz
6a33: 13           inc  de
6a34: 80           add  a,b
6a35: 13           inc  de
6a36: 80           add  a,b
6a37: 13           inc  de
6a38: 80           add  a,b
6a39: 59           ld   e,c
6a3a: 1c           inc  e
6a3b: 56           ld   d,(hl)
6a3c: 80           add  a,b
6a3d: 80           add  a,b
6a3e: 13           inc  de
6a3f: 80           add  a,b
6a40: 00           nop
6a41: 00           nop
6a42: 00           nop
6a43: 80           add  a,b
6a44: 13           inc  de
6a45: 80           add  a,b
6a46: 80           add  a,b
6a47: 80           add  a,b
6a48: 80           add  a,b
6a49: 13           inc  de
6a4a: 80           add  a,b
6a4b: 5a           ld   e,d
6a4c: 1c           inc  e
6a4d: 5e           ld   e,(hl)
6a4e: 1c           inc  e
6a4f: 56           ld   d,(hl)
6a50: c0           ret  nz
6a51: 13           inc  de
6a52: c0           ret  nz
6a53: 5a           ld   e,d
6a54: 1c           inc  e
6a55: 5e           ld   e,(hl)
6a56: 1c           inc  e
6a57: 56           ld   d,(hl)
6a58: 80           add  a,b
6a59: 13           inc  de
6a5a: 80           add  a,b
6a5b: 80           add  a,b
6a5c: 80           add  a,b
6a5d: 80           add  a,b
6a5e: 13           inc  de
6a5f: 80           add  a,b
6a60: 00           nop
6a61: 00           nop
6a62: 00           nop
6a63: 80           add  a,b
6a64: 13           inc  de
6a65: 80           add  a,b
6a66: 80           add  a,b
6a67: 80           add  a,b
6a68: 80           add  a,b
6a69: 13           inc  de
6a6a: 80           add  a,b
6a6b: 80           add  a,b
6a6c: 80           add  a,b
6a6d: 80           add  a,b
6a6e: c0           ret  nz
6a6f: c0           ret  nz
6a70: c0           ret  nz
6a71: 13           inc  de
6a72: c0           ret  nz
6a73: c0           ret  nz
6a74: c0           ret  nz
6a75: 80           add  a,b
6a76: 80           add  a,b
6a77: 80           add  a,b
6a78: 80           add  a,b
6a79: 13           inc  de
6a7a: 80           add  a,b
6a7b: 80           add  a,b
6a7c: 80           add  a,b
6a7d: 80           add  a,b
6a7e: 13           inc  de
6a7f: 80           add  a,b
6a80: 00           nop
6a81: 00           nop
6a82: 00           nop
6a83: 80           add  a,b
6a84: 5a           ld   e,d
6a85: 1c           inc  e
6a86: 1c           inc  e
6a87: 1c           inc  e
6a88: 1c           inc  e
6a89: 5e           ld   e,(hl)
6a8a: 1c           inc  e
6a8b: 1c           inc  e
6a8c: 1c           inc  e
6a8d: 1c           inc  e
6a8e: 1c           inc  e
6a8f: 1c           inc  e
6a90: 1c           inc  e
6a91: 5e           ld   e,(hl)
6a92: 1c           inc  e
6a93: 1c           inc  e
6a94: 1c           inc  e
6a95: 1c           inc  e
6a96: 1c           inc  e
6a97: 1c           inc  e
6a98: 1c           inc  e
6a99: 5e           ld   e,(hl)
6a9a: 1c           inc  e
6a9b: 1c           inc  e
6a9c: 1c           inc  e
6a9d: 1c           inc  e
6a9e: 56           ld   d,(hl)
6a9f: 80           add  a,b
6aa0: 00           nop
6aa1: 00           nop
6aa2: 00           nop
6aa3: 80           add  a,b
6aa4: 80           add  a,b
6aa5: 80           add  a,b
6aa6: 80           add  a,b
6aa7: 80           add  a,b
6aa8: 80           add  a,b
6aa9: 80           add  a,b
6aaa: 80           add  a,b
6aab: 80           add  a,b
6aac: 80           add  a,b
6aad: 80           add  a,b
6aae: 80           add  a,b
6aaf: 80           add  a,b
6ab0: 80           add  a,b
6ab1: 80           add  a,b
6ab2: 80           add  a,b
6ab3: 80           add  a,b
6ab4: 80           add  a,b
6ab5: 80           add  a,b
6ab6: 80           add  a,b
6ab7: 80           add  a,b
6ab8: 80           add  a,b
6ab9: 80           add  a,b
6aba: 80           add  a,b
6abb: 80           add  a,b
6abc: 80           add  a,b
6abd: 80           add  a,b
6abe: 80           add  a,b
6abf: 80           add  a,b
6ac0: 00           nop
6ac1: 00           nop
6ac2: 00           nop
6ac3: 00           nop
6ac4: 00           nop
6ac5: 00           nop
6ac6: 00           nop
6ac7: 00           nop
6ac8: 00           nop
6ac9: 00           nop
6aca: 00           nop
6acb: 00           nop
6acc: 00           nop
6acd: 00           nop
6ace: 00           nop
6acf: 00           nop
6ad0: 00           nop
6ad1: 00           nop
6ad2: 00           nop
6ad3: 00           nop
6ad4: 00           nop
6ad5: 00           nop
6ad6: 00           nop
6ad7: 00           nop
6ad8: 00           nop
6ad9: 00           nop
6ada: 00           nop
6adb: 00           nop
6adc: 00           nop
6add: 00           nop
6ade: 00           nop
6adf: 00           nop
6ae0: 00           nop
6ae1: 00           nop
6ae2: cd bd 0a     call $0ABD
6ae5: cd 4f 0b     call $0B4F
6ae8: 3e 10        ld   a,$10
6aea: d3 70        out  ($70),a
6aec: fd 21 00 c6  ld   iy,$C600
6af0: 21 54 62     ld   hl,$6254
6af3: 3e 13        ld   a,$13
6af5: d3 50        out  ($50),a
6af7: cd 84 0b     call $0B84
6afa: 21 a5 8a     ld   hl,$8AA5
6afd: 06 16        ld   b,$16
6aff: 36 00        ld   (hl),$00
6b01: 23           inc  hl
6b02: 10 fb        djnz $6AFF
6b04: 21 00 ca     ld   hl,$CA00
6b07: 22 0c 8b     ld   ($8B0C),hl
6b0a: 3e 00        ld   a,$00
6b0c: 32 ba 8a     ld   ($8ABA),a
6b0f: 3e 00        ld   a,$00
6b11: 32 b9 8a     ld   ($8AB9),a
6b14: 3a bb 8a     ld   a,($8ABB)
6b17: 3c           inc  a
6b18: 32 bb 8a     ld   ($8ABB),a
6b1b: e6 07        and  $07
6b1d: ca 14 5b     jp   z,$5B14
6b20: d3 50        out  ($50),a
6b22: cd 5f 5b     call $5B5F
6b25: 21 a5 8a     ld   hl,$8AA5
6b28: 3a b8 8a     ld   a,($8AB8)
6b2b: 5f           ld   e,a
6b2c: 16 00        ld   d,$00
6b2e: 19           add  hl,de
6b2f: 36 ff        ld   (hl),$FF
6b31: cd e0 5c     call $5CE0
6b34: cd ca 5c     call $5CCA
6b37: dd 2a 0c 8b  ld   ix,($8B0C)
6b3b: 11 00 02     ld   de,$0200
6b3e: dd 19        add  ix,de
6b40: dd 22 0c 8b  ld   ($8B0C),ix
6b44: 3a ba 8a     ld   a,($8ABA)
6b47: 3c           inc  a
6b48: 32 ba 8a     ld   ($8ABA),a
6b4b: fe 05        cp   $05
6b4d: c2 0f 5b     jp   nz,$5B0F
6b50: 3e f0        ld   a,$F0
6b52: cd 74 0b     call $0B74
6b55: cd bd 0a     call $0ABD
6b58: cd 4f 0b     call $0B4F
6b5b: cd d3 08     call $08D3
6b5e: c9           ret
6b5f: cd ca 5c     call $5CCA
6b62: 3e 00        ld   a,$00
6b64: 32 b9 8a     ld   ($8AB9),a
6b67: 3e 00        ld   a,$00
6b69: 32 b8 8a     ld   ($8AB8),a
6b6c: 3a b9 8a     ld   a,($8AB9)
6b6f: 6f           ld   l,a
6b70: 26 00        ld   h,$00
6b72: 29           add  hl,hl
6b73: 29           add  hl,hl
6b74: 29           add  hl,hl
6b75: 29           add  hl,hl
6b76: eb           ex   de,hl
6b77: dd 21 bc 8a  ld   ix,$8ABC
6b7b: dd 19        add  ix,de
6b7d: fd 21 af 8a  ld   iy,$8AAF
6b81: cd 52 5c     call $5C52
6b84: b7           or   a
6b85: c2 a4 5b     jp   nz,$5BA4
6b88: 06 09        ld   b,$09
6b8a: dd e5        push ix
6b8c: fd e5        push iy
6b8e: dd 7e 00     ld   a,(ix+$00)
6b91: fd 77 00     ld   (iy+$00),a
6b94: fd 23        inc  iy
6b96: dd 23        inc  ix
6b98: 10 f4        djnz $6B8E
6b9a: fd e1        pop  iy
6b9c: dd e1        pop  ix
6b9e: 3a b9 8a     ld   a,($8AB9)
6ba1: 32 b8 8a     ld   ($8AB8),a
6ba4: 3a b9 8a     ld   a,($8AB9)
6ba7: 3c           inc  a
6ba8: 32 b9 8a     ld   ($8AB9),a
6bab: fe 05        cp   $05
6bad: c2 6c 5b     jp   nz,$5B6C
6bb0: c9           ret
6bb1: cd d5 5c     call $5CD5
6bb4: 3e 00        ld   a,$00
6bb6: 32 b9 8a     ld   ($8AB9),a
6bb9: 3e 00        ld   a,$00
6bbb: 32 b8 8a     ld   ($8AB8),a
6bbe: 3a b9 8a     ld   a,($8AB9)
6bc1: 6f           ld   l,a
6bc2: 26 00        ld   h,$00
6bc4: 29           add  hl,hl
6bc5: 29           add  hl,hl
6bc6: 29           add  hl,hl
6bc7: 29           add  hl,hl
6bc8: eb           ex   de,hl
6bc9: dd 21 bc 8a  ld   ix,$8ABC
6bcd: dd 19        add  ix,de
6bcf: fd 21 af 8a  ld   iy,$8AAF
6bd3: fd e5        push iy
6bd5: dd e5        push ix
6bd7: fd e1        pop  iy
6bd9: dd e1        pop  ix
6bdb: cd 52 5c     call $5C52
6bde: fd e5        push iy
6be0: dd e5        push ix
6be2: fd e1        pop  iy
6be4: dd e1        pop  ix
6be6: b7           or   a
6be7: c2 06 5c     jp   nz,$5C06
6bea: 06 09        ld   b,$09
6bec: dd e5        push ix
6bee: fd e5        push iy
6bf0: dd 7e 00     ld   a,(ix+$00)
6bf3: fd 77 00     ld   (iy+$00),a
6bf6: fd 23        inc  iy
6bf8: dd 23        inc  ix
6bfa: 10 f4        djnz $6BF0
6bfc: fd e1        pop  iy
6bfe: dd e1        pop  ix
6c00: 3a b9 8a     ld   a,($8AB9)
6c03: 32 b8 8a     ld   ($8AB8),a
6c06: 3a b9 8a     ld   a,($8AB9)
6c09: 3c           inc  a
6c0a: 32 b9 8a     ld   ($8AB9),a
6c0d: fe 05        cp   $05
6c0f: c2 be 5b     jp   nz,$5BBE
6c12: c9           ret
6c13: 0e 05        ld   c,$05
6c15: 21 bc 8a     ld   hl,$8ABC
6c18: 11 3d 5c     ld   de,$5C3D
6c1b: e5           push hl
6c1c: d5           push de
6c1d: 11 4c 5c     ld   de,$5C4C
6c20: 06 06        ld   b,$06
6c22: 1a           ld   a,(de)
6c23: 77           ld   (hl),a
6c24: 23           inc  hl
6c25: 13           inc  de
6c26: 10 fa        djnz $6C22
6c28: d1           pop  de
6c29: 06 03        ld   b,$03
6c2b: 1a           ld   a,(de)
6c2c: 77           ld   (hl),a
6c2d: 23           inc  hl
6c2e: 13           inc  de
6c2f: 10 fa        djnz $6C2B
6c31: e1           pop  hl
6c32: d5           push de
6c33: 11 10 00     ld   de,$0010
6c36: 19           add  hl,de
6c37: d1           pop  de
6c38: 0d           dec  c
6c39: c2 1b 5c     jp   nz,$5C1B
6c3c: c9           ret
6c3d: 42           ld   b,d
6c3e: 44           ld   b,h
6c3f: 53           ld   d,e
6c40: 52           ld   d,d
6c41: 53           ld   d,e
6c42: 4d           ld   c,l
6c43: 42           ld   b,d
6c44: 44           ld   b,h
6c45: 53           ld   d,e
6c46: 44           ld   b,h
6c47: 4d           ld   c,l
6c48: 4c           ld   c,h
6c49: 50           ld   d,b
6c4a: 4c           ld   c,h
6c4b: 20 30        jr   nz,$6C7D
6c4d: 31 35 30     ld   sp,$3035
6c50: 30 30        jr   nc,$6C82
6c52: 21 a5 8a     ld   hl,$8AA5
6c55: 3a b9 8a     ld   a,($8AB9)
6c58: 5f           ld   e,a
6c59: 16 00        ld   d,$00
6c5b: 19           add  hl,de
6c5c: 7e           ld   a,(hl)
6c5d: b7           or   a
6c5e: c2 c7 5c     jp   nz,$5CC7
6c61: fd 7e 00     ld   a,(iy+$00)
6c64: dd 46 00     ld   b,(ix+$00)
6c67: 90           sub  b
6c68: ca 71 5c     jp   z,$5C71
6c6b: da c4 5c     jp   c,$5CC4
6c6e: c3 c7 5c     jp   $5CC7
6c71: fd 7e 01     ld   a,(iy+$01)
6c74: dd 46 01     ld   b,(ix+$01)
6c77: 90           sub  b
6c78: ca 81 5c     jp   z,$5C81
6c7b: da c4 5c     jp   c,$5CC4
6c7e: c3 c7 5c     jp   $5CC7
6c81: fd 7e 02     ld   a,(iy+$02)
6c84: dd 46 02     ld   b,(ix+$02)
6c87: 90           sub  b
6c88: ca 91 5c     jp   z,$5C91
6c8b: da c4 5c     jp   c,$5CC4
6c8e: c3 c7 5c     jp   $5CC7
6c91: fd 7e 03     ld   a,(iy+$03)
6c94: dd 46 03     ld   b,(ix+$03)
6c97: 90           sub  b
6c98: ca a1 5c     jp   z,$5CA1
6c9b: da c4 5c     jp   c,$5CC4
6c9e: c3 c7 5c     jp   $5CC7
6ca1: fd 7e 04     ld   a,(iy+$04)
6ca4: dd 46 04     ld   b,(ix+$04)
6ca7: 90           sub  b
6ca8: ca b1 5c     jp   z,$5CB1
6cab: da c4 5c     jp   c,$5CC4
6cae: c3 c7 5c     jp   $5CC7
6cb1: fd 7e 05     ld   a,(iy+$05)
6cb4: dd 46 05     ld   b,(ix+$05)
6cb7: 90           sub  b
6cb8: ca c1 5c     jp   z,$5CC1
6cbb: da c4 5c     jp   c,$5CC4
6cbe: c3 c7 5c     jp   $5CC7
6cc1: c3 c4 5c     jp   $5CC4
6cc4: 3e 00        ld   a,$00
6cc6: c9           ret
6cc7: 3e ff        ld   a,$FF
6cc9: c9           ret
6cca: 21 af 8a     ld   hl,$8AAF
6ccd: 06 09        ld   b,$09
6ccf: 36 00        ld   (hl),$00
6cd1: 23           inc  hl
6cd2: 10 fb        djnz $6CCF
6cd4: c9           ret
6cd5: 21 af 8a     ld   hl,$8AAF
6cd8: 06 09        ld   b,$09
6cda: 36 39        ld   (hl),$39
6cdc: 23           inc  hl
6cdd: 10 fb        djnz $6CDA
6cdf: c9           ret
6ce0: 21 0f 8b     ld   hl,$8B0F
6ce3: 06 1f        ld   b,$1F
6ce5: 36 20        ld   (hl),$20
6ce7: 23           inc  hl
6ce8: 10 fb        djnz $6CE5
6cea: 36 00        ld   (hl),$00
6cec: dd 21 0f 8b  ld   ix,$8B0F
6cf0: 11 07 00     ld   de,$0007
6cf3: dd 19        add  ix,de
6cf5: 21 b5 8a     ld   hl,$8AB5
6cf8: 06 03        ld   b,$03
6cfa: 7e           ld   a,(hl)
6cfb: fe 00        cp   $00
6cfd: c2 02 5d     jp   nz,$5D02
6d00: 3e 2d        ld   a,$2D
6d02: fe 40        cp   $40
6d04: c2 09 5d     jp   nz,$5D09
6d07: 3e 20        ld   a,$20
6d09: dd 77 00     ld   (ix+$00),a
6d0c: 23           inc  hl
6d0d: dd 23        inc  ix
6d0f: 10 e9        djnz $6CFA
6d11: 06 06        ld   b,$06
6d13: dd 21 0f 8b  ld   ix,$8B0F
6d17: 11 12 00     ld   de,$0012
6d1a: dd 19        add  ix,de
6d1c: 21 af 8a     ld   hl,$8AAF
6d1f: 7e           ld   a,(hl)
6d20: fe 30        cp   $30
6d22: ca 2e 5d     jp   z,$5D2E
6d25: 7e           ld   a,(hl)
6d26: fe 00        cp   $00
6d28: ca 36 5d     jp   z,$5D36
6d2b: c3 42 5d     jp   $5D42
6d2e: 23           inc  hl
6d2f: dd 23        inc  ix
6d31: 10 f2        djnz $6D25
6d33: c3 4d 5d     jp   $5D4D
6d36: dd 36 00 2d  ld   (ix+$00),$2D
6d3a: 23           inc  hl
6d3b: dd 23        inc  ix
6d3d: 10 e6        djnz $6D25
6d3f: c3 4d 5d     jp   $5D4D
6d42: dd 77 00     ld   (ix+$00),a
6d45: 23           inc  hl
6d46: dd 23        inc  ix
6d48: 10 db        djnz $6D25
6d4a: c3 4d 5d     jp   $5D4D
6d4d: fd 2a 0c 8b  ld   iy,($8B0C)
6d51: 21 0f 8b     ld   hl,$8B0F
6d54: cd 84 0b     call $0B84
6d57: c9           ret
6d58: cd 09 61     call $6109
6d5b: cd ca 5c     call $5CCA
6d5e: 3e 00        ld   a,$00
6d60: 32 b9 8a     ld   ($8AB9),a
6d63: 3e 00        ld   a,$00
6d65: 32 b8 8a     ld   ($8AB8),a
6d68: cd c2 60     call $60C2
6d6b: cd b1 5b     call $5BB1
6d6e: cd 09 61     call $6109
6d71: dd 2a 94 8a  ld   ix,($8A94)
6d75: fd 21 af 8a  ld   iy,$8AAF
6d79: cd 52 5c     call $5C52
6d7c: b7           or   a
6d7d: c2 e1 5e     jp   nz,$5EE1
6d80: cd bd 0a     call $0ABD
6d83: cd 18 35     call $3518
6d86: 21 40 40     ld   hl,$4040
6d89: 22 ff 83     ld   ($83FF),hl
6d8c: cd 14 30     call $3014
6d8f: d3 00        out  ($00),a
6d91: cd 18 35     call $3518
6d94: 21 c0 c0     ld   hl,$C0C0
6d97: 22 ff 83     ld   ($83FF),hl
6d9a: cd 14 30     call $3014
6d9d: d3 00        out  ($00),a
6d9f: cd 18 35     call $3518
6da2: 21 c0 40     ld   hl,$40C0
6da5: 22 ff 83     ld   ($83FF),hl
6da8: cd 14 30     call $3014
6dab: d3 00        out  ($00),a
6dad: cd 18 35     call $3518
6db0: 21 40 c0     ld   hl,$C040
6db3: 22 ff 83     ld   ($83FF),hl
6db6: cd 14 30     call $3014
6db9: d3 00        out  ($00),a
6dbb: cd 18 35     call $3518
6dbe: 21 80 80     ld   hl,$8080
6dc1: 22 ff 83     ld   ($83FF),hl
6dc4: cd 14 30     call $3014
6dc7: d3 00        out  ($00),a
6dc9: 3e 02        ld   a,$02
6dcb: 32 41 86     ld   ($8641),a
6dce: 3e 04        ld   a,$04
6dd0: 32 42 86     ld   ($8642),a
6dd3: fd 21 00 c8  ld   iy,$C800
6dd7: 21 27 5e     ld   hl,$5E27
6dda: 3e 13        ld   a,$13
6ddc: d3 50        out  ($50),a
6dde: cd f8 36     call $36F8
6de1: 3a b7 82     ld   a,($82B7)
6de4: cb 47        bit  0,a
6de6: c2 fa 5d     jp   nz,$5DFA
6de9: fd 21 00 d0  ld   iy,$D000
6ded: 21 0b 5e     ld   hl,$5E0B
6df0: 3e 27        ld   a,$27
6df2: d3 50        out  ($50),a
6df4: cd f8 36     call $36F8
6df7: c3 37 5e     jp   $5E37
6dfa: fd 21 00 d0  ld   iy,$D000
6dfe: 21 19 5e     ld   hl,$5E19
6e01: 3e 27        ld   a,$27
6e03: d3 50        out  ($50),a
6e05: cd f8 36     call $36F8
6e08: c3 37 5e     jp   $5E37
6e0b: 20 20        jr   nz,$6E2D
6e0d: 42           ld   b,d
6e0e: 59           ld   e,c
6e0f: 20 50        jr   nz,$6E61
6e11: 4c           ld   c,h
6e12: 41           ld   b,c
6e13: 59           ld   e,c
6e14: 45           ld   b,l
6e15: 52           ld   d,d
6e16: 20 31        jr   nz,$6E49
6e18: 00           nop
6e19: 20 20        jr   nz,$6E3B
6e1b: 42           ld   b,d
6e1c: 59           ld   e,c
6e1d: 20 50        jr   nz,$6E6F
6e1f: 4c           ld   c,h
6e20: 41           ld   b,c
6e21: 59           ld   e,c
6e22: 45           ld   b,l
6e23: 52           ld   d,d
6e24: 20 32        jr   nz,$6E58
6e26: 00           nop
6e27: 20 4e        jr   nz,$6E77
6e29: 45           ld   b,l
6e2a: 57           ld   d,a
6e2b: 20 48        jr   nz,$6E75
6e2d: 49           ld   c,c
6e2e: 47           ld   b,a
6e2f: 48           ld   c,b
6e30: 20 53        jr   nz,$6E85
6e32: 43           ld   b,e
6e33: 4f           ld   c,a
6e34: 52           ld   d,d
6e35: 45           ld   b,l
6e36: 00           nop
6e37: 3e 0c        ld   a,$0C
6e39: d3 33        out  ($33),a
6e3b: 06 14        ld   b,$14
6e3d: 3e 03        ld   a,$03
6e3f: d3 70        out  ($70),a
6e41: cd 4f 0b     call $0B4F
6e44: cd 4f 0b     call $0B4F
6e47: 3e 30        ld   a,$30
6e49: d3 70        out  ($70),a
6e4b: cd 4f 0b     call $0B4F
6e4e: cd 4f 0b     call $0B4F
6e51: cd 4f 0b     call $0B4F
6e54: 10 e7        djnz $6E3D
6e56: 3e 0d        ld   a,$0D
6e58: d3 33        out  ($33),a
6e5a: 3e 00        ld   a,$00
6e5c: d3 70        out  ($70),a
6e5e: cd 09 61     call $6109
6e61: 3e 00        ld   a,$00
6e63: 32 b9 8a     ld   ($8AB9),a
6e66: 3e 00        ld   a,$00
6e68: 32 b8 8a     ld   ($8AB8),a
6e6b: dd 21 af 8a  ld   ix,$8AAF
6e6f: fd 21 bc 8a  ld   iy,$8ABC
6e73: 3a b9 8a     ld   a,($8AB9)
6e76: 6f           ld   l,a
6e77: 26 00        ld   h,$00
6e79: 29           add  hl,hl
6e7a: 29           add  hl,hl
6e7b: 29           add  hl,hl
6e7c: 29           add  hl,hl
6e7d: eb           ex   de,hl
6e7e: fd 19        add  iy,de
6e80: cd 52 5c     call $5C52
6e83: b7           or   a
6e84: c2 a3 5e     jp   nz,$5EA3
6e87: 3a b9 8a     ld   a,($8AB9)
6e8a: 32 b8 8a     ld   ($8AB8),a
6e8d: 06 06        ld   b,$06
6e8f: fd e5        push iy
6e91: dd e5        push ix
6e93: fd 7e 00     ld   a,(iy+$00)
6e96: dd 77 00     ld   (ix+$00),a
6e99: dd 23        inc  ix
6e9b: fd 23        inc  iy
6e9d: 10 f4        djnz $6E93
6e9f: dd e1        pop  ix
6ea1: fd e1        pop  iy
6ea3: 3a b9 8a     ld   a,($8AB9)
6ea6: 3c           inc  a
6ea7: 32 b9 8a     ld   ($8AB9),a
6eaa: fe 05        cp   $05
6eac: c2 6b 5e     jp   nz,$5E6B
6eaf: 3a b8 8a     ld   a,($8AB8)
6eb2: 6f           ld   l,a
6eb3: 26 00        ld   h,$00
6eb5: 29           add  hl,hl
6eb6: 29           add  hl,hl
6eb7: 29           add  hl,hl
6eb8: 29           add  hl,hl
6eb9: eb           ex   de,hl
6eba: dd 21 bc 8a  ld   ix,$8ABC
6ebe: dd 19        add  ix,de
6ec0: dd 22 96 8a  ld   ($8A96),ix
6ec4: fd 2a 94 8a  ld   iy,($8A94)
6ec8: 06 06        ld   b,$06
6eca: fd e5        push iy
6ecc: dd e5        push ix
6ece: fd 7e 00     ld   a,(iy+$00)
6ed1: dd 77 00     ld   (ix+$00),a
6ed4: dd 23        inc  ix
6ed6: fd 23        inc  iy
6ed8: 10 f4        djnz $6ECE
6eda: dd e1        pop  ix
6edc: fd e1        pop  iy
6ede: c3 e2 5e     jp   $5EE2
6ee1: c9           ret
6ee2: 21 91 8a     ld   hl,$8A91
6ee5: 06 03        ld   b,$03
6ee7: 36 40        ld   (hl),$40
6ee9: 23           inc  hl
6eea: 10 fb        djnz $6EE7
6eec: 3e 00        ld   a,$00
6eee: 32 90 8a     ld   ($8A90),a
6ef1: 3e 00        ld   a,$00
6ef3: 32 b9 8a     ld   ($8AB9),a
6ef6: 3e 00        ld   a,$00
6ef8: 32 a4 8a     ld   ($8AA4),a
6efb: cd c2 60     call $60C2
6efe: cd bd 0a     call $0ABD
6f01: 21 00 c6     ld   hl,$C600
6f04: 22 99 8a     ld   ($8A99),hl
6f07: fd 21 00 c6  ld   iy,$C600
6f0b: 3e 13        ld   a,$13
6f0d: d3 50        out  ($50),a
6f0f: 21 19 61     ld   hl,$6119
6f12: cd 84 0b     call $0B84
6f15: 3e 26        ld   a,$26
6f17: d3 50        out  ($50),a
6f19: 21 38 61     ld   hl,$6138
6f1c: cd 84 0b     call $0B84
6f1f: 3e 01        ld   a,$01
6f21: d3 50        out  ($50),a
6f23: 21 57 61     ld   hl,$6157
6f26: cd 84 0b     call $0B84
6f29: 3e 27        ld   a,$27
6f2b: d3 50        out  ($50),a
6f2d: 21 8c 61     ld   hl,$618C
6f30: cd 84 0b     call $0B84
6f33: 3e 13        ld   a,$13
6f35: d3 50        out  ($50),a
6f37: 21 aa 61     ld   hl,$61AA
6f3a: cd 84 0b     call $0B84
6f3d: 3e 27        ld   a,$27
6f3f: d3 50        out  ($50),a
6f41: 21 e1 61     ld   hl,$61E1
6f44: cd 84 0b     call $0B84
6f47: 3e 24        ld   a,$24
6f49: d3 50        out  ($50),a
6f4b: 21 ff 61     ld   hl,$61FF
6f4e: cd 84 0b     call $0B84
6f51: 3e 12        ld   a,$12
6f53: d3 50        out  ($50),a
6f55: 3e 00        ld   a,$00
6f57: 32 a2 8a     ld   ($8AA2),a
6f5a: 3a 9b 8a     ld   a,($8A9B)
6f5d: 5f           ld   e,a
6f5e: 16 00        ld   d,$00
6f60: 21 9d 8a     ld   hl,$8A9D
6f63: cd 7e 0a     call $0A7E
6f66: 21 a1 8a     ld   hl,$8AA1
6f69: fd 21 68 c9  ld   iy,$C968
6f6d: cd 84 0b     call $0B84
6f70: cd 85 5f     call $5F85
6f73: cd 2e 60     call $602E
6f76: cd cd 60     call $60CD
6f79: cd 4f 0b     call $0B4F
6f7c: 3a 90 8a     ld   a,($8A90)
6f7f: b7           or   a
6f80: c2 eb 60     jp   nz,$60EB
6f83: 18 cc        jr   $6F51
6f85: 3a 9c 8a     ld   a,($8A9C)
6f88: e6 0f        and  $0F
6f8a: fe 0f        cp   $0F
6f8c: c0           ret  nz
6f8d: 3a 09 80     ld   a,($8009)
6f90: cb 77        bit  6,a
6f92: ca a3 5f     jp   z,$5FA3
6f95: 3a b7 82     ld   a,($82B7)
6f98: cb 47        bit  0,a
6f9a: ca a3 5f     jp   z,$5FA3
6f9d: 3a 0c 80     ld   a,($800C)
6fa0: c3 a6 5f     jp   $5FA6
6fa3: 3a 0b 80     ld   a,($800B)
6fa6: 2f           cpl
6fa7: cb 47        bit  0,a
6fa9: c2 c7 5f     jp   nz,$5FC7
6fac: cb 4f        bit  1,a
6fae: c2 dd 5f     jp   nz,$5FDD
6fb1: cb 5f        bit  3,a
6fb3: c2 f3 5f     jp   nz,$5FF3
6fb6: cb 57        bit  2,a
6fb8: c2 0c 60     jp   nz,$600C
6fbb: 3e 00        ld   a,$00
6fbd: 32 a4 8a     ld   ($8AA4),a
6fc0: c9           ret
6fc1: 3e ff        ld   a,$FF
6fc3: 32 90 8a     ld   ($8A90),a
6fc6: c9           ret
6fc7: 3a b9 8a     ld   a,($8AB9)
6fca: 5f           ld   e,a
6fcb: 16 00        ld   d,$00
6fcd: 21 91 8a     ld   hl,$8A91
6fd0: 19           add  hl,de
6fd1: 7e           ld   a,(hl)
6fd2: 3c           inc  a
6fd3: fe 5b        cp   $5B
6fd5: ca da 5f     jp   z,$5FDA
6fd8: 77           ld   (hl),a
6fd9: c9           ret
6fda: 36 40        ld   (hl),$40
6fdc: c9           ret
6fdd: 3a b9 8a     ld   a,($8AB9)
6fe0: 5f           ld   e,a
6fe1: 16 00        ld   d,$00
6fe3: 21 91 8a     ld   hl,$8A91
6fe6: 19           add  hl,de
6fe7: 7e           ld   a,(hl)
6fe8: 3d           dec  a
6fe9: fe 3f        cp   $3F
6feb: ca f0 5f     jp   z,$5FF0
6fee: 77           ld   (hl),a
6fef: c9           ret
6ff0: 36 5a        ld   (hl),$5A
6ff2: c9           ret
6ff3: 3a a4 8a     ld   a,($8AA4)
6ff6: b7           or   a
6ff7: c2 0b 60     jp   nz,$600B
6ffa: 3e ff        ld   a,$FF
6ffc: 32 a4 8a     ld   ($8AA4),a
6fff: 3a 55 aa     ld   a,($AA55)
7002: 00           nop
7003: ff           rst  $38
7004: 00           nop
7005: 00           nop
7006: 31 00 84     ld   sp,$8400
7009: 3e 00        ld   a,$00
700b: d3 10        out  ($10),a
700d: 3e 82        ld   a,$82
700f: d3 33        out  ($33),a
7011: 3e ff        ld   a,$FF
7013: d3 32        out  ($32),a
7015: 3e 02        ld   a,$02
7017: d3 30        out  ($30),a
7019: db 31        in   a,($31)
701b: d3 00        out  ($00),a
701d: cb 7f        bit  7,a
701f: ca 45 70     jp   z,$7045
7022: 1f           rra
7023: 1f           rra
7024: 1f           rra
7025: 1f           rra
7026: e6 07        and  $07
7028: 6f           ld   l,a
7029: 26 00        ld   h,$00
702b: 29           add  hl,hl
702c: 11 35 70     ld   de,$7035
702f: 19           add  hl,de
7030: 5e           ld   e,(hl)
7031: 23           inc  hl
7032: 56           ld   d,(hl)
7033: eb           ex   de,hl
7034: e9           jp   (hl)
7035: 4b           ld   c,e
7036: 70           ld   (hl),b
7037: ff           rst  $38
7038: 7b           ld   a,e
7039: 34           inc  (hl)
703a: 7c           ld   a,h
703b: 8f           adc  a,a
703c: 7c           ld   a,h
703d: d9           exx
703e: 7c           ld   a,h
703f: 4b           ld   c,e
7040: 7d           ld   a,l
7041: 93           sub  e
7042: 7d           ld   a,l
7043: 00           nop
7044: 70           ld   (hl),b
7045: c3 00 01     jp   $0100
7048: c3 06 70     jp   $7006
704b: 31 00 84     ld   sp,$8400
704e: cd a5 7b     call $7BA5
7051: cd 19 79     call $7919
7054: 21 00 00     ld   hl,$0000
7057: 22 17 80     ld   ($8017),hl
705a: 21 c6 71     ld   hl,$71C6
705d: fd 21 40 c1  ld   iy,$C140
7061: 3e 13        ld   a,$13
7063: d3 50        out  ($50),a
7065: cd 30 7b     call $7B30
7068: 21 aa 71     ld   hl,$71AA
706b: fd 21 60 c2  ld   iy,$C260
706f: 3e 26        ld   a,$26
7071: d3 50        out  ($50),a
7073: cd 30 7b     call $7B30
7076: cd 09 74     call $7409
7079: 3e 01        ld   a,$01
707b: 32 02 80     ld   ($8002),a
707e: 3e 00        ld   a,$00
7080: 32 05 80     ld   ($8005),a
7083: 21 00 00     ld   hl,$0000
7086: 22 00 80     ld   ($8000),hl
7089: 21 00 00     ld   hl,$0000
708c: 22 03 80     ld   ($8003),hl
708f: cd bd 70     call $70BD
7092: cd df 70     call $70DF
7095: 2a 00 80     ld   hl,($8000)
7098: 11 00 10     ld   de,$1000
709b: 19           add  hl,de
709c: 22 00 80     ld   ($8000),hl
709f: cd f2 71     call $71F2
70a2: 3a 05 80     ld   a,($8005)
70a5: 3c           inc  a
70a6: 32 05 80     ld   ($8005),a
70a9: fe 08        cp   $08
70ab: c2 89 70     jp   nz,$7089
70ae: d3 00        out  ($00),a
70b0: 2a 17 80     ld   hl,($8017)
70b3: 23           inc  hl
70b4: 22 17 80     ld   ($8017),hl
70b7: cd 78 71     call $7178
70ba: c3 76 70     jp   $7076
70bd: 2a 03 80     ld   hl,($8003)
70c0: dd 2a 00 80  ld   ix,($8000)
70c4: fd 21 00 00  ld   iy,$0000
70c8: dd 7e 00     ld   a,(ix+$00)
70cb: 5f           ld   e,a
70cc: 16 00        ld   d,$00
70ce: 19           add  hl,de
70cf: 22 03 80     ld   ($8003),hl
70d2: dd 23        inc  ix
70d4: fd 23        inc  iy
70d6: fd e5        push iy
70d8: d1           pop  de
70d9: cb 62        bit  4,d
70db: ca c8 70     jp   z,$70C8
70de: c9           ret
70df: 3a 05 80     ld   a,($8005)
70e2: 21 00 c4     ld   hl,$C400
70e5: 22 06 80     ld   ($8006),hl
70e8: e6 0f        and  $0F
70ea: 47           ld   b,a
70eb: b7           or   a
70ec: ca fd 70     jp   z,$70FD
70ef: 2a 06 80     ld   hl,($8006)
70f2: 11 60 01     ld   de,$0160
70f5: 19           add  hl,de
70f6: 22 06 80     ld   ($8006),hl
70f9: 05           dec  b
70fa: c2 ef 70     jp   nz,$70EF
70fd: 3a 02 80     ld   a,($8002)
7100: 3c           inc  a
7101: 32 02 80     ld   ($8002),a
7104: e6 07        and  $07
7106: ca fd 70     jp   z,$70FD
7109: d3 50        out  ($50),a
710b: 3a 05 80     ld   a,($8005)
710e: 87           add  a,a
710f: 5f           ld   e,a
7110: 16 00        ld   d,$00
7112: 21 08 80     ld   hl,$8008
7115: cd a8 78     call $78A8
7118: 21 0b 80     ld   hl,$800B
711b: fd 2a 06 80  ld   iy,($8006)
711f: 11 03 00     ld   de,$0003
7122: fd 19        add  iy,de
7124: 7e           ld   a,(hl)
7125: fe 30        cp   $30
7127: c2 2d 71     jp   nz,$712D
712a: 23           inc  hl
712b: fd 23        inc  iy
712d: cd 30 7b     call $7B30
7130: 3a 05 80     ld   a,($8005)
7133: 37           scf
7134: 3f           ccf
7135: 17           rla
7136: 5f           ld   e,a
7137: 16 00        ld   d,$00
7139: 21 da 71     ld   hl,$71DA
713c: 19           add  hl,de
713d: 5e           ld   e,(hl)
713e: 23           inc  hl
713f: 56           ld   d,(hl)
7140: 2a 03 80     ld   hl,($8003)
7143: 37           scf
7144: 3f           ccf
7145: ed 52        sbc  hl,de
7147: ca 6e 71     jp   z,$716E
714a: ed 5b 03 80  ld   de,($8003)
714e: 21 08 80     ld   hl,$8008
7151: cd e4 78     call $78E4
7154: 21 08 80     ld   hl,$8008
7157: 3e 3f        ld   a,$3F
7159: 32 0c 80     ld   ($800C),a
715c: 3e 00        ld   a,$00
715e: 32 0d 80     ld   ($800D),a
7161: fd 2a 06 80  ld   iy,($8006)
7165: 11 07 00     ld   de,$0007
7168: fd 19        add  iy,de
716a: cd 30 7b     call $7B30
716d: c9           ret
716e: 21 73 71     ld   hl,$7173
7171: 18 ee        jr   $7161
7173: 3e 4f        ld   a,$4F
7175: 4b           ld   c,e
7176: 3c           inc  a
7177: 00           nop
7178: f5           push af
7179: 3e 13        ld   a,$13
717b: d3 50        out  ($50),a
717d: f1           pop  af
717e: 21 d3 71     ld   hl,$71D3
7181: fd 21 92 d6  ld   iy,$D692
7185: cd 30 7b     call $7B30
7188: ed 5b 17 80  ld   de,($8017)
718c: 21 12 80     ld   hl,$8012
718f: cd e4 78     call $78E4
7192: 21 12 80     ld   hl,$8012
7195: 3e 30        ld   a,$30
7197: be           cp   (hl)
7198: c2 a6 71     jp   nz,$71A6
719b: 23           inc  hl
719c: be           cp   (hl)
719d: c2 a6 71     jp   nz,$71A6
71a0: 23           inc  hl
71a1: be           cp   (hl)
71a2: c2 a6 71     jp   nz,$71A6
71a5: 23           inc  hl
71a6: cd 30 7b     call $7B30
71a9: c9           ret
71aa: 20 20        jr   nz,$71CC
71ac: 20 3c        jr   nz,$71EA
71ae: 43           ld   b,e
71af: 48           ld   c,b
71b0: 45           ld   b,l
71b1: 43           ld   b,e
71b2: 4b           ld   c,e
71b3: 53           ld   d,e
71b4: 55           ld   d,l
71b5: 4d           ld   c,l
71b6: 53           ld   d,e
71b7: 3e 20        ld   a,$20
71b9: 20 20        jr   nz,$71DB
71bb: 3c           inc  a
71bc: 43           ld   b,e
71bd: 4f           ld   c,a
71be: 4e           ld   c,(hl)
71bf: 54           ld   d,h
71c0: 52           ld   d,d
71c1: 4f           ld   c,a
71c2: 4c           ld   c,h
71c3: 53           ld   d,e
71c4: 3e 00        ld   a,$00
71c6: 20 20        jr   nz,$71E8
71c8: 20 20        jr   nz,$71EA
71ca: 30 31        jr   nc,$71FD
71cc: 2f           cpl
71cd: 31 30 2f     ld   sp,$2F30
71d0: 38 32        jr   c,$7204
71d2: 00           nop
71d3: 50           ld   d,b
71d4: 41           ld   b,c
71d5: 53           ld   d,e
71d6: 53           ld   d,e
71d7: 23           inc  hl
71d8: 20 00        jr   nz,$71DA
71da: 0a           ld   a,(bc)
71db: 8a           adc  a,d
71dc: 62           ld   h,d
71dd: 26 62        ld   h,$62
71df: c1           pop  bc
71e0: b4           or   h
71e1: 0c           inc  c
71e2: d7           rst  $10
71e3: c7           rst  $00
71e4: 7f           ld   a,a
71e5: 85           add  a,l
71e6: 6b           ld   l,e
71e7: 60           ld   h,b
71e8: 4b           ld   c,e
71e9: ae           xor  (hl)
71ea: 06 ff        ld   b,$FF
71ec: ff           rst  $38
71ed: ff           rst  $38
71ee: 00           nop
71ef: 00           nop
71f0: 00           nop
71f1: 00           nop
71f2: cd 7e 73     call $737E
71f5: 21 b5 73     ld   hl,$73B5
71f8: fd 21 10 c5  ld   iy,$C510
71fc: f5           push af
71fd: 3e 26        ld   a,$26
71ff: d3 50        out  ($50),a
7201: f1           pop  af
7202: cd 30 7b     call $7B30
7205: 21 50 c6     ld   hl,$C650
7208: 22 19 80     ld   ($8019),hl
720b: 3a 1e 80     ld   a,($801E)
720e: 32 1b 80     ld   ($801B),a
7211: cd 37 72     call $7237
7214: 21 c1 73     ld   hl,$73C1
7217: fd 21 50 cb  ld   iy,$CB50
721b: f5           push af
721c: 3e 26        ld   a,$26
721e: d3 50        out  ($50),a
7220: f1           pop  af
7221: cd 30 7b     call $7B30
7224: 21 90 cc     ld   hl,$CC90
7227: 22 19 80     ld   ($8019),hl
722a: 3a 1f 80     ld   a,($801F)
722d: 32 1b 80     ld   ($801B),a
7230: cd 37 72     call $7237
7233: cd cd 73     call $73CD
7236: c9           ret
7237: f5           push af
7238: 3e 27        ld   a,$27
723a: d3 50        out  ($50),a
723c: f1           pop  af
723d: 3a 1b 80     ld   a,($801B)
7240: cb 7f        bit  7,a
7242: c2 56 72     jp   nz,$7256
7245: fd 2a 19 80  ld   iy,($8019)
7249: 11 40 01     ld   de,$0140
724c: fd 19        add  iy,de
724e: 21 b3 73     ld   hl,$73B3
7251: cd 30 7b     call $7B30
7254: 18 0f        jr   $7265
7256: fd 2a 19 80  ld   iy,($8019)
725a: 11 40 01     ld   de,$0140
725d: fd 19        add  iy,de
725f: 21 b1 73     ld   hl,$73B1
7262: cd 30 7b     call $7B30
7265: 3a 1b 80     ld   a,($801B)
7268: cb 77        bit  6,a
726a: c2 7e 72     jp   nz,$727E
726d: fd 2a 19 80  ld   iy,($8019)
7271: 11 43 01     ld   de,$0143
7274: fd 19        add  iy,de
7276: 21 b3 73     ld   hl,$73B3
7279: cd 30 7b     call $7B30
727c: 18 0f        jr   $728D
727e: fd 2a 19 80  ld   iy,($8019)
7282: 11 43 01     ld   de,$0143
7285: fd 19        add  iy,de
7287: 21 b1 73     ld   hl,$73B1
728a: cd 30 7b     call $7B30
728d: 3a 1b 80     ld   a,($801B)
7290: cb 57        bit  2,a
7292: c2 a6 72     jp   nz,$72A6
7295: fd 2a 19 80  ld   iy,($8019)
7299: 11 46 01     ld   de,$0146
729c: fd 19        add  iy,de
729e: 21 b3 73     ld   hl,$73B3
72a1: cd 30 7b     call $7B30
72a4: 18 0f        jr   $72B5
72a6: fd 2a 19 80  ld   iy,($8019)
72aa: 11 46 01     ld   de,$0146
72ad: fd 19        add  iy,de
72af: 21 b1 73     ld   hl,$73B1
72b2: cd 30 7b     call $7B30
72b5: 3a 1b 80     ld   a,($801B)
72b8: cb 5f        bit  3,a
72ba: c2 ce 72     jp   nz,$72CE
72bd: fd 2a 19 80  ld   iy,($8019)
72c1: 11 48 01     ld   de,$0148
72c4: fd 19        add  iy,de
72c6: 21 b3 73     ld   hl,$73B3
72c9: cd 30 7b     call $7B30
72cc: 18 0f        jr   $72DD
72ce: fd 2a 19 80  ld   iy,($8019)
72d2: 11 48 01     ld   de,$0148
72d5: fd 19        add  iy,de
72d7: 21 b1 73     ld   hl,$73B1
72da: cd 30 7b     call $7B30
72dd: 3a 1b 80     ld   a,($801B)
72e0: cb 47        bit  0,a
72e2: c2 f6 72     jp   nz,$72F6
72e5: fd 2a 19 80  ld   iy,($8019)
72e9: 11 87 02     ld   de,$0287
72ec: fd 19        add  iy,de
72ee: 21 b3 73     ld   hl,$73B3
72f1: cd 30 7b     call $7B30
72f4: 18 0f        jr   $7305
72f6: fd 2a 19 80  ld   iy,($8019)
72fa: 11 87 02     ld   de,$0287
72fd: fd 19        add  iy,de
72ff: 21 b1 73     ld   hl,$73B1
7302: cd 30 7b     call $7B30
7305: 3a 1b 80     ld   a,($801B)
7308: cb 4f        bit  1,a
730a: c2 1e 73     jp   nz,$731E
730d: fd 2a 19 80  ld   iy,($8019)
7311: 11 07 00     ld   de,$0007
7314: fd 19        add  iy,de
7316: 21 b3 73     ld   hl,$73B3
7319: cd 30 7b     call $7B30
731c: 18 0f        jr   $732D
731e: fd 2a 19 80  ld   iy,($8019)
7322: 11 07 00     ld   de,$0007
7325: fd 19        add  iy,de
7327: 21 b1 73     ld   hl,$73B1
732a: cd 30 7b     call $7B30
732d: 3a 1b 80     ld   a,($801B)
7330: cb 67        bit  4,a
7332: c2 46 73     jp   nz,$7346
7335: fd 2a 19 80  ld   iy,($8019)
7339: 11 4b 01     ld   de,$014B
733c: fd 19        add  iy,de
733e: 21 b3 73     ld   hl,$73B3
7341: cd 30 7b     call $7B30
7344: 18 0f        jr   $7355
7346: fd 2a 19 80  ld   iy,($8019)
734a: 11 4b 01     ld   de,$014B
734d: fd 19        add  iy,de
734f: 21 b1 73     ld   hl,$73B1
7352: cd 30 7b     call $7B30
7355: 3a 1b 80     ld   a,($801B)
7358: cb 6f        bit  5,a
735a: c2 6e 73     jp   nz,$736E
735d: fd 2a 19 80  ld   iy,($8019)
7361: 11 4d 01     ld   de,$014D
7364: fd 19        add  iy,de
7366: 21 b3 73     ld   hl,$73B3
7369: cd 30 7b     call $7B30
736c: 18 0f        jr   $737D
736e: fd 2a 19 80  ld   iy,($8019)
7372: 11 4d 01     ld   de,$014D
7375: fd 19        add  iy,de
7377: 21 b1 73     ld   hl,$73B1
737a: cd 30 7b     call $7B30
737d: c9           ret
737e: 3e 00        ld   a,$00
7380: d3 10        out  ($10),a
7382: 3e 82        ld   a,$82
7384: d3 33        out  ($33),a
7386: 3e ff        ld   a,$FF
7388: d3 32        out  ($32),a
738a: 3e 01        ld   a,$01
738c: d3 30        out  ($30),a
738e: db 31        in   a,($31)
7390: 32 1c 80     ld   ($801C),a
7393: 3e 02        ld   a,$02
7395: d3 30        out  ($30),a
7397: db 31        in   a,($31)
7399: 32 1d 80     ld   ($801D),a
739c: 3e 04        ld   a,$04
739e: d3 30        out  ($30),a
73a0: db 31        in   a,($31)
73a2: 32 1e 80     ld   ($801E),a
73a5: 3e 08        ld   a,$08
73a7: d3 30        out  ($30),a
73a9: db 31        in   a,($31)
73ab: 32 1f 80     ld   ($801F),a
73ae: d3 00        out  ($00),a
73b0: c9           ret
73b1: 2e 00        ld   l,$00
73b3: 2a 00 20     ld   hl,($2000)
73b6: 3c           inc  a
73b7: 50           ld   d,b
73b8: 4c           ld   c,h
73b9: 41           ld   b,c
73ba: 59           ld   e,c
73bb: 45           ld   b,l
73bc: 52           ld   d,d
73bd: 20 31        jr   nz,$73F0
73bf: 3e 00        ld   a,$00
73c1: 20 3c        jr   nz,$73FF
73c3: 50           ld   d,b
73c4: 4c           ld   c,h
73c5: 41           ld   b,c
73c6: 59           ld   e,c
73c7: 45           ld   b,l
73c8: 52           ld   d,d
73c9: 20 32        jr   nz,$73FD
73cb: 3e 00        ld   a,$00
73cd: fd 21 8d d6  ld   iy,$D68D
73d1: 06 02        ld   b,$02
73d3: 21 1c 80     ld   hl,$801C
73d6: 7e           ld   a,(hl)
73d7: d3 00        out  ($00),a
73d9: cd e4 73     call $73E4
73dc: fd 23        inc  iy
73de: fd 23        inc  iy
73e0: 23           inc  hl
73e1: 10 f3        djnz $73D6
73e3: c9           ret
73e4: fd e5        push iy
73e6: c5           push bc
73e7: 06 08        ld   b,$08
73e9: d3 00        out  ($00),a
73eb: 17           rla
73ec: da 00 74     jp   c,$7400
73ef: fd 36 00 81  ld   (iy+$00),$81
73f3: d3 00        out  ($00),a
73f5: 11 00 ff     ld   de,$FF00
73f8: fd 19        add  iy,de
73fa: 10 ed        djnz $73E9
73fc: c1           pop  bc
73fd: fd e1        pop  iy
73ff: c9           ret
7400: d3 00        out  ($00),a
7402: fd 36 00 ff  ld   (iy+$00),$FF
7406: c3 f3 73     jp   $73F3
7409: cd f2 71     call $71F2
740c: 01 00 0c     ld   bc,$0C00
740f: 21 00 80     ld   hl,$8000
7412: cd 6b 78     call $786B
7415: c4 1f 78     call nz,$781F
7418: cd f2 71     call $71F2
741b: 3e 00        ld   a,$00
741d: 32 21 80     ld   ($8021),a
7420: 3a 21 80     ld   a,($8021)
7423: 32 c0 e0     ld   ($E0C0),a
7426: 01 40 00     ld   bc,$0040
7429: 21 80 e0     ld   hl,$E080
742c: cd 6b 78     call $786B
742f: c4 d4 77     call nz,$77D4
7432: 3a 21 80     ld   a,($8021)
7435: 3c           inc  a
7436: 32 21 80     ld   ($8021),a
7439: fe 10        cp   $10
743b: c2 20 74     jp   nz,$7420
743e: ed 5f        ld   a,r
7440: 32 22 80     ld   ($8022),a
7443: 32 23 80     ld   ($8023),a
7446: 3e ca        ld   a,$CA
7448: 32 08 e0     ld   ($E008),a
744b: 21 00 00     ld   hl,$0000
744e: 01 00 08     ld   bc,$0800
7451: 22 00 e0     ld   ($E000),hl
7454: 3a 23 80     ld   a,($8023)
7457: 32 06 e0     ld   ($E006),a
745a: 3a 23 80     ld   a,($8023)
745d: 3c           inc  a
745e: 32 23 80     ld   ($8023),a
7461: 23           inc  hl
7462: 0b           dec  bc
7463: 78           ld   a,b
7464: b1           or   c
7465: c2 51 74     jp   nz,$7451
7468: cd f2 71     call $71F2
746b: 3a 22 80     ld   a,($8022)
746e: 32 23 80     ld   ($8023),a
7471: 21 00 00     ld   hl,$0000
7474: 01 00 04     ld   bc,$0400
7477: 22 00 e0     ld   ($E000),hl
747a: 3a 06 e0     ld   a,($E006)
747d: 57           ld   d,a
747e: 3a 23 80     ld   a,($8023)
7481: 92           sub  d
7482: c2 a4 74     jp   nz,$74A4
7485: 3a 23 80     ld   a,($8023)
7488: 3c           inc  a
7489: 32 23 80     ld   ($8023),a
748c: 23           inc  hl
748d: 0b           dec  bc
748e: 78           ld   a,b
748f: b1           or   c
7490: c2 77 74     jp   nz,$7477
7493: c3 a7 74     jp   $74A7
7496: 21 00 c0     ld   hl,$C000
7499: 01 00 20     ld   bc,$2000
749c: cd 6b 78     call $786B
749f: 3e 00        ld   a,$00
74a1: d3 10        out  ($10),a
74a3: c9           ret
74a4: cd ed 77     call $77ED
74a7: 3e ca        ld   a,$CA
74a9: 32 08 e0     ld   ($E008),a
74ac: 21 00 00     ld   hl,$0000
74af: 22 02 e0     ld   ($E002),hl
74b2: 21 00 c0     ld   hl,$C000
74b5: cd 81 75     call $7581
74b8: c2 8c 75     jp   nz,$758C
74bb: 21 08 00     ld   hl,$0008
74be: 22 02 e0     ld   ($E002),hl
74c1: 21 01 c0     ld   hl,$C001
74c4: cd 81 75     call $7581
74c7: c2 8c 75     jp   nz,$758C
74ca: 21 10 00     ld   hl,$0010
74cd: 22 02 e0     ld   ($E002),hl
74d0: 21 02 c0     ld   hl,$C002
74d3: cd 81 75     call $7581
74d6: c2 8c 75     jp   nz,$758C
74d9: 21 20 00     ld   hl,$0020
74dc: 22 02 e0     ld   ($E002),hl
74df: 21 04 c0     ld   hl,$C004
74e2: cd 81 75     call $7581
74e5: c2 8c 75     jp   nz,$758C
74e8: 21 40 00     ld   hl,$0040
74eb: 22 02 e0     ld   ($E002),hl
74ee: 21 08 c0     ld   hl,$C008
74f1: cd 81 75     call $7581
74f4: c2 8c 75     jp   nz,$758C
74f7: 21 80 00     ld   hl,$0080
74fa: 22 02 e0     ld   ($E002),hl
74fd: 21 10 c0     ld   hl,$C010
7500: cd 81 75     call $7581
7503: c2 8c 75     jp   nz,$758C
7506: 21 00 01     ld   hl,$0100
7509: 22 02 e0     ld   ($E002),hl
750c: 21 20 c0     ld   hl,$C020
750f: cd 81 75     call $7581
7512: c2 8c 75     jp   nz,$758C
7515: 21 00 02     ld   hl,$0200
7518: 22 02 e0     ld   ($E002),hl
751b: 21 40 c0     ld   hl,$C040
751e: cd 81 75     call $7581
7521: c2 8c 75     jp   nz,$758C
7524: 21 00 04     ld   hl,$0400
7527: 22 02 e0     ld   ($E002),hl
752a: 21 80 c0     ld   hl,$C080
752d: cd 81 75     call $7581
7530: c2 8c 75     jp   nz,$758C
7533: 21 00 08     ld   hl,$0800
7536: 22 02 e0     ld   ($E002),hl
7539: 21 00 c1     ld   hl,$C100
753c: cd 81 75     call $7581
753f: c2 8c 75     jp   nz,$758C
7542: 21 00 10     ld   hl,$1000
7545: 22 02 e0     ld   ($E002),hl
7548: 21 00 c2     ld   hl,$C200
754b: cd 81 75     call $7581
754e: c2 8c 75     jp   nz,$758C
7551: 21 00 20     ld   hl,$2000
7554: 22 02 e0     ld   ($E002),hl
7557: 21 00 c4     ld   hl,$C400
755a: cd 81 75     call $7581
755d: c2 8c 75     jp   nz,$758C
7560: 21 00 40     ld   hl,$4000
7563: 22 02 e0     ld   ($E002),hl
7566: 21 00 c8     ld   hl,$C800
7569: cd 81 75     call $7581
756c: c2 8c 75     jp   nz,$758C
756f: 21 00 80     ld   hl,$8000
7572: 22 02 e0     ld   ($E002),hl
7575: 21 00 d0     ld   hl,$D000
7578: cd 81 75     call $7581
757b: c2 8c 75     jp   nz,$758C
757e: c3 8f 75     jp   $758F
7581: ed 5b 02 e0  ld   de,($E002)
7585: 37           scf
7586: 3f           ccf
7587: ed 52        sbc  hl,de
7589: 7c           ld   a,h
758a: b5           or   l
758b: c9           ret
758c: cd 06 78     call $7806
758f: 21 00 00     ld   hl,$0000
7592: 22 2e 80     ld   ($802E),hl
7595: 21 00 00     ld   hl,$0000
7598: 22 30 80     ld   ($8030),hl
759b: dd 21 00 20  ld   ix,$2000
759f: 3e 08        ld   a,$08
75a1: 32 2c 80     ld   ($802C),a
75a4: 16 00        ld   d,$00
75a6: 01 00 02     ld   bc,$0200
75a9: dd 22 00 e0  ld   ($E000),ix
75ad: 2a 2e 80     ld   hl,($802E)
75b0: 3a 06 e0     ld   a,($E006)
75b3: 5f           ld   e,a
75b4: 19           add  hl,de
75b5: 22 2e 80     ld   ($802E),hl
75b8: dd 23        inc  ix
75ba: dd 22 00 e0  ld   ($E000),ix
75be: 2a 30 80     ld   hl,($8030)
75c1: 3a 06 e0     ld   a,($E006)
75c4: 5f           ld   e,a
75c5: 19           add  hl,de
75c6: 22 30 80     ld   ($8030),hl
75c9: dd 23        inc  ix
75cb: d3 00        out  ($00),a
75cd: 0b           dec  bc
75ce: 78           ld   a,b
75cf: b1           or   c
75d0: c2 a9 75     jp   nz,$75A9
75d3: dd e5        push ix
75d5: cd f2 71     call $71F2
75d8: dd e1        pop  ix
75da: 3a 2c 80     ld   a,($802C)
75dd: 3d           dec  a
75de: 32 2c 80     ld   ($802C),a
75e1: c2 a4 75     jp   nz,$75A4
75e4: cd f3 75     call $75F3
75e7: cd 25 76     call $7625
75ea: cd 66 76     call $7666
75ed: cd 10 77     call $7710
75f0: c3 4b 77     jp   $774B
75f3: 21 11 76     ld   hl,$7611
75f6: fd 21 00 d4  ld   iy,$D400
75fa: cd 9f 78     call $789F
75fd: ed 5b 2e 80  ld   de,($802E)
7601: 21 a7 dd     ld   hl,$DDA7
7604: 37           scf
7605: 3f           ccf
7606: ed 52        sbc  hl,de
7608: 7c           ld   a,h
7609: b5           or   l
760a: ca 19 76     jp   z,$7619
760d: cd 4b 76     call $764B
7610: c9           ret
7611: 52           ld   d,d
7612: 4f           ld   c,a
7613: 4d           ld   c,l
7614: 20 46        jr   nz,$765C
7616: 34           inc  (hl)
7617: 3d           dec  a
7618: 00           nop
7619: 21 20 76     ld   hl,$7620
761c: cd 30 7b     call $7B30
761f: c9           ret
7620: 3c           inc  a
7621: 4f           ld   c,a
7622: 4b           ld   c,e
7623: 3e 00        ld   a,$00
7625: 21 43 76     ld   hl,$7643
7628: fd 21 40 d5  ld   iy,$D540
762c: cd 9f 78     call $789F
762f: ed 5b 30 80  ld   de,($8030)
7633: 21 9a d7     ld   hl,$D79A
7636: 37           scf
7637: 3f           ccf
7638: ed 52        sbc  hl,de
763a: 7c           ld   a,h
763b: b5           or   l
763c: ca 19 76     jp   z,$7619
763f: cd 4b 76     call $764B
7642: c9           ret
7643: 52           ld   d,d
7644: 4f           ld   c,a
7645: 4d           ld   c,l
7646: 20 44        jr   nz,$768C
7648: 34           inc  (hl)
7649: 3d           dec  a
764a: 00           nop
764b: 21 24 80     ld   hl,$8024
764e: cd e4 78     call $78E4
7651: 21 24 80     ld   hl,$8024
7654: f5           push af
7655: 3e 27        ld   a,$27
7657: d3 50        out  ($50),a
7659: f1           pop  af
765a: cd 30 7b     call $7B30
765d: 21 64 76     ld   hl,$7664
7660: cd 30 7b     call $7B30
7663: c9           ret
7664: 3f           ccf
7665: 00           nop
7666: 3e ca        ld   a,$CA
7668: 32 08 e0     ld   ($E008),a
766b: 21 00 00     ld   hl,$0000
766e: 22 00 e0     ld   ($E000),hl
7671: 21 06 e0     ld   hl,$E006
7674: 36 00        ld   (hl),$00
7676: 36 80        ld   (hl),$80
7678: 36 00        ld   (hl),$00
767a: 36 80        ld   (hl),$80
767c: 36 00        ld   (hl),$00
767e: 36 80        ld   (hl),$80
7680: 3e 00        ld   a,$00
7682: 32 08 e0     ld   ($E008),a
7685: 21 00 00     ld   hl,$0000
7688: 22 32 80     ld   ($8032),hl
768b: 06 08        ld   b,$08
768d: 11 00 77     ld   de,$7700
7690: 21 00 00     ld   hl,$0000
7693: 22 00 e0     ld   ($E000),hl
7696: 2a 32 80     ld   hl,($8032)
7699: 22 02 e0     ld   ($E002),hl
769c: 3a 07 e0     ld   a,($E007)
769f: 4f           ld   c,a
76a0: 1a           ld   a,(de)
76a1: b9           cp   c
76a2: c2 b2 76     jp   nz,$76B2
76a5: 13           inc  de
76a6: 2a 32 80     ld   hl,($8032)
76a9: 23           inc  hl
76aa: 22 32 80     ld   ($8032),hl
76ad: 10 e1        djnz $7690
76af: c3 b5 76     jp   $76B5
76b2: c3 eb 76     jp   $76EB
76b5: 3e cb        ld   a,$CB
76b7: 32 08 e0     ld   ($E008),a
76ba: 21 00 00     ld   hl,$0000
76bd: 22 32 80     ld   ($8032),hl
76c0: 06 08        ld   b,$08
76c2: 11 08 77     ld   de,$7708
76c5: 21 00 00     ld   hl,$0000
76c8: 22 00 e0     ld   ($E000),hl
76cb: 2a 32 80     ld   hl,($8032)
76ce: 22 02 e0     ld   ($E002),hl
76d1: 3a 07 e0     ld   a,($E007)
76d4: 4f           ld   c,a
76d5: 1a           ld   a,(de)
76d6: b9           cp   c
76d7: c2 e7 76     jp   nz,$76E7
76da: 13           inc  de
76db: 2a 32 80     ld   hl,($8032)
76de: 23           inc  hl
76df: 22 32 80     ld   ($8032),hl
76e2: 10 e1        djnz $76C5
76e4: c3 ea 76     jp   $76EA
76e7: c3 eb 76     jp   $76EB
76ea: c9           ret
76eb: 21 f6 76     ld   hl,$76F6
76ee: fd 21 80 d6  ld   iy,$D680
76f2: cd 9f 78     call $789F
76f5: c9           ret
76f6: 20 42        jr   nz,$773A
76f8: 41           ld   b,c
76f9: 52           ld   d,d
76fa: 4c           ld   c,h
76fb: 20 45        jr   nz,$7742
76fd: 52           ld   d,d
76fe: 52           ld   d,d
76ff: 00           nop
7700: 80           add  a,b
7701: 40           ld   b,b
7702: 20 10        jr   nz,$7714
7704: 08           ex   af,af'
7705: 04           inc  b
7706: 02           ld   (bc),a
7707: 01 01 02     ld   bc,$0201
770a: 04           inc  b
770b: 08           ex   af,af'
770c: 10 20        djnz $772E
770e: 40           ld   b,b
770f: 80           add  a,b
7710: 21 10 e0     ld   hl,$E010
7713: 06 04        ld   b,$04
7715: 11 47 77     ld   de,$7747
7718: 1a           ld   a,(de)
7719: be           cp   (hl)
771a: c2 32 77     jp   nz,$7732
771d: 23           inc  hl
771e: 13           inc  de
771f: 10 f7        djnz $7718
7721: 3a 16 e0     ld   a,($E016)
7724: fe 1a        cp   $1A
7726: c2 32 77     jp   nz,$7732
7729: 3a 2d e0     ld   a,($E02D)
772c: fe 12        cp   $12
772e: c2 32 77     jp   nz,$7732
7731: c9           ret
7732: 21 3d 77     ld   hl,$773D
7735: fd 21 c0 d7  ld   iy,$D7C0
7739: cd 9f 78     call $789F
773c: c9           ret
773d: 20 3f        jr   nz,$777E
773f: 52           ld   d,d
7740: 4f           ld   c,a
7741: 4d           ld   c,l
7742: 3f           ccf
7743: 20 43        jr   nz,$7788
7745: 38 00        jr   c,$7747
7747: 21 13 e0     ld   hl,$E013
774a: 11 cd f2     ld   de,$F2CD
774d: 71           ld   (hl),c
774e: 3e 00        ld   a,$00
7750: d3 10        out  ($10),a
7752: 3e 01        ld   a,$01
7754: d3 50        out  ($50),a
7756: cd 96 74     call $7496
7759: c4 39 78     call nz,$7839
775c: cd f2 71     call $71F2
775f: 3e 00        ld   a,$00
7761: d3 10        out  ($10),a
7763: 3e 12        ld   a,$12
7765: d3 50        out  ($50),a
7767: cd 96 74     call $7496
776a: c4 39 78     call nz,$7839
776d: cd f2 71     call $71F2
7770: 3e 00        ld   a,$00
7772: d3 10        out  ($10),a
7774: 3e 24        ld   a,$24
7776: d3 50        out  ($50),a
7778: cd 96 74     call $7496
777b: c4 39 78     call nz,$7839
777e: cd f2 71     call $71F2
7781: 3e 00        ld   a,$00
7783: d3 10        out  ($10),a
7785: 3e 38        ld   a,$38
7787: d3 50        out  ($50),a
7789: cd 96 74     call $7496
778c: c4 39 78     call nz,$7839
778f: cd f2 71     call $71F2
7792: 3e 02        ld   a,$02
7794: d3 10        out  ($10),a
7796: 3e 01        ld   a,$01
7798: d3 50        out  ($50),a
779a: cd 96 74     call $7496
779d: c4 52 78     call nz,$7852
77a0: cd f2 71     call $71F2
77a3: 3e 02        ld   a,$02
77a5: d3 10        out  ($10),a
77a7: 3e 12        ld   a,$12
77a9: d3 50        out  ($50),a
77ab: cd 96 74     call $7496
77ae: c4 52 78     call nz,$7852
77b1: cd f2 71     call $71F2
77b4: 3e 02        ld   a,$02
77b6: d3 10        out  ($10),a
77b8: 3e 24        ld   a,$24
77ba: d3 50        out  ($50),a
77bc: cd 96 74     call $7496
77bf: c4 52 78     call nz,$7852
77c2: cd f2 71     call $71F2
77c5: 3e 02        ld   a,$02
77c7: d3 10        out  ($10),a
77c9: 3e 38        ld   a,$38
77cb: d3 50        out  ($50),a
77cd: cd 96 74     call $7496
77d0: c4 52 78     call nz,$7852
77d3: c9           ret
77d4: 21 df 77     ld   hl,$77DF
77d7: fd 21 40 d0  ld   iy,$D040
77db: cd 9f 78     call $789F
77de: c9           ret
77df: 43           ld   b,e
77e0: 4e           ld   c,(hl)
77e1: 54           ld   d,h
77e2: 58           ld   e,b
77e3: 54           ld   d,h
77e4: 20 52        jr   nz,$7838
77e6: 41           ld   b,c
77e7: 4d           ld   c,l
77e8: 20 45        jr   nz,$782F
77ea: 52           ld   d,d
77eb: 52           ld   d,d
77ec: 00           nop
77ed: 21 f8 77     ld   hl,$77F8
77f0: fd 21 80 d1  ld   iy,$D180
77f4: cd 9f 78     call $789F
77f7: c9           ret
77f8: 49           ld   c,c
77f9: 4d           ld   c,l
77fa: 41           ld   b,c
77fb: 47           ld   b,a
77fc: 45           ld   b,l
77fd: 20 52        jr   nz,$7851
77ff: 41           ld   b,c
7800: 4d           ld   c,l
7801: 20 45        jr   nz,$7848
7803: 52           ld   d,d
7804: 52           ld   d,d
7805: 00           nop
7806: 21 11 78     ld   hl,$7811
7809: fd 21 c0 d2  ld   iy,$D2C0
780d: cd 9f 78     call $789F
7810: c9           ret
7811: 41           ld   b,c
7812: 44           ld   b,h
7813: 44           ld   b,h
7814: 52           ld   d,d
7815: 20 58        jr   nz,$786F
7817: 4c           ld   c,h
7818: 41           ld   b,c
7819: 54           ld   d,h
781a: 20 45        jr   nz,$7861
781c: 52           ld   d,d
781d: 52           ld   d,d
781e: 00           nop
781f: 21 2a 78     ld   hl,$782A
7822: fd 21 d0 d2  ld   iy,$D2D0
7826: cd 9f 78     call $789F
7829: c9           ret
782a: 43           ld   b,e
782b: 50           ld   d,b
782c: 55           ld   d,l
782d: 20 32        jr   nz,$7861
782f: 31 31 34     ld   sp,$3431
7832: 20 45        jr   nz,$7879
7834: 52           ld   d,d
7835: 52           ld   d,d
7836: 4f           ld   c,a
7837: 52           ld   d,d
7838: 00           nop
7839: 21 44 78     ld   hl,$7844
783c: fd 21 10 d4  ld   iy,$D410
7840: cd 9f 78     call $789F
7843: c9           ret
7844: 34           inc  (hl)
7845: 31 31 36     ld   sp,$3631
7848: 20 45        jr   nz,$788F
784a: 52           ld   d,d
784b: 52           ld   d,d
784c: 4f           ld   c,a
784d: 52           ld   d,d
784e: 20 46        jr   nz,$7896
7850: 47           ld   b,a
7851: 00           nop
7852: 21 5d 78     ld   hl,$785D
7855: fd 21 50 d5  ld   iy,$D550
7859: cd 9f 78     call $789F
785c: c9           ret
785d: 34           inc  (hl)
785e: 31 31 36     ld   sp,$3631
7861: 20 45        jr   nz,$78A8
7863: 52           ld   d,d
7864: 52           ld   d,d
7865: 4f           ld   c,a
7866: 52           ld   d,d
7867: 20 42        jr   nz,$78AB
7869: 4b           ld   c,e
786a: 00           nop
786b: 56           ld   d,(hl)
786c: 3e 00        ld   a,$00
786e: 77           ld   (hl),a
786f: be           cp   (hl)
7870: c2 9a 78     jp   nz,$789A
7873: 3e ff        ld   a,$FF
7875: 77           ld   (hl),a
7876: be           cp   (hl)
7877: c2 9a 78     jp   nz,$789A
787a: c5           push bc
787b: ed 5f        ld   a,r
787d: 17           rla
787e: 17           rla
787f: 17           rla
7880: 47           ld   b,a
7881: 3a 00 c0     ld   a,($C000)
7884: 3a 00 c0     ld   a,($C000)
7887: ed 5f        ld   a,r
7889: a8           xor  b
788a: c1           pop  bc
788b: 77           ld   (hl),a
788c: be           cp   (hl)
788d: c2 9a 78     jp   nz,$789A
7890: 72           ld   (hl),d
7891: 23           inc  hl
7892: 0b           dec  bc
7893: 78           ld   a,b
7894: b1           or   c
7895: c2 6b 78     jp   nz,$786B
7898: af           xor  a
7899: c9           ret
789a: 72           ld   (hl),d
789b: 3e ff        ld   a,$FF
789d: b7           or   a
789e: c9           ret
789f: f5           push af
78a0: 3e 27        ld   a,$27
78a2: d3 50        out  ($50),a
78a4: f1           pop  af
78a5: c3 30 7b     jp   $7B30
78a8: d3 00        out  ($00),a
78aa: f5           push af
78ab: c5           push bc
78ac: d5           push de
78ad: e5           push hl
78ae: eb           ex   de,hl
78af: 01 f0 d8     ld   bc,$D8F0
78b2: cd d3 78     call $78D3
78b5: 01 18 fc     ld   bc,$FC18
78b8: cd d3 78     call $78D3
78bb: 01 9c ff     ld   bc,$FF9C
78be: cd d3 78     call $78D3
78c1: 01 f6 ff     ld   bc,$FFF6
78c4: cd d3 78     call $78D3
78c7: 7d           ld   a,l
78c8: c6 30        add  a,$30
78ca: 12           ld   (de),a
78cb: 13           inc  de
78cc: af           xor  a
78cd: 12           ld   (de),a
78ce: e1           pop  hl
78cf: d1           pop  de
78d0: c1           pop  bc
78d1: f1           pop  af
78d2: c9           ret
78d3: 3e 30        ld   a,$30
78d5: d5           push de
78d6: 5d           ld   e,l
78d7: 54           ld   d,h
78d8: 3c           inc  a
78d9: 09           add  hl,bc
78da: da d6 78     jp   c,$78D6
78dd: 3d           dec  a
78de: 6b           ld   l,e
78df: 62           ld   h,d
78e0: d1           pop  de
78e1: 12           ld   (de),a
78e2: 13           inc  de
78e3: c9           ret
78e4: e5           push hl
78e5: 7a           ld   a,d
78e6: cd f1 78     call $78F1
78e9: 7b           ld   a,e
78ea: cd f1 78     call $78F1
78ed: 36 00        ld   (hl),$00
78ef: e1           pop  hl
78f0: c9           ret
78f1: 57           ld   d,a
78f2: 7a           ld   a,d
78f3: 1f           rra
78f4: 1f           rra
78f5: 1f           rra
78f6: 1f           rra
78f7: e6 0f        and  $0F
78f9: fe 0a        cp   $0A
78fb: d2 03 79     jp   nc,$7903
78fe: c6 30        add  a,$30
7900: c3 05 79     jp   $7905
7903: c6 37        add  a,$37
7905: 77           ld   (hl),a
7906: 23           inc  hl
7907: 7a           ld   a,d
7908: e6 0f        and  $0F
790a: fe 0a        cp   $0A
790c: d2 14 79     jp   nc,$7914
790f: c6 30        add  a,$30
7911: c3 16 79     jp   $7916
7914: c6 37        add  a,$37
7916: 77           ld   (hl),a
7917: 23           inc  hl
7918: c9           ret
7919: 21 00 c0     ld   hl,$C000
791c: f5           push af
791d: 3e 0f        ld   a,$0F
791f: d3 50        out  ($50),a
7921: f1           pop  af
7922: 36 00        ld   (hl),$00
7924: 23           inc  hl
7925: d3 00        out  ($00),a
7927: 7c           ld   a,h
7928: fe e0        cp   $E0
792a: c2 22 79     jp   nz,$7922
792d: c9           ret
792e: 00           nop
792f: 0e 11        ld   c,$11
7931: 15           dec  d
7932: 17           rla
7933: 16 10        ld   d,$10
7935: 0f           rrca
7936: 00           nop
7937: 04           inc  b
7938: 0a           ld   a,(bc)
7939: 11 11 1f     ld   de,$1F11
793c: 11 11 00     ld   de,$0011
793f: 1e 11        ld   e,$11
7941: 11 1e 11     ld   de,$111E
7944: 11 1e 00     ld   de,$001E
7947: 0e 11        ld   c,$11
7949: 10 10        djnz $795B
794b: 10 11        djnz $795E
794d: 0e 00        ld   c,$00
794f: 1e 11        ld   e,$11
7951: 11 11 11     ld   de,$1111
7954: 11 1e 00     ld   de,$001E
7957: 1f           rra
7958: 10 10        djnz $796A
795a: 1e 10        ld   e,$10
795c: 10 1f        djnz $797D
795e: 00           nop
795f: 1f           rra
7960: 10 10        djnz $7972
7962: 1e 10        ld   e,$10
7964: 10 10        djnz $7976
7966: 00           nop
7967: 0f           rrca
7968: 10 10        djnz $797A
796a: 10 13        djnz $797F
796c: 11 0f 00     ld   de,$000F
796f: 11 11 11     ld   de,$1111
7972: 1f           rra
7973: 11 11 11     ld   de,$1111
7976: 00           nop
7977: 0e 04        ld   c,$04
7979: 04           inc  b
797a: 04           inc  b
797b: 04           inc  b
797c: 04           inc  b
797d: 0e 00        ld   c,$00
797f: 01 01 01     ld   bc,$0101
7982: 01 01 11     ld   bc,$1101
7985: 0e 00        ld   c,$00
7987: 11 12 14     ld   de,$1412
798a: 18 14        jr   $79A0
798c: 12           ld   (de),a
798d: 11 00 10     ld   de,$1000
7990: 10 10        djnz $79A2
7992: 10 10        djnz $79A4
7994: 10 1f        djnz $79B5
7996: 00           nop
7997: 11 1b 15     ld   de,$151B
799a: 15           dec  d
799b: 11 11 11     ld   de,$1111
799e: 00           nop
799f: 11 11 19     ld   de,$1911
79a2: 15           dec  d
79a3: 13           inc  de
79a4: 11 11 00     ld   de,$0011
79a7: 0e 11        ld   c,$11
79a9: 11 11 11     ld   de,$1111
79ac: 11 0e 00     ld   de,$000E
79af: 1e 11        ld   e,$11
79b1: 11 1e 10     ld   de,$101E
79b4: 10 10        djnz $79C6
79b6: 00           nop
79b7: 0e 11        ld   c,$11
79b9: 11 11 15     ld   de,$1511
79bc: 12           ld   (de),a
79bd: 0d           dec  c
79be: 00           nop
79bf: 1e 11        ld   e,$11
79c1: 11 1e 14     ld   de,$141E
79c4: 12           ld   (de),a
79c5: 11 00 0e     ld   de,$0E00
79c8: 11 10 0e     ld   de,$0E10
79cb: 01 11 0e     ld   bc,$0E11
79ce: 00           nop
79cf: 1f           rra
79d0: 04           inc  b
79d1: 04           inc  b
79d2: 04           inc  b
79d3: 04           inc  b
79d4: 04           inc  b
79d5: 04           inc  b
79d6: 00           nop
79d7: 11 11 11     ld   de,$1111
79da: 11 11 11     ld   de,$1111
79dd: 0e 00        ld   c,$00
79df: 11 11 11     ld   de,$1111
79e2: 11 11 0a     ld   de,$0A11
79e5: 04           inc  b
79e6: 00           nop
79e7: 11 11 11     ld   de,$1111
79ea: 15           dec  d
79eb: 15           dec  d
79ec: 1b           dec  de
79ed: 11 00 11     ld   de,$1100
79f0: 11 0a 04     ld   de,$040A
79f3: 0a           ld   a,(bc)
79f4: 11 11 00     ld   de,$0011
79f7: 11 11 0a     ld   de,$0A11
79fa: 04           inc  b
79fb: 04           inc  b
79fc: 04           inc  b
79fd: 04           inc  b
79fe: 00           nop
79ff: 1f           rra
7a00: 01 02 04     ld   bc,$0402
7a03: 08           ex   af,af'
7a04: 10 1f        djnz $7A25
7a06: 00           nop
7a07: 1f           rra
7a08: 18 18        jr   $7A22
7a0a: 18 18        jr   $7A24
7a0c: 18 1f        jr   $7A2D
7a0e: 00           nop
7a0f: 00           nop
7a10: 10 08        djnz $7A1A
7a12: 04           inc  b
7a13: 02           ld   (bc),a
7a14: 01 00 00     ld   bc,$0000
7a17: 1f           rra
7a18: 03           inc  bc
7a19: 03           inc  bc
7a1a: 03           inc  bc
7a1b: 03           inc  bc
7a1c: 03           inc  bc
7a1d: 1f           rra
7a1e: 00           nop
7a1f: 00           nop
7a20: 00           nop
7a21: 04           inc  b
7a22: 0a           ld   a,(bc)
7a23: 11 00 00     ld   de,$0000
7a26: 00           nop
7a27: 00           nop
7a28: 00           nop
7a29: 00           nop
7a2a: 00           nop
7a2b: 00           nop
7a2c: 00           nop
7a2d: 1f           rra
7a2e: 00           nop
7a2f: 00           nop
7a30: 00           nop
7a31: 00           nop
7a32: 00           nop
7a33: 00           nop
7a34: 00           nop
7a35: 00           nop
7a36: 00           nop
7a37: 04           inc  b
7a38: 04           inc  b
7a39: 04           inc  b
7a3a: 04           inc  b
7a3b: 04           inc  b
7a3c: 00           nop
7a3d: 04           inc  b
7a3e: 00           nop
7a3f: 0a           ld   a,(bc)
7a40: 0a           ld   a,(bc)
7a41: 0a           ld   a,(bc)
7a42: 00           nop
7a43: 00           nop
7a44: 00           nop
7a45: 00           nop
7a46: 00           nop
7a47: 0a           ld   a,(bc)
7a48: 0a           ld   a,(bc)
7a49: 1f           rra
7a4a: 0a           ld   a,(bc)
7a4b: 1f           rra
7a4c: 0a           ld   a,(bc)
7a4d: 0a           ld   a,(bc)
7a4e: 00           nop
7a4f: 04           inc  b
7a50: 0f           rrca
7a51: 14           inc  d
7a52: 0e 05        ld   c,$05
7a54: 1e 04        ld   e,$04
7a56: 00           nop
7a57: 18 19        jr   $7A72
7a59: 02           ld   (bc),a
7a5a: 04           inc  b
7a5b: 08           ex   af,af'
7a5c: 13           inc  de
7a5d: 03           inc  bc
7a5e: 00           nop
7a5f: 08           ex   af,af'
7a60: 14           inc  d
7a61: 14           inc  d
7a62: 08           ex   af,af'
7a63: 15           dec  d
7a64: 12           ld   (de),a
7a65: 0d           dec  c
7a66: 00           nop
7a67: 04           inc  b
7a68: 04           inc  b
7a69: 04           inc  b
7a6a: 00           nop
7a6b: 00           nop
7a6c: 00           nop
7a6d: 00           nop
7a6e: 00           nop
7a6f: 04           inc  b
7a70: 08           ex   af,af'
7a71: 10 10        djnz $7A83
7a73: 10 08        djnz $7A7D
7a75: 04           inc  b
7a76: 00           nop
7a77: 04           inc  b
7a78: 02           ld   (bc),a
7a79: 01 01 01     ld   bc,$0101
7a7c: 02           ld   (bc),a
7a7d: 04           inc  b
7a7e: 00           nop
7a7f: 04           inc  b
7a80: 15           dec  d
7a81: 0e 04        ld   c,$04
7a83: 0e 15        ld   c,$15
7a85: 04           inc  b
7a86: 00           nop
7a87: 00           nop
7a88: 04           inc  b
7a89: 04           inc  b
7a8a: 1f           rra
7a8b: 04           inc  b
7a8c: 04           inc  b
7a8d: 00           nop
7a8e: 00           nop
7a8f: 00           nop
7a90: 00           nop
7a91: 00           nop
7a92: 00           nop
7a93: 04           inc  b
7a94: 04           inc  b
7a95: 08           ex   af,af'
7a96: 00           nop
7a97: 00           nop
7a98: 00           nop
7a99: 00           nop
7a9a: 1f           rra
7a9b: 00           nop
7a9c: 00           nop
7a9d: 00           nop
7a9e: 00           nop
7a9f: 00           nop
7aa0: 00           nop
7aa1: 00           nop
7aa2: 00           nop
7aa3: 00           nop
7aa4: 00           nop
7aa5: 04           inc  b
7aa6: 00           nop
7aa7: 00           nop
7aa8: 01 02 04     ld   bc,$0402
7aab: 08           ex   af,af'
7aac: 10 00        djnz $7AAE
7aae: 00           nop
7aaf: 0e 11        ld   c,$11
7ab1: 11 11 11     ld   de,$1111
7ab4: 11 0e 00     ld   de,$000E
7ab7: 04           inc  b
7ab8: 0c           inc  c
7ab9: 04           inc  b
7aba: 04           inc  b
7abb: 04           inc  b
7abc: 04           inc  b
7abd: 0e 00        ld   c,$00
7abf: 0e 11        ld   c,$11
7ac1: 01 06 08     ld   bc,$0806
7ac4: 10 1f        djnz $7AE5
7ac6: 00           nop
7ac7: 1f           rra
7ac8: 01 02 06     ld   bc,$0602
7acb: 01 11 0e     ld   bc,$0E11
7ace: 00           nop
7acf: 02           ld   (bc),a
7ad0: 06 0a        ld   b,$0A
7ad2: 12           ld   (de),a
7ad3: 1f           rra
7ad4: 02           ld   (bc),a
7ad5: 02           ld   (bc),a
7ad6: 00           nop
7ad7: 1f           rra
7ad8: 10 1e        djnz $7AF8
7ada: 01 01 11     ld   bc,$1101
7add: 0e 00        ld   c,$00
7adf: 07           rlca
7ae0: 08           ex   af,af'
7ae1: 10 1e        djnz $7B01
7ae3: 11 11 0e     ld   de,$0E11
7ae6: 00           nop
7ae7: 1f           rra
7ae8: 01 02 04     ld   bc,$0402
7aeb: 08           ex   af,af'
7aec: 08           ex   af,af'
7aed: 08           ex   af,af'
7aee: 00           nop
7aef: 0e 11        ld   c,$11
7af1: 11 0e 11     ld   de,$110E
7af4: 11 0e 00     ld   de,$000E
7af7: 0e 11        ld   c,$11
7af9: 11 0f 01     ld   de,$010F
7afc: 02           ld   (bc),a
7afd: 1c           inc  e
7afe: 00           nop
7aff: 00           nop
7b00: 00           nop
7b01: 04           inc  b
7b02: 00           nop
7b03: 04           inc  b
7b04: 00           nop
7b05: 00           nop
7b06: 00           nop
7b07: 00           nop
7b08: 00           nop
7b09: 04           inc  b
7b0a: 00           nop
7b0b: 04           inc  b
7b0c: 04           inc  b
7b0d: 08           ex   af,af'
7b0e: 00           nop
7b0f: 02           ld   (bc),a
7b10: 04           inc  b
7b11: 08           ex   af,af'
7b12: 10 08        djnz $7B1C
7b14: 04           inc  b
7b15: 02           ld   (bc),a
7b16: 00           nop
7b17: 00           nop
7b18: 00           nop
7b19: 1f           rra
7b1a: 00           nop
7b1b: 1f           rra
7b1c: 00           nop
7b1d: 00           nop
7b1e: 00           nop
7b1f: 08           ex   af,af'
7b20: 04           inc  b
7b21: 02           ld   (bc),a
7b22: 01 02 04     ld   bc,$0402
7b25: 08           ex   af,af'
7b26: 00           nop
7b27: 0e 11        ld   c,$11
7b29: 02           ld   (bc),a
7b2a: 04           inc  b
7b2b: 04           inc  b
7b2c: 00           nop
7b2d: 04           inc  b
7b2e: 00           nop
7b2f: 00           nop
7b30: dd e5        push ix
7b32: d3 00        out  ($00),a
7b34: 7e           ld   a,(hl)
7b35: b7           or   a
7b36: 28 10        jr   z,$7B48
7b38: fe 0d        cp   $0D
7b3a: ca 4b 7b     jp   z,$7B4B
7b3d: fe 0a        cp   $0A
7b3f: ca 5b 7b     jp   z,$7B5B
7b42: cd 66 7b     call $7B66
7b45: c3 86 7b     jp   $7B86
7b48: dd e1        pop  ix
7b4a: c9           ret
7b4b: e5           push hl
7b4c: fd e5        push iy
7b4e: e1           pop  hl
7b4f: 7d           ld   a,l
7b50: e6 e0        and  $E0
7b52: 6f           ld   l,a
7b53: e5           push hl
7b54: fd e1        pop  iy
7b56: e1           pop  hl
7b57: 23           inc  hl
7b58: c3 32 7b     jp   $7B32
7b5b: d5           push de
7b5c: 11 40 01     ld   de,$0140
7b5f: fd 19        add  iy,de
7b61: d1           pop  de
7b62: 23           inc  hl
7b63: c3 32 7b     jp   $7B32
7b66: 11 2e 79     ld   de,$792E
7b69: 47           ld   b,a
7b6a: cb 77        bit  6,a
7b6c: 20 08        jr   nz,$7B76
7b6e: cb 6f        bit  5,a
7b70: 20 01        jr   nz,$7B73
7b72: c9           ret
7b73: 78           ld   a,b
7b74: 18 03        jr   $7B79
7b76: 78           ld   a,b
7b77: d6 40        sub  $40
7b79: e5           push hl
7b7a: 6f           ld   l,a
7b7b: 26 00        ld   h,$00
7b7d: 29           add  hl,hl
7b7e: 29           add  hl,hl
7b7f: 29           add  hl,hl
7b80: 19           add  hl,de
7b81: e5           push hl
7b82: dd e1        pop  ix
7b84: e1           pop  hl
7b85: c9           ret
7b86: fd e5        push iy
7b88: 11 e0 ff     ld   de,$FFE0
7b8b: 06 08        ld   b,$08
7b8d: dd 7e 08     ld   a,(ix+$08)
7b90: e6 1f        and  $1F
7b92: fd 77 00     ld   (iy+$00),a
7b95: fd 19        add  iy,de
7b97: dd 2b        dec  ix
7b99: 05           dec  b
7b9a: c2 8d 7b     jp   nz,$7B8D
7b9d: fd e1        pop  iy
7b9f: fd 23        inc  iy
7ba1: 23           inc  hl
7ba2: c3 32 7b     jp   $7B32
7ba5: 3e 00        ld   a,$00
7ba7: d3 50        out  ($50),a
7ba9: 21 da 7b     ld   hl,$7BDA
7bac: 06 14        ld   b,$14
7bae: 4e           ld   c,(hl)
7baf: 23           inc  hl
7bb0: ed a3        outi
7bb2: 10 fa        djnz $7BAE
7bb4: 21 ee 7b     ld   hl,$7BEE
7bb7: 06 10        ld   b,$10
7bb9: 0e 6f        ld   c,$6F
7bbb: 0c           inc  c
7bbc: ed a3        outi
7bbe: 04           inc  b
7bbf: 10 fa        djnz $7BBB
7bc1: 21 00 30     ld   hl,$3000
7bc4: d3 00        out  ($00),a
7bc6: 23           inc  hl
7bc7: 7c           ld   a,h
7bc8: b5           or   l
7bc9: c2 c4 7b     jp   nz,$7BC4
7bcc: 21 da 7b     ld   hl,$7BDA
7bcf: 06 14        ld   b,$14
7bd1: 4e           ld   c,(hl)
7bd2: 23           inc  hl
7bd3: ed a3        outi
7bd5: 10 fa        djnz $7BD1
7bd7: c3 fe 7b     jp   $7BFE
7bda: 6a           ld   l,d
7bdb: 00           nop
7bdc: 60           ld   h,b
7bdd: 27           daa
7bde: 61           ld   h,c
7bdf: 11 62 19     ld   de,$1962
7be2: 63           ld   h,e
7be3: bf           cp   a
7be4: 64           ld   h,h
7be5: 06 65        ld   b,$65
7be7: 09           add  hl,bc
7be8: 66           ld   h,(hl)
7be9: 35           dec  (hl)
7bea: 6c           ld   l,h
7beb: 00           nop
7bec: 6e           ld   l,(hl)
7bed: 00           nop
7bee: 00           nop
7bef: 03           inc  bc
7bf0: 0c           inc  c
7bf1: 0f           rrca
7bf2: 30 33        jr   nc,$7C27
7bf4: 3c           inc  a
7bf5: 3f           ccf
7bf6: 00           nop
7bf7: 03           inc  bc
7bf8: 0c           inc  c
7bf9: 0f           rrca
7bfa: 30 33        jr   nc,$7C2F
7bfc: 3c           inc  a
7bfd: 3f           ccf
7bfe: c9           ret
7bff: cd a5 7b     call $7BA5
7c02: d3 00        out  ($00),a
7c04: 21 00 c0     ld   hl,$C000
7c07: 3e 0f        ld   a,$0F
7c09: d3 50        out  ($50),a
7c0b: 3e 00        ld   a,$00
7c0d: d3 10        out  ($10),a
7c0f: 36 00        ld   (hl),$00
7c11: 3e 02        ld   a,$02
7c13: d3 10        out  ($10),a
7c15: 36 00        ld   (hl),$00
7c17: d3 00        out  ($00),a
7c19: 7d           ld   a,l
7c1a: e6 0f        and  $0F
7c1c: d3 50        out  ($50),a
7c1e: 3e 00        ld   a,$00
7c20: d3 10        out  ($10),a
7c22: 36 ff        ld   (hl),$FF
7c24: 3e 02        ld   a,$02
7c26: d3 10        out  ($10),a
7c28: 36 ff        ld   (hl),$FF
7c2a: 23           inc  hl
7c2b: 7c           ld   a,h
7c2c: fe e0        cp   $E0
7c2e: c2 07 7c     jp   nz,$7C07
7c31: c3 02 7c     jp   $7C02
7c34: cd a5 7b     call $7BA5
7c37: cd 19 79     call $7919
7c3a: f5           push af
7c3b: 3e 27        ld   a,$27
7c3d: d3 50        out  ($50),a
7c3f: f1           pop  af
7c40: 21 00 c0     ld   hl,$C000
7c43: 01 00 20     ld   bc,$2000
7c46: 36 81        ld   (hl),$81
7c48: 23           inc  hl
7c49: 0b           dec  bc
7c4a: 78           ld   a,b
7c4b: b1           or   c
7c4c: c2 46 7c     jp   nz,$7C46
7c4f: d3 00        out  ($00),a
7c51: 21 00 c0     ld   hl,$C000
7c54: 01 20 00     ld   bc,$0020
7c57: 11 00 01     ld   de,$0100
7c5a: c5           push bc
7c5b: e5           push hl
7c5c: 06 20        ld   b,$20
7c5e: 36 ff        ld   (hl),$FF
7c60: 23           inc  hl
7c61: 10 fb        djnz $7C5E
7c63: e1           pop  hl
7c64: c1           pop  bc
7c65: 19           add  hl,de
7c66: 0b           dec  bc
7c67: 78           ld   a,b
7c68: b1           or   c
7c69: c2 5a 7c     jp   nz,$7C5A
7c6c: d3 00        out  ($00),a
7c6e: 21 00 c0     ld   hl,$C000
7c71: 01 00 04     ld   bc,$0400
7c74: f5           push af
7c75: 3e 27        ld   a,$27
7c77: d3 50        out  ($50),a
7c79: f1           pop  af
7c7a: 36 00        ld   (hl),$00
7c7c: 7d           ld   a,l
7c7d: e6 0f        and  $0F
7c7f: d3 50        out  ($50),a
7c81: 36 ff        ld   (hl),$FF
7c83: 23           inc  hl
7c84: 0b           dec  bc
7c85: 78           ld   a,b
7c86: b1           or   c
7c87: c2 74 7c     jp   nz,$7C74
7c8a: d3 00        out  ($00),a
7c8c: c3 6e 7c     jp   $7C6E
7c8f: 31 00 84     ld   sp,$8400
7c92: cd a5 7b     call $7BA5
7c95: 3e 00        ld   a,$00
7c97: d3 10        out  ($10),a
7c99: 21 00 c0     ld   hl,$C000
7c9c: 01 00 20     ld   bc,$2000
7c9f: f5           push af
7ca0: 3e 27        ld   a,$27
7ca2: d3 50        out  ($50),a
7ca4: f1           pop  af
7ca5: 36 00        ld   (hl),$00
7ca7: 7d           ld   a,l
7ca8: e6 0f        and  $0F
7caa: d3 50        out  ($50),a
7cac: 36 ff        ld   (hl),$FF
7cae: 23           inc  hl
7caf: 0b           dec  bc
7cb0: 78           ld   a,b
7cb1: b1           or   c
7cb2: c2 9f 7c     jp   nz,$7C9F
7cb5: d3 00        out  ($00),a
7cb7: 21 c9 7c     ld   hl,$7CC9
7cba: 06 10        ld   b,$10
7cbc: 0e 6f        ld   c,$6F
7cbe: 0c           inc  c
7cbf: ed a3        outi
7cc1: 04           inc  b
7cc2: 10 fa        djnz $7CBE
7cc4: d3 00        out  ($00),a
7cc6: c3 b7 7c     jp   $7CB7
7cc9: 00           nop
7cca: 03           inc  bc
7ccb: 0c           inc  c
7ccc: 0f           rrca
7ccd: 30 33        jr   nc,$7D02
7ccf: 3c           inc  a
7cd0: 3f           ccf
7cd1: 00           nop
7cd2: 03           inc  bc
7cd3: 0c           inc  c
7cd4: 0f           rrca
7cd5: 30 33        jr   nc,$7D0A
7cd7: 3c           inc  a
7cd8: 3f           ccf
7cd9: cd a5 7b     call $7BA5
7cdc: cd 19 79     call $7919
7cdf: 3e 0f        ld   a,$0F
7ce1: d3 50        out  ($50),a
7ce3: d3 00        out  ($00),a
7ce5: 78           ld   a,b
7ce6: 32 00 c0     ld   ($C000),a
7ce9: 3a 00 c0     ld   a,($C000)
7cec: 78           ld   a,b
7ced: 32 01 c0     ld   ($C001),a
7cf0: 3a 01 c0     ld   a,($C001)
7cf3: 78           ld   a,b
7cf4: 32 02 c0     ld   ($C002),a
7cf7: 3a 02 c0     ld   a,($C002)
7cfa: 78           ld   a,b
7cfb: 32 04 c0     ld   ($C004),a
7cfe: 3a 04 c0     ld   a,($C004)
7d01: 78           ld   a,b
7d02: 32 08 c0     ld   ($C008),a
7d05: 3a 08 c0     ld   a,($C008)
7d08: 78           ld   a,b
7d09: 32 10 c0     ld   ($C010),a
7d0c: 3a 10 c0     ld   a,($C010)
7d0f: 78           ld   a,b
7d10: 32 20 c0     ld   ($C020),a
7d13: 3a 20 c0     ld   a,($C020)
7d16: 78           ld   a,b
7d17: 32 40 c0     ld   ($C040),a
7d1a: 3a 40 c0     ld   a,($C040)
7d1d: 78           ld   a,b
7d1e: 32 80 c0     ld   ($C080),a
7d21: 3a 80 c0     ld   a,($C080)
7d24: 78           ld   a,b
7d25: 32 00 c1     ld   ($C100),a
7d28: 3a 00 c1     ld   a,($C100)
7d2b: 78           ld   a,b
7d2c: 32 00 c2     ld   ($C200),a
7d2f: 3a 00 c2     ld   a,($C200)
7d32: 78           ld   a,b
7d33: 32 00 c4     ld   ($C400),a
7d36: 3a 00 c4     ld   a,($C400)
7d39: 78           ld   a,b
7d3a: 32 00 c8     ld   ($C800),a
7d3d: 3a 00 c8     ld   a,($C800)
7d40: 78           ld   a,b
7d41: 32 00 d0     ld   ($D000),a
7d44: 3a 00 d0     ld   a,($D000)
7d47: 04           inc  b
7d48: c3 e3 7c     jp   $7CE3
7d4b: cd a5 7b     call $7BA5
7d4e: cd 19 79     call $7919
7d51: 1e 01        ld   e,$01
7d53: cd 7c 7d     call $7D7C
7d56: 1e 02        ld   e,$02
7d58: cd 7c 7d     call $7D7C
7d5b: 1e 04        ld   e,$04
7d5d: cd 7c 7d     call $7D7C
7d60: 1e 08        ld   e,$08
7d62: cd 7c 7d     call $7D7C
7d65: 1e 10        ld   e,$10
7d67: cd 7c 7d     call $7D7C
7d6a: 1e 20        ld   e,$20
7d6c: cd 7c 7d     call $7D7C
7d6f: 1e 40        ld   e,$40
7d71: cd 7c 7d     call $7D7C
7d74: 1e 80        ld   e,$80
7d76: cd 7c 7d     call $7D7C
7d79: c3 51 7d     jp   $7D51
7d7c: f5           push af
7d7d: 3e 27        ld   a,$27
7d7f: d3 50        out  ($50),a
7d81: f1           pop  af
7d82: 21 00 c0     ld   hl,$C000
7d85: 01 00 20     ld   bc,$2000
7d88: 73           ld   (hl),e
7d89: 23           inc  hl
7d8a: 0b           dec  bc
7d8b: 79           ld   a,c
7d8c: b0           or   b
7d8d: c2 88 7d     jp   nz,$7D88
7d90: d3 00        out  ($00),a
7d92: c9           ret
7d93: 31 00 84     ld   sp,$8400
7d96: cd a5 7b     call $7BA5
7d99: cd 19 79     call $7919
7d9c: 21 af 7d     ld   hl,$7DAF
7d9f: fd 21 00 c8  ld   iy,$C800
7da3: f5           push af
7da4: 3e 13        ld   a,$13
7da6: d3 50        out  ($50),a
7da8: f1           pop  af
7da9: cd 30 7b     call $7B30
7dac: c3 c8 7d     jp   $7DC8
7daf: 20 20        jr   nz,$7DD1
7db1: 49           ld   c,c
7db2: 4f           ld   c,a
7db3: 20 42        jr   nz,$7DF7
7db5: 4f           ld   c,a
7db6: 41           ld   b,c
7db7: 52           ld   d,d
7db8: 44           ld   b,h
7db9: 20 54        jr   nz,$7E0F
7dbb: 45           ld   b,l
7dbc: 53           ld   d,e
7dbd: 54           ld   d,h
7dbe: 20 31        jr   nz,$7DF1
7dc0: 31 2e 31     ld   sp,$312E
7dc3: 37           scf
7dc4: 2e 38        ld   l,$38
7dc6: 31 00 3e     ld   sp,$3E00
7dc9: 82           add  a,d
7dca: d3 33        out  ($33),a
7dcc: 3e ff        ld   a,$FF
7dce: d3 32        out  ($32),a
7dd0: 2e 00        ld   l,$00
7dd2: f3           di
7dd3: 06 10        ld   b,$10
7dd5: 78           ld   a,b
7dd6: d3 40        out  ($40),a
7dd8: af           xor  a
7dd9: d3 41        out  ($41),a
7ddb: 78           ld   a,b
7ddc: d3 42        out  ($42),a
7dde: af           xor  a
7ddf: d3 43        out  ($43),a
7de1: d3 00        out  ($00),a
7de3: 10 f0        djnz $7DD5
7de5: 3e 07        ld   a,$07
7de7: d3 40        out  ($40),a
7de9: 3e ff        ld   a,$FF
7deb: d3 41        out  ($41),a
7ded: 3e 07        ld   a,$07
7def: d3 42        out  ($42),a
7df1: 3e ff        ld   a,$FF
7df3: d3 43        out  ($43),a
7df5: 3e 07        ld   a,$07
7df7: d3 40        out  ($40),a
7df9: 3e f8        ld   a,$F8
7dfb: d3 41        out  ($41),a
7dfd: 3e 07        ld   a,$07
7dff: d3 42        out  ($42),a
7e01: 3e f8        ld   a,$F8
7e03: d3 43        out  ($43),a
7e05: 3e 08        ld   a,$08
7e07: d3 40        out  ($40),a
7e09: 3e 0f        ld   a,$0F
7e0b: d3 41        out  ($41),a
7e0d: 3e 01        ld   a,$01
7e0f: d3 40        out  ($40),a
7e11: 3e 01        ld   a,$01
7e13: d3 41        out  ($41),a
7e15: 3e 00        ld   a,$00
7e17: d3 40        out  ($40),a
7e19: 3e 00        ld   a,$00
7e1b: d3 41        out  ($41),a
7e1d: 16 00        ld   d,$00
7e1f: 7a           ld   a,d
7e20: d3 41        out  ($41),a
7e22: 06 80        ld   b,$80
7e24: d3 00        out  ($00),a
7e26: 10 fc        djnz $7E24
7e28: d3 00        out  ($00),a
7e2a: 15           dec  d
7e2b: c2 1f 7e     jp   nz,$7E1F
7e2e: 3e 08        ld   a,$08
7e30: d3 40        out  ($40),a
7e32: 3e 00        ld   a,$00
7e34: d3 41        out  ($41),a
7e36: 3e 09        ld   a,$09
7e38: d3 40        out  ($40),a
7e3a: 3e 0f        ld   a,$0F
7e3c: d3 41        out  ($41),a
7e3e: 3e 03        ld   a,$03
7e40: d3 40        out  ($40),a
7e42: 3e 01        ld   a,$01
7e44: d3 41        out  ($41),a
7e46: 3e 02        ld   a,$02
7e48: d3 40        out  ($40),a
7e4a: 3e 00        ld   a,$00
7e4c: d3 41        out  ($41),a
7e4e: 16 00        ld   d,$00
7e50: 7a           ld   a,d
7e51: d3 41        out  ($41),a
7e53: 06 80        ld   b,$80
7e55: d3 00        out  ($00),a
7e57: 10 fc        djnz $7E55
7e59: d3 00        out  ($00),a
7e5b: 15           dec  d
7e5c: c2 50 7e     jp   nz,$7E50
7e5f: 3e 09        ld   a,$09
7e61: d3 40        out  ($40),a
7e63: 3e 00        ld   a,$00
7e65: d3 41        out  ($41),a
7e67: 3e 0a        ld   a,$0A
7e69: d3 40        out  ($40),a
7e6b: 3e 0f        ld   a,$0F
7e6d: d3 41        out  ($41),a
7e6f: 3e 05        ld   a,$05
7e71: d3 40        out  ($40),a
7e73: 3e 01        ld   a,$01
7e75: d3 41        out  ($41),a
7e77: 3e 04        ld   a,$04
7e79: d3 40        out  ($40),a
7e7b: 3e 00        ld   a,$00
7e7d: d3 41        out  ($41),a
7e7f: 16 00        ld   d,$00
7e81: 7a           ld   a,d
7e82: d3 41        out  ($41),a
7e84: 06 80        ld   b,$80
7e86: d3 00        out  ($00),a
7e88: 10 fc        djnz $7E86
7e8a: d3 00        out  ($00),a
7e8c: 15           dec  d
7e8d: c2 81 7e     jp   nz,$7E81
7e90: 3e 0a        ld   a,$0A
7e92: d3 40        out  ($40),a
7e94: 3e 00        ld   a,$00
7e96: d3 41        out  ($41),a
7e98: 3e 08        ld   a,$08
7e9a: d3 42        out  ($42),a
7e9c: 3e 0f        ld   a,$0F
7e9e: d3 43        out  ($43),a
7ea0: 3e 01        ld   a,$01
7ea2: d3 42        out  ($42),a
7ea4: 3e 01        ld   a,$01
7ea6: d3 43        out  ($43),a
7ea8: 3e 00        ld   a,$00
7eaa: d3 42        out  ($42),a
7eac: 3e 00        ld   a,$00
7eae: d3 43        out  ($43),a
7eb0: 16 00        ld   d,$00
7eb2: 7a           ld   a,d
7eb3: d3 43        out  ($43),a
7eb5: 06 80        ld   b,$80
7eb7: d3 00        out  ($00),a
7eb9: 10 fc        djnz $7EB7
7ebb: d3 00        out  ($00),a
7ebd: 15           dec  d
7ebe: c2 b2 7e     jp   nz,$7EB2
7ec1: 3e 08        ld   a,$08
7ec3: d3 42        out  ($42),a
7ec5: 3e 00        ld   a,$00
7ec7: d3 43        out  ($43),a
7ec9: 3e 09        ld   a,$09
7ecb: d3 42        out  ($42),a
7ecd: 3e 0f        ld   a,$0F
7ecf: d3 43        out  ($43),a
7ed1: 3e 03        ld   a,$03
7ed3: d3 42        out  ($42),a
7ed5: 3e 01        ld   a,$01
7ed7: d3 43        out  ($43),a
7ed9: 3e 02        ld   a,$02
7edb: d3 42        out  ($42),a
7edd: 3e 00        ld   a,$00
7edf: d3 43        out  ($43),a
7ee1: 16 00        ld   d,$00
7ee3: 7a           ld   a,d
7ee4: d3 43        out  ($43),a
7ee6: 06 80        ld   b,$80
7ee8: d3 00        out  ($00),a
7eea: 10 fc        djnz $7EE8
7eec: d3 00        out  ($00),a
7eee: 15           dec  d
7eef: c2 e3 7e     jp   nz,$7EE3
7ef2: 3e 09        ld   a,$09
7ef4: d3 42        out  ($42),a
7ef6: 3e 00        ld   a,$00
7ef8: d3 43        out  ($43),a
7efa: 3e 0a        ld   a,$0A
7efc: d3 42        out  ($42),a
7efe: 3e 0f        ld   a,$0F
7f00: d3 43        out  ($43),a
7f02: 3e 05        ld   a,$05
7f04: d3 42        out  ($42),a
7f06: 3e 01        ld   a,$01
7f08: d3 43        out  ($43),a
7f0a: 3e 04        ld   a,$04
7f0c: d3 42        out  ($42),a
7f0e: 3e 00        ld   a,$00
7f10: d3 43        out  ($43),a
7f12: 16 00        ld   d,$00
7f14: 7a           ld   a,d
7f15: d3 43        out  ($43),a
7f17: 06 80        ld   b,$80
7f19: d3 00        out  ($00),a
7f1b: 10 fc        djnz $7F19
7f1d: d3 00        out  ($00),a
7f1f: 15           dec  d
7f20: c2 14 7f     jp   nz,$7F14
7f23: 3e 0a        ld   a,$0A
7f25: d3 42        out  ($42),a
7f27: 3e 00        ld   a,$00
7f29: d3 43        out  ($43),a
7f2b: 06 8f        ld   b,$8F
7f2d: d3 00        out  ($00),a
7f2f: 10 fc        djnz $7F2D
7f31: 7d           ld   a,l
7f32: 1f           rra
7f33: 1f           rra
7f34: e6 03        and  $03
7f36: f5           push af
7f37: cb 4f        bit  1,a
7f39: c2 43 7f     jp   nz,$7F43
7f3c: 3e 02        ld   a,$02
7f3e: d3 33        out  ($33),a
7f40: c3 47 7f     jp   $7F47
7f43: 3e 03        ld   a,$03
7f45: d3 33        out  ($33),a
7f47: f1           pop  af
7f48: fe 00        cp   $00
7f4a: ca 5c 7f     jp   z,$7F5C
7f4d: fe 01        cp   $01
7f4f: ca 6b 7f     jp   z,$7F6B
7f52: fe 02        cp   $02
7f54: ca 7a 7f     jp   z,$7F7A
7f57: fe 03        cp   $03
7f59: ca 89 7f     jp   z,$7F89
7f5c: 3e 0a        ld   a,$0A
7f5e: d3 33        out  ($33),a
7f60: 3e 08        ld   a,$08
7f62: d3 33        out  ($33),a
7f64: 3e 0d        ld   a,$0D
7f66: d3 33        out  ($33),a
7f68: c3 95 7f     jp   $7F95
7f6b: 3e 0a        ld   a,$0A
7f6d: d3 33        out  ($33),a
7f6f: 3e 08        ld   a,$08
7f71: d3 33        out  ($33),a
7f73: 3e 0c        ld   a,$0C
7f75: d3 33        out  ($33),a
7f77: c3 95 7f     jp   $7F95
7f7a: 3e 09        ld   a,$09
7f7c: d3 33        out  ($33),a
7f7e: 3e 0d        ld   a,$0D
7f80: d3 33        out  ($33),a
7f82: 3e 0a        ld   a,$0A
7f84: d3 33        out  ($33),a
7f86: c3 95 7f     jp   $7F95
7f89: 3e 09        ld   a,$09
7f8b: d3 33        out  ($33),a
7f8d: 3e 0d        ld   a,$0D
7f8f: d3 33        out  ($33),a
7f91: 3e 0b        ld   a,$0B
7f93: d3 33        out  ($33),a
7f95: 2c           inc  l
7f96: c3 f5 7d     jp   $7DF5
7f99: 47           ld   b,a
7f9a: ca a3 5f     jp   z,$5FA3
7f9d: 3a 0c 80     ld   a,($800C)
7fa0: c3 a6 5f     jp   $5FA6
7fa3: 3a 0b 80     ld   a,($800B)
7fa6: 2f           cpl
7fa7: cb 47        bit  0,a
7fa9: c2 c7 5f     jp   nz,$5FC7
7fac: cb 4f        bit  1,a
7fae: c2 dd 5f     jp   nz,$5FDD
7fb1: cb 5f        bit  3,a
7fb3: c2 f3 5f     jp   nz,$5FF3
7fb6: cb 57        bit  2,a
7fb8: c2 0c 60     jp   nz,$600C
7fbb: 3e 00        ld   a,$00
7fbd: 32 a4 8a     ld   ($8AA4),a
7fc0: c9           ret
7fc1: 3e ff        ld   a,$FF
7fc3: 32 90 8a     ld   ($8A90),a
7fc6: c9           ret
7fc7: 3a b9 8a     ld   a,($8AB9)
7fca: 5f           ld   e,a
7fcb: 16 00        ld   d,$00
7fcd: 21 91 8a     ld   hl,$8A91
7fd0: 19           add  hl,de
7fd1: 7e           ld   a,(hl)
7fd2: 3c           inc  a
7fd3: fe 5b        cp   $5B
7fd5: ca da 5f     jp   z,$5FDA
7fd8: 77           ld   (hl),a
7fd9: c9           ret
7fda: 36 40        ld   (hl),$40
7fdc: c9           ret
7fdd: 3a b9 8a     ld   a,($8AB9)
7fe0: 5f           ld   e,a
7fe1: 16 00        ld   d,$00
7fe3: 21 91 8a     ld   hl,$8A91
7fe6: 19           add  hl,de
7fe7: 7e           ld   a,(hl)
7fe8: 3d           dec  a
7fe9: fe 3f        cp   $3F
7feb: ca f0 5f     jp   z,$5FF0
7fee: 77           ld   (hl),a
7fef: c9           ret
7ff0: 36 5a        ld   (hl),$5A
7ff2: c9           ret
7ff3: 3a a4 8a     ld   a,($8AA4)
7ff6: b7           or   a
7ff7: c2 0b 60     jp   nz,$600B
7ffa: 3e ff        ld   a,$FF
7ffc: 32 a4 8a     ld   ($8AA4),a
7fff: 3a 06 04     ld   a,($0000)
