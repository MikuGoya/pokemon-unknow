module Battle
    class Move
      Hooks.remove(Move, :single_type_multiplier_overwrite, 'PSDK Force Flying')
      
      Move.register_single_type_multiplier_overwrite_hook('PSDK Force Flying') do |target, _, type, move|
        next if target.grounded? || type != data_type(:ground).id || move.db_symbol == :landfall
        is_flying_type = target.type_flying?
        is_flying_item = target.hold_item?(:air_balloon)
        is_flying_ability = target.has_ability?(:levitate) && move&.user&.can_be_lowered_or_canceled?
        is_flying_effects = target.effects.has? { |effect| %i[magnet_rise telekinesis].include?(effect.name) }
        next unless is_flying_type || is_flying_item || is_flying_ability || is_flying_effects
        next(0)
      end
    end
end