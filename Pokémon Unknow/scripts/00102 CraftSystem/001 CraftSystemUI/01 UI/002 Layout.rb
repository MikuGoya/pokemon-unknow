module UI
  module CraftSystemUI
    module Layout
      def create_frame
        add_sprite(
          0, 0,
          $options.language == 'fr' ? 'crafting/framefr' : 'crafting/frameen'
        )
      end

      def create_box
        {
          box: add_sprite(0, 0, 'crafting/box'),
          left: add_sprite(17, 43, 'crafting/input_f'),
          right: add_sprite(151, 43, 'crafting/input_g'),
          knob: add_sprite(178, Constants::KNOB_BASE_Y, 'crafting/knob')
        }
      end
    end
  end
end
