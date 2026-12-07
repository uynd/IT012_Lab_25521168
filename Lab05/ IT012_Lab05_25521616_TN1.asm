# Ho va ten: Nguyen Van Nhat Nam
# MSSV: 25521168
# Ma nguon 2 -- thu tuc tier

.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "

.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall

  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall

  # >>> dat tham so va goi tier
  add  $a0, $v0, $zero
  jal  tier
  add  $t0, $v0, $zero  # giu ket qua bac gia truoc khi syscall ghi de $v0

  # >>> in "Bac: " roi in ket qua cua tier
  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 10
  syscall

# Tham so: $a0 = dien nang (kWh)
# Gia tri tra ve: $v0 = bac gia (1..4)
# Thanh ghi su dung: $t0, $v0
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t0, $a0, 101    # neu dien nang < 101 (tuc <= 100) thi $t0 = 1
  bne  $t0, $zero, tier_1

  slti $t0, $a0, 151    # neu dien nang < 151 (tuc 101..150) thi $t0 = 1
  bne  $t0, $zero, tier_2

  slti $t0, $a0, 201    # neu dien nang < 201 (tuc 151..200) thi $t0 = 1
  bne  $t0, $zero, tier_3

  li   $v0, 4           # tu 201 tro len -> bac 4
  jr   $ra

tier_1:
  li   $v0, 1
  jr   $ra

tier_2:
  li   $v0, 2
  jr   $ra

tier_3:
  li   $v0, 3
  jr   $ra
