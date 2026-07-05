output "postgres_host" {
  value = "localhost"
}

output "postgres_port" {
  value = docker_container.postgres.ports[0].external
}

output "redis_host" {
  value = "localhost"
}

output "redis_port" {
  value = docker_container.redis.ports[0].external
}

output "qdrant_host" {
  value = "localhost"
}

output "qdrant_http_port" {
  value = docker_container.qdrant.ports[0].external
}
