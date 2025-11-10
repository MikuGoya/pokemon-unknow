module Battle
  module Effects
      class HoneyLather < PokemonTiedEffectBase
        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic, pokemon)
              @origin = origin
              @move = move
              self.counter = count unless count == nil
        end

          def name
              return :honey_lather
          end

          def on_switch_event(handler,who,with)
             return kill if who = @pokemon
          end

          def on_end_turn_event(logic, scene, battlers)
            return unless battlers.include?(@pokemon)
            logic.stat_change_handler.stat_change_with_process(:spd,-1,@pokemon, @origin, self)
            nil
          end

      end
  end
end
 
