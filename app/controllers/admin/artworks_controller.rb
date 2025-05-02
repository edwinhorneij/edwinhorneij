module Admin
  class ArtworksController < Admin::BaseController
    before_action :set_artwork, only: %i[ edit update destroy ]

    # GET /artworks or /artworks.json
    def index
      @artworks = Artwork.all
    end

    # GET /artworks/new
    def new
      @artwork = Artwork.new
    end

    # GET /artworks/1/edit
    def edit
    end

    # POST /artworks or /artworks.json
    def create
      @artwork = Artwork.new(artwork_params)

      respond_to do |format|
        if @artwork.save
          format.html { redirect_to edit_admin_artwork_path(@artwork), notice: "Artwork created." }
          format.json { render :show, status: :created, location: @artwork }
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @artwork.errors, status: :unprocessable_entity }
        end
      end
    end

    # PATCH/PUT /artworks/1 or /artworks/1.json
    def update
      respond_to do |format|
        if @artwork.update(artwork_params)
          format.html { redirect_to edit_admin_artwork_path(@artwork), notice: "Artwork updated." }
          format.json { render :show, status: :ok, location: @artwork }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @artwork.errors, status: :unprocessable_entity }
        end
      end
    end

    # DELETE /artworks/1 or /artworks/1.json
    def destroy
      @artwork.destroy!

      respond_to do |format|
        format.html { redirect_to admin_artworks_path, status: :see_other, notice: "Artwork destroyed." }
        format.json { head :no_content }
      end
    end

    private
    # Use callbacks to share common setup or constraints between actions.
    def set_artwork
      @artwork = Artwork.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def artwork_params
      params.expect(artwork: [ :title, :creation_date, :notes ])
    end
  end
end
