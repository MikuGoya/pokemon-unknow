class CreatureGenerator
  # Generates a random legendary creature forms available in the database, excluding mega evolutions
  # @return [Studio::CreatureForm]
  def generate_random_legendary_creature_form
    legendary_creature_form = available_db_symbols(LEGENDARY_CREATURE_DB_SYMBOL).sample
    log_data("Generated legendary creature form: #{legendary_creature_form.name} (Form: #{legendary_creature_form.form})")

    return legendary_creature_form
  end
  alias random_legendary generate_random_legendary_creature_form

  # Generates a random mythical creature forms available in the database, excluding mega evolutions
  # @return [Studio::CreatureForm]
  def generate_random_mythical_creature_form
    mythical_creature_form = available_db_symbols(MYTHICAL_CREATURE_DB_SYMBOL).sample
    log_data("Generated mythical creature form: #{mythical_creature_form.name} (Form: #{mythical_creature_form.form})")

    return mythical_creature_form
  end
  alias random_mythical generate_random_mythical_creature_form

  # Generates a random ultra beast creature forms available in the database, excluding mega evolutions
  # @return [Studio::CreatureForm]
  def generate_random_ultra_beast_creature_form
    ultra_beast_creature_form = available_db_symbols(ULTRA_BEAST_CREATURE_DB_SYMBOL).sample
    log_data("Generated ultra beast creature form: #{ultra_beast_creature_form.name} (Form: #{ultra_beast_creature_form.form})")

    return ultra_beast_creature_form
  end
  alias random_ultra_beast generate_random_ultra_beast_creature_form

  # Generates a random pseudo legendary creature forms available in the database, excluding mega evolutions
  # @return [Studio::CreatureForm]
  def generate_random_pseudo_legendary_creature_form
    pseudo_legendary_creature_form = available_db_symbols(PSEUDO_LEGENDARY_CREATURE_DB_SYMBOL).sample
    log_data("Generated pseudo legendary creature form: #{pseudo_legendary_creature_form.name} (Form: #{pseudo_legendary_creature_form.form})")

    return pseudo_legendary_creature_form
  end
  alias random_pseudo_legendary generate_random_pseudo_legendary_creature_form

  # Generates a random baby creature forms available in the database, excluding mega evolutions
  # @return [Studio::CreatureForm]
  def generate_random_baby_creature_form
    baby_creature_form = available_db_symbols(BABY_CREATURE_DB_SYMBOL).sample
    log_data("Generated baby creature form: #{baby_creature_form.name} (Form: #{baby_creature_form.form})")

    return baby_creature_form
  end
  alias random_baby generate_random_baby_creature_form
end
