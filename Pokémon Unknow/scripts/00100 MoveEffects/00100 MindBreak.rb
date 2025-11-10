module Battle
  module Effects
      class MindBreak < EffectBase
        attr_accessor :origin

        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic)
              @pokemon = pokemon
              @origin = origin
              @move = move
              rate = @pokemon.hp_rate
              pokemon.sub_base = true
              @pokemon.calibrate_hp(rate)
              self.counter = count unless count == nil
        end

        def name
            return :mind_break
        end

        def on_switch_event(handler, who, with)
          return unless who == @pokemon || with == @origin
          rate = @pokemon.hp_rate
          @pokemon.sub_base = false
          @pokemon.calibrate_hp(rate)
          return kill
        end

        def on_end_turn_event(logic, scene, battlers)
          return kill if @pokemon.sub_base == false
        end
        

        def on_post_damage_death(handler, hp, target, launcher, skill)
          return nil unless target == @pokemon
          @pokemon.sub_base = false
          return kill
        end
      end
  end
end
 
