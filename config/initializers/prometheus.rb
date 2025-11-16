require "prometheus/client"

 # Create basic Rails application metrics
 prometheus = Prometheus::Client.registry

 # HTTP request counter
 http_requests_total = Prometheus::Client::Counter.new(
  :http_requests_total,
  docstring: "Total number of HTTP requests",
  labels: [ :method, :path, :status ]
 )
 prometheus.register(http_requests_total)

 # HTTP request duration histogram
 http_request_duration_seconds = Prometheus::Client::Histogram.new(
  :http_request_duration_seconds,
  docstring: "HTTP request duration in seconds",
  labels: [ :method, :path ]
 )
 prometheus.register(http_request_duration_seconds)

 # Rails application info gauge
 rails_info = Prometheus::Client::Gauge.new(
  :rails_info,
  docstring: "Rails application information",
  labels: [ :version, :environment ]
 )
 prometheus.register(rails_info)
 rails_info.set(1, labels: { version: Rails.version, environment: Rails.env })
