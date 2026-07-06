terraform {
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.45"
    }
  }
}

provider "hcloud" {
  token = var.hcloud_token
}

resource "hcloud_network" "k8s_net" {
  name     = "k8s-private-network"
  ip_range = "10.0.0.0/16"
}

resource "hcloud_network_subnet" "k8s_subnet" {
  network_id   = hcloud_network.k8s_net.id
  type         = "cloud"
  network_zone = "eu-central"
  ip_range     = "10.0.1.0/24"
}

data "hcloud_ssh_key" "my_key" {
  name = "ter-to-hertzner" 
}

resource "hcloud_server" "master" {
  name        = "k8s-master"
  image       = "ubuntu-22.04"
  server_type = "cx23" 
  location    = "nbg1" 
  ssh_keys    = [data.hcloud_ssh_key.my_key.id]

  network {
    network_id = hcloud_network.k8s_net.id
    ip         = "10.0.1.10"
  }
  depends_on = [hcloud_network_subnet.k8s_subnet]
}

resource "hcloud_server" "worker" {
  count       = 2
  name        = "k8s-worker-${count.index + 1}"
  image       = "ubuntu-22.04"
  server_type = "cx23"
  location    = "nbg1"
  ssh_keys    = [data.hcloud_ssh_key.my_key.id]

  network {
    network_id = hcloud_network.k8s_net.id
    ip         = "10.0.1.${20 + count.index}"
  }
  depends_on = [hcloud_network_subnet.k8s_subnet]
}

