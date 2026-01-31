module GamePlay
  class CraftSystemUI < BaseCleanUpdate
    def initialize
      super()
      @running = true
    end

    def update_graphics
      @base_ui.update_background_animation
      @composition.update
    end

    private

    def create_graphics
      super
      create_base_ui
      create_composition
      Graphics.sort_z
    end

    def create_base_ui
      @base_ui = UI::GenericBase.new(@viewport, button_texts)
      @base_ui.ctrl
    end

    def button_texts
      [ nil,
        nil,
        'Select',
        'Quit'
      ]
    end

    def create_composition
      @composition = UI::CraftSystemUI::Composition.new(@viewport)
    end
  end
end

GamePlay.craft_system_class = GamePlay::CraftSystemUI