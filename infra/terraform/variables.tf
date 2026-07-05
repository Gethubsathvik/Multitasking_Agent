variable "postgres_user" {
  type    = string
  default = "amap_user"
}

variable "postgres_password" {
  type    = string
  default = "amap_password"
  sensitive = true
}

variable "postgres_db" {
  type    = string
  default = "amap_db"
}

variable "postgres_port" {
  type    = number
  default = 5432
}

variable "redis_port" {
  type    = number
  default = 6379
}

variable "qdrant_port" {
  type    = number
  default = 6333
}

variable "qdrant_http_port" {
  type    = number
  default = 6334
}
