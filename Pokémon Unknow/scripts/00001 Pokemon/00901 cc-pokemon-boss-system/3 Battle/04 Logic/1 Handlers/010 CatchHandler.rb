module Battle
  class Logic
    class CatchHandler < ChangeHandlerBase
      module CatchHandlerBossPatch
        klass = Battle::Logic::CatchHandler
        name = :ball_blocked
        reason = 'Prevent catching bosses under certain conditions'

        Hooks.register(klass, name, reason) do |hook_binding|
          # @type [PFM::PokemonBattler]
          target = hook_binding[:target]
          next unless target&.boss?
          next if target.nb_bars_hp == 1 && !$game_switches[Yuki::Sw::NO_CATCH_BOSS]

          $bag.add_item(hook_binding[:ball].db_symbol)
          # TODO: Add the corresponding animation (Pokeball deflect animation)
          @scene.display_message_and_wait(parse_text_with_pokemon(10_000, 8, target))
          force_return(false)
        end
      end

      prepend CatchHandlerBossPatch
    end
  end
end
