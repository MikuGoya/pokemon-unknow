module PFM
  class PokemonBattler
    Hooks.remove(PokemonBattler, :force_flying, 'PSDK flying: Fly type')
    register_force_flying_hook('PSDK flying: Fly type') { |pokemon, _| pokemon.type_fly? && !$game_switches[Yuki::Sw::BT_Inverse]}
  end
end
