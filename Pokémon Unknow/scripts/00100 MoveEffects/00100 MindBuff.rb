module Battle
  module Effects
      class MindBuff < EffectBase
        attr_accessor :origin

        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic)
              @pokemon = pokemon
              @origin = origin
              @move = move
              buff_pokemon(origin, pokemon) if @origin != @pokemon
              self.counter = count unless count == nil
        end

        def name
            return :mind_buff
        end

        def on_switch_event(handler, who, with)
          return buff_pokemon(who, with) if @origin == @pokemon && who == @origin
          return unless who == @pokemon || with == @origin
          rate = @pokemon.hp_rate
          @pokemon.add_base = false
          @pokemon.calibrate_hp(rate)
          return kill
        end
        def on_end_turn_event(logic, scene, battlers)
          return kill if @pokemon.add_base == false
        end
        def buff_pokemon(user, target)
            @pokemon = target
            rate = target.hp_rate
            target.add_base = true
            target.calibrate_hp(rate)
            return nil
        end
        

        def on_post_damage_death(handler, hp, target, launcher, skill)
          return nil unless target == @pokemon
          @pokemon.add_base = false
          return kill
        end
      end
  end
end
 
