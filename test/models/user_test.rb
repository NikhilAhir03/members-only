require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "needs a name, an email and a password" do
    user = User.new
    assert_not user.valid?
    assert_includes user.errors.full_messages, "Name can't be blank"
    assert_includes user.errors.full_messages, "Email can't be blank"
    assert_includes user.errors.full_messages, "Password can't be blank"
  end

  test "is valid with all of them" do
    assert User.new(name: "Carol", email: "carol@example.com", password: "password123").valid?
  end
end
