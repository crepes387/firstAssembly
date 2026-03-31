;Assembly pertama

JMP START
;data
;code
START: NOP

IN 00H ;input pada port 00H auto ke accumulator
STC ;set carry sebelumnya menjadi 1
CMC ;complement carry menjadi 0
RAL ;rotate accumulator dengan carry sebelumnya (0) 
OUT 01H ;output accumulator pada port 01H

;percobaan kedua pada port yang berbeda
IN 03H ;input pada port 03H
STC
CMC
RAL 
OUT 04H ;output pada port 04H

;RAL bekerja dengan cara memutar kode biner ke kiri, serta kode paling kiri dipindah
;menuju carry dan kode paling kanan di isi dengan carry sebelumnya
;dengan membuat carry sebelumnya menjadi 0 secara paten
;membuat RAL seakan bekerja seperti operasi bitwise geser ke kiri pada python

HLT
