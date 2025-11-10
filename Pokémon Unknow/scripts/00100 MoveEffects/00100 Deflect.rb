module Battle
  module Effects
      class Deflect < PokemonTiedEffectBase
        def initialize(logic, pokemon, origin, move, count=nil)
          super(logic, pokemon)
              @origin = origin
              @move = move
              self.counter = 1
        end

        def on_move_prevention_target(user, target, move)
          return false unless target == @pokemon 
          play_protect_effect(user, target, move) if move.physical?
          hp = move.damages(target,user)
          @logic.damage_handler.damage_change(hp, user, target, move) if !move.physical?
          return true
        end
        
        def play_protect_effect(user, target, move)
          move.scene.display_message_and_wait(parse_text_with_pokemon(19, 523, target))
        end

        # def sp_atk_multiplier(user, target, move)
        #   return 1 unless target == @pokemon
        #   multiplier = move.physical? ?  1 : target.ats_basis/user.ats_basis
        #   multiplier = (move.critical_hit? || move.physical?) ? 1 : multiplier * (target.ats_modifier/user.ats_modifier)
        #   return multiplier
        # end

        # def sp_def_multiplier(user, target, move)
        #   return 1 unless target == @pokemon
        #   multiplier = move.physical? ?  1 : target.dfs_basis/user.dfs_basis
        #   multiplier = (move.critical_hit? || move.physical?) ? 1 : multiplier * (target.dfs_modifier/user.dfs_modifier)
        #   return multiplier
        # end

        def name
            return :deflect
        end


        def goes_through_protect?(user, target, move)
          return true if target != @pokemon
          return true unless move.blocked_by?(target, @move.db_symbol)
          return true if user.has_ability?(:unseen_fist) && move.direct?
          return false
        end
      end
  end
end
 
