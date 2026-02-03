# Cria um Bucket S3 que pode ser usado para armazenar imagens e arquivos estáticos do WordPress.
resource "aws_s3_bucket" "wordpress_assets" {
  bucket = "${var.project_name}-wordpress-assets"

  tags = {
    Name = "${var.project_name}-wordpress-assets"
    Team = "Toolbox"
  }
}

# Cria uma "Identidade" para o CloudFront.
# Isso permite dar permissão para o CloudFront ler arquivos do S3 sem deixar o bucket público para o mundo.
resource "aws_cloudfront_origin_access_identity" "wordpress" {
  comment = "OAI para ${var.project_name}"
}

resource "aws_cloudfront_distribution" "wordpress" {
  # Habilita a distribuição (ativa)
  enabled = true

  # --- ORIGEM (De onde vem o conteúdo?) ---
  # Aqui definimos que o CloudFront vai buscar os dados no nosso Load Balancer (ALB).
  origin {
    domain_name = aws_lb.wordpress.dns_name
    origin_id   = "${var.project_name}-alb-origin"

    # Configuração para acessarmos o ALB via HTTP/HTTPS
    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "http-only" # O CloudFront fala com o ALB usando apenas HTTP (interno)
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  # Esta é a regra padrão que se aplica a todas as requisições.
  default_cache_behavior {
    # Métodos HTTP permitidos (GET, POST, PUT, DELETE, etc.)
    allowed_methods = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]

    # Métodos que o CloudFront fará CACHE (geralmente só leitura)
    cached_methods = ["GET", "HEAD"]

    # O ID da origem definida acima
    target_origin_id = "${var.project_name}-alb-origin"

    # Define quais dados serão repassados para o servidor de origem (ALB/WordPress)
    forwarded_values {
      query_string = true # Envia os parâmetros da URL (ex: ?busca=x)

      # Headers que serão repassados (importante para o WordPress saber o Host original)
      headers = ["Host", "CloudFront-Forwarded-Proto"]

      cookies {
        forward = "all" # Envia todos os cookies (necessário para login do WordPress funcionar)
      }
    }

    # Força o usuário a usar HTTPS (redireciona HTTP -> HTTPS)
    viewer_protocol_policy = "redirect-to-https"
  }

  # Mesmo sem restringir nada, precisamos declarar o bloco com type "none".
  restrictions {
    geo_restriction {
      restriction_type = "none" # Sem bloqueio por país
    }
  }

  # Aqui usamos o certificado padrão do domínio cloudfront.net (*.cloudfront.net)
  viewer_certificate {
    cloudfront_default_certificate = true
  }
}
