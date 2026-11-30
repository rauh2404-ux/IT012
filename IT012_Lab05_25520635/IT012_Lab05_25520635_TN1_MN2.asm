#Ho va Ten: Nguyen Cong Hung - MSSV: 25520635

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
  addi $a0, $v0, 0	# $a0 = kWh
  jal tier	# goi tier, bac tra ve trong $v0
  addi $t0, $v0, 0
  # >>> in "Bac: " roi in ket qua cua tier
  li $v0, 4
  la $a0, msg
  syscall
  
  li $v0, 1
  addi $a0, $t0, 0
  syscall
  
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  slti $t1, $a0, 101
  bne $t1, $0, bac1
  
  slti $t1, $a0, 151
  bne $t1, $0, bac2
  
  slti $t1, $a0, 201
  bne $t1, $0, bac3
  
  li $v0, 4
  jr   $ra
  
bac1:
	li $v0, 1
	jr $ra
bac2:
	li $v0, 2
	jr $ra
bac3:
	li $v0, 3
	jr $ra

