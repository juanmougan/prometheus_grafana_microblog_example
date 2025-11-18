require "prometheus/middleware/collector"

Rails.application.middleware.use Prometheus::Middleware::Collector
