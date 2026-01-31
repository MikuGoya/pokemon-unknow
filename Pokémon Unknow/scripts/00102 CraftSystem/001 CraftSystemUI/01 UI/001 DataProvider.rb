module UI
  module CraftSystemUI
    module DataProvider
      def categories
        [:ALL] + CraftSystem::Recipes.categories.map(&:to_sym)
      end
      
      def recipes_for(category)
        return CraftSystem.available_recipes if category == :ALL
        
        CraftSystem.available_recipes.select do |key|
          CraftSystem.recipe(key)[:category] == category
        end
      end
      
      def recipe_data(recipe)
        CraftSystem.data_craft(recipe)
      end
      
      def ingredient_valid?(item, qty)
        CraftSystem.has_item_quantity?(item, qty)
      end
    end
  end
end
