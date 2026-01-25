class CreatureGenerator
  # Generates all legendary creature forms available in the database, excluding mega evolutions
  # @return [Array<Studio::CreatureForm>]
  def generate_all_legendary_creature_forms
    return available_db_symbols(LEGENDARY_CREATURE_DB_SYMBOL)
  end
  alias all_legendary generate_all_legendary_creature_forms

  # Generates all mythical creature forms available in the database, excluding mega evolutions
  # @return [Array<Studio::CreatureForm>]
  def generate_all_mythical_creature_forms
    return available_db_symbols(MYTHICAL_CREATURE_DB_SYMBOL)
  end
  alias all_mythical generate_all_mythical_creature_forms

  # Generates all ultra beast creature forms available in the database, excluding mega evolutions
  # @return [Array<Studio::CreatureForm>]
  def generate_all_ultra_beast_creature_forms
    return available_db_symbols(ULTRA_BEAST_CREATURE_DB_SYMBOL)
  end
  alias all_ultra_beast generate_all_ultra_beast_creature_forms

  # Generates all pseudo legendary creature forms available in the database, excluding mega evolutions
  # @return [Array<Studio::CreatureForm>]
  def generate_all_pseudo_legendary_creature_forms
    return available_db_symbols(PSEUDO_LEGENDARY_CREATURE_DB_SYMBOL)
  end
  alias all_pseudo_legendary generate_all_pseudo_legendary_creature_forms

  # Generates all baby creature forms available in the database, excluding mega evolutions
  # @return [Array<Studio::CreatureForm>]
  def generate_all_baby_creature_forms
    return available_db_symbols(BABY_CREATURE_DB_SYMBOL)
  end
  alias all_baby generate_all_baby_creature_forms
end
