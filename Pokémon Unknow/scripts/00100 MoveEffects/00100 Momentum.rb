module Battle
  module Effects
      class Momentum < PokemonTiedEffectBase
      
        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic, pokemon)
              @origin = origin
              @move = move
              self.counter = count unless count == nil
        end

          def name
              return :momentum
          end

          def on_move_prevention_target(user, target, move)
            return false unless user == @pokemon && target == @origin
            @logic.scene.display_message_and_wait(message(user, target))
            @logic.stat_change_handler.stat_change_with_process(:spd, 1, target)
            return true
          end

          

          def message(user,target)
            return parse_text_with_2pokemon(400002, 81, target, user)
          end
      end
  end
end