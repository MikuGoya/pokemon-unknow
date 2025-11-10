module Battle
  module Effects
      class UnnaturalRemedies < PokemonTiedEffectBase
        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic, pokemon)
              @origin = origin
              @move = move
              self.counter = count unless count == nil
        end

        def name
            return :unnatural_remedies
        end
      end
  end
end
 
