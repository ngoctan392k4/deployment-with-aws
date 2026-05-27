####################################
# CLOUDFRONT DISTRIBUTION 
####################################

resource "aws_cloudfront_distribution" "cdn" {
  enabled = true
  default_root_object = "index.html"

  # ========================
  # S3 FRONTEND (PRIVATE)
  # ========================
  origin {
    domain_name = aws_s3_bucket.recruitment_frontend.bucket_regional_domain_name
    origin_id   = "s3-origin"

    origin_access_control_id = aws_cloudfront_origin_access_control.oac.id
  }

  # ========================
  # BACKEND (ALB VIA VPC ORIGIN)
  # ========================
  origin {
    domain_name = aws_lb.recruitment_backend_alb.dns_name
    origin_id   = "alb-origin"


    vpc_origin_config {
      vpc_origin_id          = aws_cloudfront_vpc_origin.alb_vpc_origin.id
    }
  }

  # ========================
  # FRONTEND (CACHE)
  # ========================
  default_cache_behavior {
    target_origin_id       = "s3-origin"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]

    cache_policy_id = aws_cloudfront_cache_policy.optimized.id
  }

  # ========================
  # API (NO CACHE)
  # ========================
  ordered_cache_behavior {
    path_pattern     = "/api/*"
    target_origin_id = "alb-origin"

    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS", "POST", "PUT", "DELETE", "PATCH"]
    cached_methods  = ["GET", "HEAD"]  

    cache_policy_id          = aws_cloudfront_cache_policy.no_cache.id
    origin_request_policy_id = aws_cloudfront_origin_request_policy.all_viewer.id
  }

  # ========================
  # SECURITY
  # ========================
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
    minimum_protocol_version       = "TLSv1.2_2021"
  }

  # ========================
  # SPA ERROR HANDLING
  # ========================
  custom_error_response {
    error_code            = 403
    response_code         = 200
    response_page_path    = "/index.html"
  }

  custom_error_response {
    error_code            = 404
    response_code         = 200
    response_page_path    = "/index.html"
  }
}


##################
# OAC - S3
##################

resource "aws_cloudfront_origin_access_control" "oac" {
  name                              = "recruitment-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

##################
# VPC ORIGIN
##################

resource "aws_cloudfront_vpc_origin" "alb_vpc_origin" {
  vpc_origin_endpoint_config {
    name                   = "recruitment-alb-vpc-origin"
    arn                    = aws_lb.recruitment_backend_alb.arn
    http_port              = 80
    https_port             = 443
    origin_protocol_policy = "http-only"

    origin_ssl_protocols {
      items    = ["TLSv1.2"]
      quantity = 1
    }
  }
}

##################
# CACHE
##################

resource "aws_cloudfront_cache_policy" "optimized" {
  name = "frontend-cache-policy"

  default_ttl = 3600
  max_ttl     = 86400
  min_ttl     = 0

  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

resource "aws_cloudfront_cache_policy" "no_cache" {
  name = "api-no-cache"

  default_ttl = 0
  max_ttl     = 0
  min_ttl     = 0

  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none" 
    }

    headers_config {
      header_behavior = "none"
    }

    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

resource "aws_cloudfront_origin_request_policy" "all_viewer" {
  name = "all-viewer"

  cookies_config {
    cookie_behavior = "all"
  }

  headers_config {
    header_behavior = "allViewer"
  }

  query_strings_config {
    query_string_behavior = "all"
  }
}