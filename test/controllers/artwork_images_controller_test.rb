require "test_helper"

class ArtworkImagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @artwork_image = artwork_images(:one)
  end

  test "should get index" do
    get artwork_images_url
    assert_response :success
  end

  test "should get new" do
    get new_artwork_image_url
    assert_response :success
  end

  test "should create artwork_image" do
    assert_difference("ArtworkImage.count") do
      post artwork_images_url, params: { artwork_image: { artwork_id: @artwork_image.artwork_id } }
    end

    assert_redirected_to artwork_image_url(ArtworkImage.last)
  end

  test "should show artwork_image" do
    get artwork_image_url(@artwork_image)
    assert_response :success
  end

  test "should get edit" do
    get edit_artwork_image_url(@artwork_image)
    assert_response :success
  end

  test "should update artwork_image" do
    patch artwork_image_url(@artwork_image), params: { artwork_image: { artwork_id: @artwork_image.artwork_id } }
    assert_redirected_to artwork_image_url(@artwork_image)
  end

  test "should destroy artwork_image" do
    assert_difference("ArtworkImage.count", -1) do
      delete artwork_image_url(@artwork_image)
    end

    assert_redirected_to artwork_images_url
  end
end
