module Battle
  class Move
    Move.register_single_type_multiplier_overwrite_hook('PSDK grounded/levitating') do |target, target_type, type, move|
      next unless type == data_type(:ground).id
      # If the target's type is immune to Ground, check if the target is grounded
      if data_type(type).hit(target_type) == 0
        next 1 if target.grounded?
      # If the target's type is not immune to ground, check if the pokemon is levitating
      else
        # Special Interaction with Mold Breaker effect
        next if target.has_ability?(:levitate) && !move&.user&.can_be_lowered_or_canceled?

        next 0 if !target.grounded?
      end

      nil
    end

    Hooks.remove(Move, :single_type_multiplier_overwrite, 'PSDK Force Flying')
    Hooks.remove(Move, :single_type_multiplier_overwrite, 'PSDK Force Grounded')
  end
end
