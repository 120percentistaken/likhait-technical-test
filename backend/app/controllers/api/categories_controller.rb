class Api::CategoriesController < ApplicationController
  # Returns all categories sorted alphabetically
  def index
    categories = Category.order(:name)
    render json: categories
  end

  # Added! Creates a new category with the provided name
 def create
  category = Category.new(category_params)

  if category.save
    render json: category, status: :created
  else
    render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
  end
rescue ActiveRecord::RecordNotUnique
  # Added! Handle duplicate category name with a friendly error message
  render json: { errors: ["Category name already exists"] }, status: :unprocessable_entity
end

  private

  # Only allow the name parameter to prevent mass assignment vulnerabilities
  def category_params
    params.require(:category).permit(:name)
  end
end