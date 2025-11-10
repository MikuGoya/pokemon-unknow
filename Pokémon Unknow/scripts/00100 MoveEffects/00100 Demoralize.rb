module Battle
    module Effects
        class Demoralize < PokemonTiedEffectBase

            def initialize(logic,target, user, move)
                super(logic,target)
                stat = [boosted_stat(target.spd, target.dfs, target.ats, target.dfe, target.atk)]
                return if stat.nil?
                case stat
                when [:atk]
                    target.high_stat = :atk
                when [:dfs]
                    target.high_stat = :dfs
                when [:spd] 
                    target.high_stat = :spd
                when [:ats]
                    target.high_stat = :ats
                when [:dfe]
                    target.high_stat = :dfe
                else
                    nil
                end
            end

            def name
                return :demoralize
            end

            def boosted_stat(spd, dfs, ats, dfe, atk)
                stats = [[:spd, spd], [:dfs, dfs], [:ats, ats], [:dfe, dfe], [:atk, atk]]
                return stats.max_by(&:last)&.first
            end

            def on_post_damage_death(handler, hp, target, launcher, skill)
                target.high_stat = :nil
            end 
            
            def on_switch_event(_handler, who, _with)
                who.high_stat = :nil
            end
        end
    end
end


