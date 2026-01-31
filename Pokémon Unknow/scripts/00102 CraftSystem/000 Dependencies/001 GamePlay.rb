module GamePlay
  class << self
    attr_accessor :craft_system_class
    
    def open_craft_system_ui
      current_scene.call_scene(craft_system_class)
    end
  end
end

# GamePlay.open_craft_system_ui 