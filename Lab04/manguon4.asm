# H? tên: Nguy?n V?n Nh?t Nam - MSSV: 25521168 - M?c ?ích: Mã ngu?n 4 – Quan sát cách trình h?p d?ch m? r?ng l?nh gi? r? nhánh
.text
.globl main
main:
  addi $t0, $zero, 90
  addi $t1, $zero, 100
  blt  $t0, $t1, Nho    # ??i thành bge $t0, $t1, Nho ? l?n ch?y th? 2
  addi $t2, $zero, 1
Nho:
  li   $v0, 10
  syscall