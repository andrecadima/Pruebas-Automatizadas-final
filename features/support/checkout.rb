module DemoblazeCheckout
  FIELDS = {
    'Name' => 'name',
    'Country' => 'country',
    'City' => 'city',
    'Credit Card' => 'card',
    'Month' => 'month',
    'Year' => 'year'
  }.freeze

  def fill_purchase_form(data)
    within(find_open_modal('#orderModal')) do
      FIELDS.each { |label, field_id| fill_in(field_id, with: data.fetch(label)) }
    end
  end
end

World(DemoblazeCheckout)
