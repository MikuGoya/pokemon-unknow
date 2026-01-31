module UI
  module CraftSystemUI
    module Texts
      def create_texts
        @text_ingredient = add_text(191, 37, 122, 24, 'INGREDIENTS', 1, color: 10)
        @text_category   = add_text(7, 37, 166, 24, category_name, 1, color: 10)
      end

      def update_category_text
        @text_category.text = category_name
      end
    end
  end
end
