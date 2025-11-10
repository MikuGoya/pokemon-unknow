module Battle
  module Effects
      class UnderworldsEmbrace < CantSwitch
        def initialize(logic, pokemon, origin, move)
          super
              @origin = origin
              @move = move
        end

        def on_switch_prevention(handler, pokemon, skill, reason)
          return if pokemon != @pokemon
          return kill if @pokemon.type_ghost?
          return kill if @origin.dead?
          return handler.prevent_change do
            handler.scene.display_message_and_wait(message)
          end
        end

        def on_switch_event(handler, who, with)
            return unless who == @origin
            return kill if who == @origin
        end
        def on_post_damage(handler, hp, target, launcher, skill)
            return unless launcher == @pokemon
            return kill if skill.type_fire?
            return
        end

        def on_end_turn_event(logic, scene, battlers)
          return unless battlers.include?(@pokemon)
          return unless !@pokemon.dead?
          scene.display_message(parse_text_with_pokemon(19, 372, @pokemon, PFM::Text::MOVE[1] => @move.name))
          logic.damage_handler.drain(16, @pokemon, @origin)
          return nil
        end

        def name
            return :underworlds_embrace
        end
        
        def on_delete
          @logic.scene.display_message_and_wait(parse_text_with_pokemon(19, 375, @pokemon, PFM::Text::MOVE[1] => @move.name))
        end
      end
  end
end
 
