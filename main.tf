#определяем id, имя ВМ, целевой сервер и ресурсы ВМ.
resource "proxmox_vm_qemu" "testvm" {
  vmid             = 180
 name             = "test-fedorov"
 target_node      = "pve"
 agent            = 1
 cores            = 2
 memory           = 8192
 clone            = "fedorov-ubuntu-template" #выбираем, с какого темплейта клонируем
 full_clone       = true
 scsihw           = "virtio-scsi-single"
 vm_state         = "running"
 automatic_reboot = true

 cicustom   = "vendor=local:snippets/qemu-guest-agent.yml" #этот момент описан по ссылке выше, если вкратце - мы передаём команды, которые будут введены после старта склонированной ВМ
 ciupgrade  = true
 nameserver = ""
 ipconfig0  = "ip=192.168.0.180/24,gw=192.168.0.1"
 skip_ipv6  = true
 ciuser     = "ilya"
 cipassword = "123"
 
#эта секция не используется, нужна для защиты ВМ от случайного удаления при использовании командной строки terraform
 # lifecycle {
 #   prevent_destroy = true
 # }

 serial {
   id = 0
 }

 network {
   id     = 0
   bridge = "vmbr0"
   model  = "virtio"
 }

}
