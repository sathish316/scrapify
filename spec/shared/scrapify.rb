shared_examples_for "Scrapify" do |klass_or_object|
  before do
    @pizza_url = "http://www.dominos.co.in/menuDetails_ajx.php?catgId=1"
    stub_request(:get, @pizza_url).to_return(
      status: 200,
      headers: {
        "Cache-Control" => "private, s-maxage=0, max-age=0, must-revalidate",
        "Age"           => "51592"
      },
      body: <<-HTML
      <ul class="menu_lft">
        <li>
          <a>  chicken supreme  </a><input value="chicken.jpg">
          <span class='price'>(1.23)</span>
          <span class='ingredients'>
            <ol>
              <li>contains corn</li>
              <li>contains tomato</li>
            <ol>
          </span>
          <span class='references'><ol><li></li></ol></span
        </li>
        <li>
          <a>veg<br/>supreme</a><input value="veg.jpg">
          <span class='price'>(2.34)</span>
          <span class='ingredients'>
            <ol>
              <li>contains mushroom</li>
              <li>contains jalapeno</li>
            <ol>
          </span>
          <span class='references'><ol><li></li></ol></span
        </li>
        <li>
          <a>pepperoni</a><input value="pepperoni.jpg">
          <span class='price'>(3.45)</span>
          <span class='ingredients'></span>
          <span class='references'><ol><li></li></ol></span
        </li>
        <li>
          <a>chicken golden delight</a><input value="golden.jpg">
          <span class='price'>(4.56)</span>
          <span class='ingredients'/>
          <span class='references'>
            <ol>
              <li>
                <div href='chicken.html'>chicken</div>
                <div href='delight.html'>delight</div>
              </li>
            </ol>
          </span>
        </li>
      </ul>
    HTML
    )
  end

  it "should return attribute names" do
    expect(klass_or_object.attribute_names).to eq([:name, :image_url, :price, :ingredients, :ingredient_urls])
  end

  describe "html" do
    it "should store url" do
      expect(klass_or_object.url).to eq(@pizza_url)
    end

    it "should parse html and fetch attributes using css" do
      expect(klass_or_object.name_values).to eq(['chicken supreme', "veg\nsupreme", 'pepperoni', 'chicken golden delight'])
    end

    it "should parse html and fetch attributes using xpath" do
      expect(klass_or_object.image_url_values).to eq(['chicken.jpg', 'veg.jpg', 'pepperoni.jpg', 'golden.jpg'])
    end

    it "should parse html and extract attributes using regex" do
      expect(klass_or_object.price_values).to eq(['1.23', '2.34', '3.45', '4.56'])
    end

    it "should parse html and extract multiple attributes using regex" do
      expect(klass_or_object.ingredients_values).to eq([['corn','tomato'], ['mushroom','jalapeno'], [], []])
    end

    it 'should accept block to yield attribute values' do
      expect(klass_or_object.ingredient_urls_values).to eq([[], [], [], ['chicken.html', 'delight.html']])
    end

    it "should strip content" do
      expect(klass_or_object.first.name).to eq('chicken supreme')
    end

    it "should replace br with newline" do
      expect(klass_or_object.all[1].name).to eq("veg\nsupreme")
    end

    describe "cache headers" do
      it "should return the http headers" do
        expect(klass_or_object.http_cache_header).to eq({
           "cache-control" => "private, s-maxage=0, max-age=0, must-revalidate",
           "age"           => "51592",
        })
      end
    end
  end

  describe "find" do
    it "should find element by key" do
      pizza = klass_or_object.find('pepperoni')
      expect(pizza).not_to be_nil
      expect(pizza.name).to eq('pepperoni')
      expect(pizza.image_url).to eq('pepperoni.jpg')
    end

    it "should be nil if element does not exist" do
      pizza = klass_or_object.find('mushroom')
      expect(pizza).to be_nil
    end
  end

  describe "first" do
    it "should fetch first matching element" do
      first_pizza = klass_or_object.first
      expect(first_pizza.name).to eq('chicken supreme')
      expect(first_pizza.image_url).to eq('chicken.jpg')
    end
  end

  describe "last" do
    it "should fetch last matching element" do
      last_pizza = klass_or_object.last
      expect(last_pizza.name).to eq("chicken golden delight")
      expect(last_pizza.image_url).to eq('golden.jpg')
    end
  end

  describe "all" do
    it "should fetch all objects" do
      pizzas = klass_or_object.all
      expect(pizzas.size).to eq(4)
      expect(pizzas.map(&:name)).to eq(['chicken supreme', "veg\nsupreme", 'pepperoni', 'chicken golden delight'])
      expect(pizzas.map(&:image_url)).to eq(['chicken.jpg', 'veg.jpg', 'pepperoni.jpg', 'golden.jpg'])
    end
  end

  describe "count" do
    it "should return number of matching elements" do
      expect(klass_or_object.count).to eq(4)
    end
  end

  describe "attributes" do
    it "should return attributes hash" do
      first_pizza = klass_or_object.first
      expect(first_pizza.attributes).to eq({
        name: "chicken supreme",
        image_url: "chicken.jpg",
        price: '1.23',
        ingredients: ['corn', 'tomato'],
        ingredient_urls: []
      })
    end
  end

  describe "to_json" do
    it "should convert attributes to json" do
      first_pizza = klass_or_object.first
      expect(first_pizza.to_json).to eq({
        name: "chicken supreme",
        image_url: "chicken.jpg",
        price: '1.23',
        ingredients: ['corn', 'tomato'],
        ingredient_urls: []
      }.to_json)
    end

    it "should convert array to json" do
      pizzas = klass_or_object.all
      expect(pizzas.to_json).to eq([
        {name: "chicken supreme", image_url: "chicken.jpg", price: '1.23', ingredients: ['corn', 'tomato'], :ingredient_urls => []},
        {name: "veg\nsupreme", image_url: "veg.jpg", price: '2.34', ingredients: ['mushroom', 'jalapeno'], :ingredient_urls => []},
        {name: "pepperoni", image_url: "pepperoni.jpg", price: '3.45', ingredients: [], :ingredient_urls => []},
        {name: "chicken golden delight", image_url: "golden.jpg", price: '4.56', ingredients: [], :ingredient_urls => ['chicken.html', 'delight.html']},
      ].to_json)
    end
  end

  it_behaves_like '#finder', klass_or_object, :name => 'chicken golden delight'
  it_behaves_like '#finder', klass_or_object, :image_url => 'golden.jpg'
  it_behaves_like '#finder', klass_or_object, :price => '4.56'
  it_behaves_like '#finder', klass_or_object, :ingredient_urls => ['chicken.html', 'delight.html']
  it_behaves_like '#finder', klass_or_object, :name => 'chicken golden delight', :image_url => 'golden.jpg', :price => '4.56', :ingredient_urls => ['chicken.html', 'delight.html']

  it 'should return empty array if object is not found' do
    expect(klass_or_object.where(:name => 'does not exist')).to be_empty
  end

  it 'should throw exception if attribute is not defined' do
    expect {
      klass_or_object.where(:some_attribute => 'chicken golden delight')
    }.to raise_error(Scrapify::AttributeDoesNotExist)
  end
end
