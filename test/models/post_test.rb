require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "needs a title, a body and an author" do
    post = Post.new
    assert_not post.valid?
    assert_includes post.errors.full_messages, "Title can't be blank"
    assert_includes post.errors.full_messages, "Body can't be blank"
    assert_includes post.errors.full_messages, "User must exist"
  end

  test "belongs to the member who wrote it" do
    assert_equal users(:alice), posts(:cake).user
  end
end
