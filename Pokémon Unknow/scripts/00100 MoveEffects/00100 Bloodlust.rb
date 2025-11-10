module Battle
  module Effects
      class Bloodlust < PokemonTiedEffectBase

        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic, pokemon)
            @origin = origin
            @count = count
            @move = move
            self.counter = count unless count == nil
        end

        def mod1_multiplier(user, target, move)
          return 1.5 if target == @pokemon
          return 1
        end

        def on_post_damage_death(handler, hp, target, launcher, skill)
            return unless launcher == @origin
            hp = launcher.max_hp / 4
            @logic.damage_handler.heal(launcher,hp)
        end

        def count_left
            return @counter
        end

        def name
            return :bloodlust
        end
      end
  end
end
 
