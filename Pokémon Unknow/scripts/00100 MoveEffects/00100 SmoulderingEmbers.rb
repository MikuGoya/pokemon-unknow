module Battle
    module Effects
      class SmoulderingEmbers < PositionTiedEffectBase
        # Create a new spike effect
        # @param logic [Battle::Logic]
        # @param bank [Integer] bank where the effect acts
        def initialize(logic, bank, move)
          super(logic, bank, 0)
          @move = move
        end
        # Function that tells if the move is affected by Rapid Spin
        # @return [Boolean]
        def rapid_spin_affected?
          return true
        end

        # Get the effect name
        # @return [Symbol]
        def name
          return :smouldering_embers
        end
        # Function called when the effect has been deleted from the effects handler
        def on_delete
          @logic.scene.display_message_and_wait(parse_text(400002, @bank == 0 ? 58 : 59))
        end
        
        def entry_hazard?
          return true
        end
        # Function called when a Pokemon has actually switched with another one
        # @param handler [Battle::Logic::SwitchHandler]
        # @param who [PFM::PokemonBattler] Pokemon that is switched out
        # @param with [PFM::PokemonBattler] Pokemon that is switched in
        def on_switch_event(handler, who, with)
          return kill if with.type_fire?
          return unless with.grounded?
          return if with.hold_item?(:heavy_duty_boots)
          status = :burn
          handler.logic.status_change_handler.status_change_with_process(status, with)
        end
      end
    end
end