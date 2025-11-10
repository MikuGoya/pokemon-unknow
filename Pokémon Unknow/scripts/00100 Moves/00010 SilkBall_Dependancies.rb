module Battle
    class Move
        def effect_usable_by_user(user, targets)
            log_data("\# effect_usable_by_user(#{user}, #{targets})")
            PFM::Text.set_variable(PFM::Text::PKNICK[0], user.given_name)
            PFM::Text.set_variable(PFM::Text::MOVE[1], name)
            exec_hooks(Move, :move_prevention_user, binding)
            return true
          rescue Hooks::ForceReturn => e
            log_data("\# FR: effect_usable_by_user #{e.data} from #{e.hook_name} (#{e.reason})")
            return e.data
          ensure
            PFM::Text.reset_variables
        end
    end
end
