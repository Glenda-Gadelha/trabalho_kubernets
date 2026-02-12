🚀 Projeto Pedidos Veloz - Cloud DevOps & Microservices
Este repositório contém a solução de modernização para a plataforma de e-commerce Loja Veloz. O objetivo é resolver problemas de indisponibilidade, falta de escalabilidade e baixa rastreabilidade através de uma arquitetura cloud-native.
+3

📋 Sumário
Arquitetura

Tecnologias

Ambiente Local (Docker Compose)

Orquestração (Kubernetes)

Observabilidade e CI/CD

Infraestrutura como Código (IaC)

🏗 Arquitetura
A aplicação foi decomposta em 4 microsserviços principais:


API Gateway: Ponto de entrada único para o tráfego.


Orders Service: Gestão de pedidos.


Payments Service: Integração com meios de pagamento.


Inventory Service: Controle de estoque.


PostgreSQL: Banco de dados relacional para persistência.


RabbitMQ: Mensageria para processamento assíncrono de eventos.

🛠 Tecnologias

Contêineres: Docker com Multi-stage builds para imagens enxutas e seguras.
+1


Orquestração: Kubernetes (K8s) para produção.
+1


CI/CD: Pipelines automatizados para build, teste e deploy.
+2


IaC: Terraform para provisionamento de infraestrutura.
+2

💻 Ambiente Local
Para subir o ambiente de desenvolvimento completo com um único comando:
+2

Bash
# Na raiz do projeto, execute:
docker-compose up -d
Nota: Os serviços estarão acessíveis através do API Gateway na porta 8080. As variáveis de ambiente estão configuradas no arquivo docker-compose.yml.

☸️ Orquestração (Kubernetes)
Os manifestos de produção estão localizados na pasta /k8s. Eles incluem:
+1


Deployments: Com limites de recursos (CPU/RAM) e réplicas para alta disponibilidade.
+1


Services: Abstração de rede para comunicação entre pods.
+1


ConfigMaps & Secrets: Gestão segura de configurações e credenciais.
+1


Probes: Configuração de liveness e readiness para auto-healing.


HPA: Escalabilidade automática baseada na demanda.
+2

Para aplicar no cluster:

Bash
kubectl apply -f k8s/
📈 Observabilidade e CI/CD

Pipeline: Configurado para realizar build, testes e publicação de imagens automaticamente.
+1


Deploy: Estratégia de Rolling Update para garantir zero downtime durante atualizações.
+1


Telemetria: Implementação conceitual de tracing distribuído com OpenTelemetry para rastrear falhas entre serviços.
+2

🏗 IaC
O arquivo terraform-skeleton.tf contém a definição da infraestrutura como código necessária para recriar o ambiente de cluster gerenciado (EKS/GKE).
+1