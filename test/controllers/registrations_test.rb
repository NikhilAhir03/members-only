require "test_helper"

class RegistrationsTest < ActionDispatch::IntegrationTest
  test "the sign up form asks for a name" do
    get new_user_registration_url
    assert_response :success
    assert_select "input[name='user[name]']"
  end

  test "signing up saves the name and signs the member in" do
    assert_difference("User.count") do
      post user_registration_url, params: {
        user: { name: "Carol", email: "carol@example.com", password: "password123", password_confirmation: "password123" }
      }
    end
    assert_equal "Carol", User.find_by(email: "carol@example.com").name

    follow_redirect!
    assert_select ".site-header strong", "Carol"
  end
end
