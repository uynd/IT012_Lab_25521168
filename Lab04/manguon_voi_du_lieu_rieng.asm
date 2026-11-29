# H? tên: Nguy?n V?n Nh?t Nam - MSSV: 25521168 - M?c ?ích: B??c 3.4 – Ch?y ch??ng trình th?ng kê ?i?n n?ng v?i b? d? li?u riêng (D = 8)
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1160, 1353, 1511, 1639, 1747, 1850, 1968
         .word 2116, 2289, 2502, 2750, 3013, 3251
usage:   .space 48

.text
.globl main
main:
  la   $s0, reading
  la   $s1, usage
  addi $s2, $zero, 0
  addi $s3, $zero, 12
  addi $s4, $zero, 0
  addi $s5, $zero, -1
  addi $s6, $zero, 0
Loop:
  beq  $s2, $s3, Done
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
  j    Loop

Done:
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

  li   $v0, 10
  syscall