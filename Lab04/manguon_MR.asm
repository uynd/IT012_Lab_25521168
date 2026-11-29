# H? tên: Nguy?n V?n Nh?t Nam - MSSV: 25521168 - M?c ?ích: Bài t?p m? r?ng – Th?ng kê ?i?n n?ng và ??m s? tháng theo t?ng b?c giá ?i?n
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
mb:      .asciiz "Bac "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0

.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
  addi $s4, $zero, 0    # $s4 = tong dien nang
  addi $s5, $zero, -1   # $s5 = dien nang cao nhat
  addi $s6, $zero, 0    # $s6 = thang cao nhat

Loop1:
  beq  $s2, $s3, DoneLoop1
  sll  $t1, $s2, 2
  add  $t2, $s0, $t1
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3

  add  $t6, $s1, $t1
  sw   $t5, 0($t6)
  add  $s4, $s4, $t5

  slt  $t7, $s5, $t5
  beq  $t7, $zero, PrintMonth
  add  $s5, $t5, $zero
  addi $s6, $s2, 1

PrintMonth:
  li   $v0, 4
  la   $a0, m1
  syscall
  addi $t7, $s2, 1
  li   $v0, 1
  add  $a0, $t7, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $t5, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  addi $s2, $s2, 1
  j    Loop1

DoneLoop1:
  # In Tong va Thang cao nhat
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 4
  la   $a0, mm
  syscall
  li   $v0, 1
  add  $a0, $s6, $zero
  syscall
  li   $v0, 4
  la   $a0, lp
  syscall
  li   $v0, 1
  add  $a0, $s5, $zero
  syscall
  li   $v0, 4
  la   $a0, rp
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  # >>> Duyet mang usage va dem so thang theo bac vao mang cnt
  la   $s7, cnt         # $s7 = dia chi nen mang cnt
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang

LoopCnt:
  beq  $s2, $s3, DoneCnt
  sll  $t1, $s2, 2
  add  $t2, $s1, $t1    # $t2 = dia chi usage[i]
  lw   $t3, 0($t2)      # $t3 = usage[i] (dien nang thang i+1)

  slti $t0, $t3, 101
  bne  $t0, $zero, Tier1

  slti $t0, $t3, 151
  bne  $t0, $zero, Tier2

  slti $t0, $t3, 201
  bne  $t0, $zero, Tier3

  addi $t4, $zero, 3    # Bac 4 -> chi so 3 trong mang cnt
  j    UpdateCnt

Tier1:
  addi $t4, $zero, 0    # Bac 1 -> chi so 0 trong mang cnt
  j    UpdateCnt

Tier2:
  addi $t4, $zero, 1    # Bac 2 -> chi so 1 trong mang cnt
  j    UpdateCnt

Tier3:
  addi $t4, $zero, 2    # Bac 3 -> chi so 2 trong mang cnt

UpdateCnt:
  sll  $t4, $t4, 2      # $t4 = 4 * (bac - 1)
  add  $t5, $s7, $t4    # $t5 = dia chi cnt[bac - 1]
  lw   $t6, 0($t5)      # doc gia tri hien tai cua cnt[bac - 1]
  addi $t6, $t6, 1      # tang them 1
  sw   $t6, 0($t5)      # luu lai vao cnt[bac - 1]

  addi $s2, $s2, 1
  j    LoopCnt

DoneCnt:
  # >>> In 4 dong "Bac <k>: <so thang>"
  addi $s2, $zero, 0    # k = 0
  addi $s3, $zero, 4    # 4 bac

LoopPrintCnt:
  beq  $s2, $s3, Exit
  li   $v0, 4
  la   $a0, mb
  syscall

  addi $t1, $s2, 1      # $t1 = k + 1 (Bac 1..4)
  li   $v0, 1
  add  $a0, $t1, $zero
  syscall

  li   $v0, 4
  la   $a0, m2
  syscall

  sll  $t2, $s2, 2
  add  $t2, $s7, $t2
  lw   $a0, 0($t2)      # $a0 = cnt[k]
  li   $v0, 1
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  addi $s2, $s2, 1
  j    LoopPrintCnt

Exit:
  li   $v0, 10
  syscall