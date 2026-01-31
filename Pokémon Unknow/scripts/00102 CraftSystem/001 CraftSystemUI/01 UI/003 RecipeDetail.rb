module UI
  module CraftSystemUI
    module RecipeDetail
      IngredientRow = Struct.new(:box, :icon, :valid, :name, :qty)

      def clear_ingredients
        return unless @ingredient_rows

        @ingredient_rows.each do |row|
          row.each { |sprite| sprite&.dispose }
        end

        @ingredient_rows.clear
      end

      def rebuild_ingredients(ingredients)
        @ingredient_rows&.each do |row|
          row.each(&:dispose)
        end

        @ingredient_rows = ingredients.map.with_index do |(item, qty), i|
          y = 73 + i * 33
          row = IngredientRow.new

          row.box   = add_sprite(194, y, 'crafting/box_ing')
          row.icon  = add_sprite(193, y - 1, :NO_INITIAL_IMAGE, type: ItemSprite)
          row.valid = add_sprite(304, y - 2, '')

          row.name = with_font(20) { add_text(225, y, 66, 30, '', 0, color: 10) }
          row.qty  = with_font(20) { add_text(287, y, 19, 30, '', 1, color: 10) }

          row
        end
      end

      def refresh_ingredients(data)
        ingredients = data[:ingredients].to_a
        rebuild_ingredients(ingredients) if @ingredient_rows.size != ingredients.size

        @ingredient_rows.each_with_index do |row, i|
          item, qty = ingredients[i]
          row.icon.data = item
          row.valid.set_bitmap(
            ingredient_valid?(item, qty) ? 'crafting/valid' : 'crafting/invalid',
            :interface
          )

          row.name.text = data_item(item).exact_name
          row.qty.text  = "x#{qty}"
        end
      end
    end
  end
end
