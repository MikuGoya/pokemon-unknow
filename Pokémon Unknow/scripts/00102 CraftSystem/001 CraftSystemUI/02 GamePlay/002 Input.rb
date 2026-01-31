module GamePlay
  class CraftSystemUI
    AIU_KEY2METHOD = {
      A: :action_a,
      B: :action_b,
      L: :action_l,
      R: :action_r,
      F: :action_l,
      G: :action_r,
      UP: :action_up,
      DOWN: :action_down,
      LEFT: :action_left,
      RIGHT: :action_right
    }

    ACTIONS = %i[action_a, action_a, action_a, action_b]

    def update_inputs
      return false unless @composition.done?
      return false unless automatic_input_update(AIU_KEY2METHOD)
    end
    
    private
    
    # Action interaction
    def action_a
    end
    
    def action_b
      #if @mode == :select 
        $game_system.se_play($data_system.cancel_se)
        @running = false
      #end
    end
    
    # Action category
    def action_l
      $game_system.se_play($data_system.cursor_se)
      @composition.previous_category
    end
    
    def action_r
      $game_system.se_play($data_system.cursor_se)
      @composition.next_category
    end
    
    # Action navigation
    def action_up
      @composition.move_up
    end
    
    def action_down
      @composition.move_down
    end
    
    def action_left
      @composition.move_left
    end
    
    def action_right
      @composition.move_right
    end    
  end
end
