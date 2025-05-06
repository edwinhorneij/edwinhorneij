require "application_system_test_case"

class ArtworkImagesTest < ApplicationSystemTestCase
  setup do
    @artwork_image = artwork_images(:one)
  end

  test "visiting the index" do
    visit artwork_images_url
    assert_selector "h1", text: "Artwork images"
  end

  test "should create artwork image" do
    visit artwork_images_url
    click_on "New artwork image"

    fill_in "Artwork", with: @artwork_image.artwork_id
    click_on "Create Artwork image"

    assert_text "Artwork image was successfully created"
    click_on "Back"
  end

  test "should update Artwork image" do
    visit artwork_image_url(@artwork_image)
    click_on "Edit this artwork image", match: :first

    fill_in "Artwork", with: @artwork_image.artwork_id
    click_on "Update Artwork image"

    assert_text "Artwork image was successfully updated"
    click_on "Back"
  end

  test "should destroy Artwork image" do
    visit artwork_image_url(@artwork_image)
    click_on "Destroy this artwork image", match: :first

    assert_text "Artwork image was successfully destroyed"
  end
end
