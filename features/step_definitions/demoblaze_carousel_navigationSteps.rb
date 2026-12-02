Given('the carousel is paused on {string}') do |slide|
  within('#carouselExampleIndicators') do
    find('.carousel-item.active img') { |image| image[:alt] == slide }.hover
  end
end

When('I select slide {int} on the carousel') do |slide_number|
  within('#carouselExampleIndicators') do
    find("li[data-slide-to='#{slide_number - 1}']").click
  end
end

When('I select {string} on the carousel') do |label|
  control = {'Next' => 'next', 'Previous' => 'prev'}.fetch(label)
  within('#carouselExampleIndicators') { find("a[data-slide='#{control}']").click }
end

When('I go back once {string} is visible on the carousel') do |slide|
  within('#carouselExampleIndicators') do
    find('.carousel-item.active img') { |image| image[:alt] == slide }
    find('a[data-slide="prev"]').click
  end
end

Then('the carousel displays {string}') do |slide|
  within('#carouselExampleIndicators') do
    page.assert_selector('.carousel-item.active img') { |image| image[:alt] == slide }
  end
end
