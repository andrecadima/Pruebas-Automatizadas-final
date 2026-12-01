Then('the carousel should be visible') do
  page.assert_selector('#carouselExampleIndicators')
end

When('I view the homepage carousel') do
  page.assert_selector('#carouselExampleIndicators')
end

When(/^I click the (next|previous) carousel button$/) do |direction|
  control, offset = direction == 'next' ? ['next', 1] : ['prev', -1]
  within('#carouselExampleIndicators') do
    find('.carousel-item.active img').hover
    images = all('.carousel-item img', minimum: 2, visible: :all).map { |image| image[:src] }
    active_image = find('.carousel-item.active img')[:src]
    @expected_carousel_image = images.fetch((images.index(active_image) + offset) % images.length)
    find("a.carousel-control-#{control}").click
  end
end

Then('the carousel image should change') do
  within('#carouselExampleIndicators') do
    page.assert_selector('.carousel-item.active img') { |image| image[:src] == @expected_carousel_image }
  end
end
