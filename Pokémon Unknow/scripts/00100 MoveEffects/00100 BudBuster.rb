module Battle
  module Effects
      class BudBuster < PokemonTiedEffectBase
        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic, pokemon)
              @origin = origin
              @move = move
              self.counter = count unless count == nil
        end

        def on_move_priority_change(user, priority, move)
          return nil if user != @pokemon
          return -7
        end
        def name
            return :bud_buster
        end
      end
  end
end
 
