terraform {
  required_version = ">= 1.5.0"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 2.23.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "amap_network" {
  name = "amap_network"
}

resource "docker_volume" "postgres_data" {
  name = "amap_postgres_data"
}

resource "docker_volume" "redis_data" {
  name = "amap_redis_data"
}

resource "docker_volume" "qdrant_data" {
  name = "amap_qdrant_data"
}

resource "docker_container" "postgres" {
  image = "postgres:15-alpine"
  name  = "amap_postgres"
  restart = "always"

  env = [
    "POSTGRES_USER=amap_user",
    "POSTGRES_PASSWORD=amap_password",
    "POSTGRES_DB=amap_db"
  ]

  ports {
    internal = 5432
    external = 5432
  }

  volumes {
    host_path      = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }

  networks_advanced {
    name = docker_network.amap_network.name
  }
}

resource "docker_container" "redis" {
  image = "redis:7-alpine"
  name  = "amap_redis"
  restart = "always"

  ports {
    internal = 6379
    external = 6379
  }

  volumes {
    host_path      = docker_volume.redis_data.name
    container_path = "/data"
  }

  networks_advanced {
    name = docker_network.amap_network.name
  }
}

resource "docker_container" "qdrant" {
  image = "qdrant/qdrant:latest"
  name  = "amap_qdrant"
  restart = "always"

  ports {
    internal = 6333
    external = 6333
  }

  ports {
    internal = 6334
    external = 6334
  }

  volumes {
    host_path      = docker_volume.qdrant_data.name
    container_path = "/qdrant/storage"
  }

  networks_advanced {
    name = docker_network.amap_network.name
  }
}
