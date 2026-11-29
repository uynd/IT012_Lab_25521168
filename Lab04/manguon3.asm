# H? tên: Nguy?n V?n Nh?t Nam - MSSV: 25521168 - M?c ?ích: Mã ngu?n 3 – Ki?m tra c?u trúc r? nhánh if / else
.text
.globl main
main:
  addi $s0, $zero, 4    # i = 4
  addi $s1, $zero, 4    # j = 4 (??i thành 5 ? tr??ng h?p 2)
  addi $s2, $zero, 10   # g = 10
  addi $s3, $zero, 3    # h = 3
  bne  $s0, $s1, Else   # neu i != j thi nhay den Else
  add  $s4, $s2, $s3    # f = g + h
  j    Exit
Else:
  sub  $s4, $s2, $s3    # f = g - h
Exit:
  li   $v0, 10
  syscall