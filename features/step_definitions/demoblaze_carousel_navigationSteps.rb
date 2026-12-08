module DemoblazeFeaturedImages
  IMAGE_FILES = { 'Samsung' => 'Samsung1.jpg', 'Nexus' => 'nexus1.jpg', 'iPhone' => 'iphone1.jpg' }.freeze
  ARROWS = { 'right' => 'next', 'left' => 'prev' }.freeze

  def visible_featured_image(brand)
    filename = IMAGE_FILES.fetch(brand)
    find("#carouselExampleIndicators .carousel-item.active img[src$='#{filename}']") do |image|
      page.evaluate_script('arguments[0].complete && arguments[0].naturalWidth > 0', image)
    end
  end

  def click_featured_image_arrow(direction)
    control = ARROWS.fetch(direction)
    find("#carouselExampleIndicators a[data-slide='#{control}']").click
  end
end

World(DemoblazeFeaturedImages)

Given('I am viewing the {string} image in the featured area') do |brand|
  visible_featured_image(brand).hover
end

When('I select image {int} using the indicators below the featured images') do |image_number|
  within('#carouselExampleIndicators') do
    find("li[data-slide-to='#{image_number - 1}']").click
  end
end

When('I click the {word} arrow beside the featured images') do |direction|
  click_featured_image_arrow(direction)
end

When('I click the left arrow once I see the {string} image') do |brand|
  visible_featured_image(brand)
  click_featured_image_arrow('left')
end

Then('I see the {string} image in the featured area') do |brand|
  visible_featured_image(brand)
end
