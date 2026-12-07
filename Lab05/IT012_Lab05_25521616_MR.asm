# Ho va ten: Nguyen Van Nhat Nam
# MSSV: 25521168
# Mo rong -- Tinh tong mang bang de quy

.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
msg:       .asciiz "Tong de quy: "
nl:        .asciiz "\n"

.text
.globl main
main:
  la   $a0, usage_arr
  li   $a1, 12
  jal  sum_rec

  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

# Tham so: $a0 = dia chi phan tu dau, $a1 = so phan tu n
# Gia tri tra ve: $v0 = tong n phan tu
# Thanh ghi su dung: $ra, $s0, $a0, $a1, $v0
sum_rec:
  addi $sp, $sp, -8     # cap phat khung 8 byte
  sw   $ra, 4($sp)      # cat dia chi tro ve
  sw   $s0, 0($sp)      # cat $s0 de giu gia tri phan tu dau

  beq  $a1, $zero, base_case

  lw   $s0, 0($a0)      # $s0 = arr[0]
  addi $a0, $a0, 4      # tro toi phan tu tiep theo
  addi $a1, $a1, -1     # n = n - 1
  jal  sum_rec          # goi de quy tinh tong n - 1 phan tu con lai

  add  $v0, $s0, $v0    # ket qua = arr[0] + sum_rec(arr + 1, n - 1)
  j    end_rec

base_case:
  li   $v0, 0           # n == 0 -> tra ve 0

end_rec:
  lw   $s0, 0($sp)      # khoi phuc $s0
  lw   $ra, 4($sp)      # khoi phuc $ra
  addi $sp, $sp, 8      # giai phong khung
  jr   $ra
