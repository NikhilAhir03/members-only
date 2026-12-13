require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  test "visitors see the secrets but not who wrote them" do
    get posts_url
    assert_response :success
    assert_select ".post h2", "The cake is real"
    assert_select ".author", /anonymous member/
    assert_no_match "Alice Secret", response.body
  end

  test "members see who wrote each secret" do
    sign_in users(:bob)
    get root_url
    assert_select ".author strong", "Alice Secret"
  end

  test "visitors have to sign in before writing a secret" do
    get new_post_url
    assert_redirected_to new_user_session_url

    assert_no_difference("Post.count") do
      post posts_url, params: { post: { title: "Sneaky", body: "Not allowed" } }
    end
    assert_redirected_to new_user_session_url
  end

  test "members can post, and the post belongs to them" do
    sign_in users(:bob)
    get new_post_url
    assert_response :success

    assert_difference("Post.count") do
      post posts_url, params: { post: { title: "My secret", body: "I like pineapple on pizza." } }
    end
    assert_redirected_to posts_url
    assert_equal users(:bob), Post.order(:created_at).last.user
  end

  test "an incomplete post shows the form again with errors" do
    sign_in users(:bob)
    post posts_url, params: { post: { title: "", body: "" } }
    assert_response :unprocessable_entity
    assert_select ".alert li", "Title can't be blank"
  end
end
