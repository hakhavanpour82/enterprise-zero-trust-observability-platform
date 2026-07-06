output "master_public_ip" {
  description = "The public IP address of the K8s Master Node"
  value       = hcloud_server.master.ipv4_address
}

output "master_private_ip" {
  description = "The private network IP of the K8s Master Node"
  value       = tolist(hcloud_server.master.network)[0].ip
}

output "worker_public_ips" {
  description = "The public IP addresses of the K8s Worker Nodes"
  value       = hcloud_server.worker[*].ipv4_address
}

output "worker_private_ips" {
  description = "The private network IPs of the K8s Worker Nodes"
  value       = [for net in hcloud_server.worker[*].network : tolist(net)[0].ip]
}
