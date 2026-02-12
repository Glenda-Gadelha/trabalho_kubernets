# terraform-skeleton.tf
resource "google_container_cluster" "primary" {
  name     = "loja-veloz-cluster"
  location = "us-central1"
  initial_node_count = 3
  
  # Justificativa: Cluster gerenciado para facilitar escalabilidade e monitoramento [cite: 13, 125]
}