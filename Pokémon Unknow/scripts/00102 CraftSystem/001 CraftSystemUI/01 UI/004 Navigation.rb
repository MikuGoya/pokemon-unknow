module UI
  module CraftSystemUI
    module Navigation
      def move(delta)
        return if @recipes.empty?

        @recipe_index = (@recipe_index + delta).clamp(0, @recipes.size - 1)
        adjust_scroll
        refresh   # 🔥 MANQUANT
      end

      def move_left  = move(-1)
      def move_right = move(1)
      def move_up    = move(-Constants::GRID_COLS)
      def move_down  = move(Constants::GRID_COLS)

      def previous_category
        @category_index = (@category_index - 1) % @categories.size
        refresh_category
      end

      def next_category
        @category_index = (@category_index + 1) % @categories.size
        refresh_category
      end

      def refresh_category
        clear_ingredients

        update_category_text

        @recipes = recipes_for(current_category)

        @recipe_index = 0
        @scroll_row   = 0

        @recipe_slots.each do |slot|
          slot[:sprite]&.dispose
          slot[:sprite] = nil
        end

        create_recipe_grid

        refresh
      end

      def adjust_scroll
        total_rows = (@recipes.size.to_f / Constants::GRID_COLS).ceil
        row = @recipe_index / Constants::GRID_COLS

        if row < @scroll_row
          @scroll_row = row
        elsif row >= @scroll_row + Constants::GRID_ROWS
          @scroll_row = [row - Constants::GRID_ROWS + 1, total_rows - Constants::GRID_ROWS].max
        end

        @scroll_row = [@scroll_row, 0].max
      end
    end
  end
end
