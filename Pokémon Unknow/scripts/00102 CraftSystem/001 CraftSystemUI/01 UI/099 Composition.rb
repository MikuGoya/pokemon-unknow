module UI
  module CraftSystemUI
    class Composition < SpriteStack
      include Constants
      include DataProvider
      include Layout
      include Texts
      include RecipeGrid
      include RecipeDetail
      include Navigation
      
      def initialize(viewport)
        super(viewport, 0, 0, default_cache: :interface)
        
        @category_index = 0
        @recipe_index  = 0
        @scroll_row    = 0
        
        @categories = categories
        @recipes    = recipes_for(current_category)
        
        create_frame
        @ui = create_box
        create_texts
        create_recipe_grid
        @ingredient_rows = []
        
        refresh
      end
      
      def done?; true; end

      def refresh
        refresh_recipe_grid(@recipes)
        data = recipe_data(@recipes[@recipe_index])
        refresh_ingredients(data) if data
      end
      
      def current_category
        @categories[@category_index]
      end
      
      def category_name
        current_category.to_s.upcase
      end
    end
  end
end