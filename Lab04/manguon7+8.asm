# H? tên: Nguy?n V?n Nh?t Nam - MSSV: 25521168 - M?c ?ích: B??c 3.3 – Tính ?i?n n?ng t?ng tháng, t?ng ?i?n n?ng c? n?m và tìm tháng tiêu th? cao nh?t
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48

.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
  addi $s4, $zero, 0    # $s4 = tong dien nang = 0
  addi $s5, $zero, -1   # $s5 = dien nang lon nhat (khoi tao -1)
  addi $s6, $zero, 0    # $s6 = thang co dien nang lon nhat
Loop:
  beq  $s2, $s3, Done   # thoat neu i == n

  sll  $t1, $s2, 2      # $t1 = 4 * i
  add  $t2, $s0, $t1    # $t2 = dia chi reading[i]
  lw   $t3, 0($t2)      # $t3 = reading[i]
  lw   $t4, 4($t2)      # $t4 = reading[i+1]
  sub  $t5, $t4, $t3    # $t5 = dien nang thang i+1

  add  $t6, $s1, $t1    # $t6 = dia chi usage[i]
  sw   $t5, 0($t6)      # usage[i] = $t5

  # Cong don tong dien nang vao $s4
  add  $s4, $s4, $t5

  # Kiem tra va cap nhat thang cao nhat ($t5 > $s5)
  slt  $t7, $s5, $t5    # $t7 = 1 neu $s5 < $t5
  beq  $t7, $zero, PrintMonth
  add  $s5, $t5, $zero  # Cap nhat max = $t5
  addi $s6, $s2, 1      # Cap nhat thang max = i + 1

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
  # In "Tong: <$s4>\n"
  li   $v0, 4
  la   $a0, mt
  syscall

  li   $v0, 1
  add  $a0, $s4, $zero
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  # In "Thang cao nhat: <$s6> (<$s5>)\n"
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