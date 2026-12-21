shared_examples_for '#finder' do |klass_or_object, conditions|
  it 'should fetch objects based on conditions' do
    pizza = klass_or_object.where(conditions).first
    expect(pizza.name).to eq('chicken golden delight')
    expect(pizza.image_url).to eq('golden.jpg')
    expect(pizza.price).to eq('4.56')
    expect(pizza.ingredients).to be_empty
    expect(pizza.ingredient_urls).to eq(['chicken.html', 'delight.html'])
  end
end
