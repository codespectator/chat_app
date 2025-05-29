require "capybara/rspec"
require "rails_helper"

RSpec.feature "Authentication" do
  let(:user) { create(:user) }

  scenario "user signs in successfully" do
    visit login_path

    fill_in "email", with: user.email
    fill_in "password", with: user.password

    click_on "Sign in"

    expect(page).to have_content("General Chat")
  end
end
