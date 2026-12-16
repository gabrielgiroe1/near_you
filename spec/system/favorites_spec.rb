require "rails_helper"

RSpec.describe "Favorites", type: :system do
  let(:user) { create(:user) }
  let(:provider) { create(:provider) }

  before do
    sign_in user
  end

  it "shows empty state when no favorites", js: false do
    visit favorites_path
    puts "app_host: #{Capybara.app_host.inspect}"
    puts "default_host: #{Capybara.default_host.inspect}"
    puts "server_host: #{Capybara.server_host.inspect}"
    puts "server_port: #{Capybara.server_port.inspect}"
    puts "favorites_path: #{favorites_path.inspect}"
    puts "current_url: #{page.current_url.inspect}"
    expect(page).to have_content("No favorites yet")
  end

  it "displays favorites when present" do
    create(:favorite, user: user, provider: provider)
    visit favorites_path
    expect(page).to have_content("Your Favorites")
    expect(page).to have_content(provider.name)
  end

  # JavaScript test moved to request spec for better performance

  it "requires authentication" do
    sign_out user
    visit favorites_path
    expect(page).to have_current_path(new_user_session_path)
  end
end
