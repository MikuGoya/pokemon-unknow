module Battle
  module Effects
      class Corruption < PokemonTiedEffectBase
        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic, pokemon)
              @origin = origin
              @ability = pokemon.ability_db_symbol
              @move = move
              @logic.ability_change_handler.change_ability(pokemon, :corrupted, @origin, self)
              self.counter = count unless count == nil
        end

        def on_delete
          @logic.ability_change_handler.change_ability(@pokemon, @ability, @origin, self)
        end

        def name
            return :corruption
        end
      end
  end
end
 
