module Battle
    module Effects
        class Overload < PokemonTiedEffectBase
          def initialize(logic, pokemon, origin, move, count=nil)
            super(logic, pokemon)
              @origin = origin
              @move = move
              self.counter = count unless count == nil
          end

            def name
                return :overload
            end

            def on_post_damage_death(handler, hp, target, launcher, skill)
                return if target != @pokemon
                @logic.fterrain_change_handler.fterrain_change_with_process(:electric_terrain,5, no_message: true)
                handler.scene.display_message_and_wait(message)
            end

            def mod1_multiplier(user, target, move)
                return 1.5 if move.type_electric?
                return 1   
            end

            def message
              return parse_text_with_pokemon(400002, 53, @pokemon)
            end
        end
    end
end
   
