require "prometheus/client"
require "prometheus/client/formats/text"

class HomeController < ApplicationController
  def metrics
    content_type = Prometheus::Client::Formats::Text::CONTENT_TYPE
    render plain: Prometheus::Client::Formats::Text.marshal(Prometheus::Client.registry),
           content_type: content_type
  end
end
