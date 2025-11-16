class HomeController < ApplicationController
  def metrics
    render plain: Prometheus::Client.registry.to_s
  end
end
