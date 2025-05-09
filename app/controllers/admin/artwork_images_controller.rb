module Admin
  class ArtworkImagesController < Admin::BaseController
    before_action :set_artwork_image, only: %i[ show edit update destroy deactivate reactivate]
    before_action :set_artwork, only: %i[ index new create ]

    # GET /artwork_images or /artwork_images.json
    def index
      @artwork_images = ArtworkImage.all
    end

    # GET /artwork_images/1 or /artwork_images/1.json
    def show
    end

    # GET /artwork_images/new
    def new
      @artwork_image = ArtworkImage.new
    end

    # GET /artwork_images/1/edit
    def edit
    end

    # POST /artwork_images or /artwork_images.json
    def create
      @artwork_image = ArtworkImage.new(artwork_image_params)

      respond_to do |format|
        if @artwork_image.save
          format.html do
            flash[:success] = "Artwork image created."
            redirect_to edit_admin_artwork_image_path(@artwork_image)
          end
          format.json { render :show, status: :created, location: @artwork_image }
        else
          format.html do
            flash.now[:alert] = error_message @artwork_image
            render :new, status: :unprocessable_entity
          end
          format.json { render json: @artwork_image.errors, status: :unprocessable_entity }
        end
      end
    end

    # PATCH/PUT /artwork_images/1 or /artwork_images/1.json
    def update
      respond_to do |format|
        if @artwork_image.update(artwork_image_params)
          format.html do
            flash[:success] = "Artwork image updated."
            redirect_to edit_admin_artwork_image_path(@artwork_image)
          end
          format.json { render :show, status: :ok, location: @artwork_image }
        else
          format.html do
            flash.now[:alert] = error_message @artwork_image
            render :edit, status: :unprocessable_entity
          end
          format.json { render json: @artwork_image.errors, status: :unprocessable_entity }
        end
      end
    end

    # DELETE /artwork_images/1 or /artwork_images/1.json
    def destroy
      @artwork_image.destroy!

      respond_to do |format|
        format.html { redirect_to admin_artwork_artwork_images_path(@artwork_image.artwork), status: :see_other, notice: "Artwork image destroyed." }
        format.json { head :no_content }
      end
    end

    def deactivate
      @artwork_image.deactivate
      flash[:notice] = "Artwork image deactivated."
      redirect_to admin_artwork_artwork_images_path(@artwork_image.artwork)
    end

    def reactivate
      @artwork_image.reactivate
      flash[:notice] = "Artwork reactivated."
      redirect_to admin_artwork_artwork_images_path(@artwork_image.artwork)
    end

    private

    def set_artwork_image
      @artwork_image = ArtworkImage.find(params.expect(:id))
    end

    def set_artwork
      @artwork = Artwork.find(params.expect(:artwork_id))
    end

    def artwork_image_params
      params.expect(artwork_image: [ :artwork_id, :image_file ])
    end
  end
end
