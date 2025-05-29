require "capybara/rspec"
require "rails_helper"

Capybara.javascript_driver = :selenium_chrome_headless

RSpec.feature "Messaging" do
  let(:user) { create(:user) }

  before do
    visit login_path
    fill_in "email", with: user.email
    fill_in "password", with: user.password
    click_on "Sign in"
  end

  scenario "user posts a new message", :js do
    fill_in "message_content", with: "This is a new message"
    click_on "Comment"

    expect(page).to have_content("This is a new message")
  end

  scenario "user posts a blank message", :js do
    expect { click_on "Comment" }.not_to change(Message.all, :count)
  end
end
