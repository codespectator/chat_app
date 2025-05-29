require "capybara/rspec"
require "rails_helper"

RSpec.feature "Registration" do
  scenario "user registers successfully" do
    visit root_path

    fill_in "user_email", with: Faker::Internet.email
    fill_in "user_password", with: (password = Faker::Internet.password(min_length: 8))
    fill_in "user_password_confirmation", with: password

    click_on "Register"

    expect(page).to have_content("General Chat")
  end
end
