require 'spec_helper'
require 'test_models'

RSpec.describe Jsonify do
  before do
    ::Pizza.stubs(:http_cache_header).returns("cache-control" => "private")
    ::Pizza.stubs(:all).returns([])
  end

  it "should find all objects and convert to json for index url" do
    pizzas = [{name: 'cheese'}, {name: 'chicken'}]
    ::Pizza.expects(:all).returns(pizzas)

    jsonify = Jsonify.new('/pizzas', ::Pizza)
    status, header, response = jsonify.call('REQUEST_PATH' => '/pizzas')

    expect(status).to eq(200)
    expect(header['Content-Type']).to eq('application/json')
    expect(response.first).to eq(pizzas.to_json)
  end

  it "should find object by id and convert to json for show url" do
    pizza = {name: 'cheese'}
    ::Pizza.expects(:find).with('cheese').returns(pizza)

    jsonify = Jsonify.new('/pizzas', ::Pizza)
    status, header, response = jsonify.call('REQUEST_PATH' => '/pizzas/cheese')

    expect(status).to eq(200)
    expect(header['Content-Type']).to eq('application/json')
    expect(response.first).to eq(pizza.to_json)
  end

  it "should forward the http cache headers" do
    ::Pizza.expects(:http_cache_header).returns("cache-control"=>"private")

    jsonify = Jsonify.new('/pizzas', ::Pizza)
    _status, header, _response = jsonify.call('REQUEST_PATH' => '/pizzas')
    expect(header['cache-control']).to eq("private")
  end
end
