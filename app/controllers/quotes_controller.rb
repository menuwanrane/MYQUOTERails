class QuotesController < ApplicationController
  before_action :set_quote, only: %i[ show edit update destroy ]
  before_action :require_login, except: [:index, :show]

  # GET /quotes or /quotes.json
  def index
    if logged_in?
      # Show user's own quotes plus public quotes from others
      @quotes = Quote.where("user_id = ? OR is_public = ?", current_user.id, true)
    else
      # Show only public quotes to non-logged-in users
      @quotes = Quote.where(is_public: true)
    end
  end

  # GET /quotes/1 or /quotes/1.json
  def show
  end

  # GET /quotes/new
  def new
    @quote = Quote.new
    @quote.build_philosopher # CRITICAL: Build the philosopher association
    4.times { @quote.quote_categories.build } # KEEP: 4 category fields
  end

  # GET /quotes/1/edit
  def edit
    (4 - @quote.quote_categories.size).times { @quote.quote_categories.build }
    @quote.build_philosopher if @quote.philosopher.nil?
  end

  # POST /quotes or /quotes.json
  def create
    @quote = Quote.new(quote_params)

    if @quote.quote_categories.any?
      valid_categories = @quote.quote_categories.reject(&:marked_for_destruction?)
      @quote.category_id = valid_categories.first.category_id if valid_categories.any?
    end

    respond_to do |format|
      if @quote.save
        format.html { redirect_to quote_url(@quote), notice: "Quote was successfully created." }
        format.json { render :show, status: :created, location: @quote }
      else
        (4 - @quote.quote_categories.size).times { @quote.quote_categories.build }
        @quote.build_philosopher if @quote.philosopher.nil?
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quotes/1 or /quotes/1.json
  def update
    respond_to do |format|
      if @quote.update(quote_params)
        format.html { redirect_to quote_url(@quote), notice: "Quote was successfully updated." }
        format.json { render :show, status: :ok, location: @quote }
      else
        (4 - @quote.quote_categories.size).times { @quote.quote_categories.build }
        @quote.build_philosopher if @quote.philosopher.nil?
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quotes/1 or /quotes/1.json
  def destroy
    @quote.destroy
    respond_to do |format|
      format.html { redirect_to quotes_url, notice: "Quote was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_quote
    @quote = Quote.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def quote_params
    params.require(:quote).permit(
      :quote_text, 
      :comment, 
      :year_publication, # was :publication_year
      :is_public, 
      :user_id,
      philosopher_attributes: [
        :id, 
        :fname, # was :ps_fname
        :lname, # was :ps_lname
        :b_year, # was :birth_year
        :d_year, # was :death_year
        :sh_biography # was :bio
      ],
      quote_categories_attributes: [
        :id, 
        :category_id, 
        :_destroy
      ]
    )
  end
end
