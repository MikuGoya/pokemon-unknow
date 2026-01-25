class CreatureGenerator
  private

  # This function checks whether this form of the creature is legendary
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def legendary?(creature_form)
    return LEGENDARY_CREATURE_DB_SYMBOL.include?(creature_form.db_symbol)
  end

  # This function checks whether this form of the creature is mythical
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def mythical?(creature_form)
    return MYTHICAL_CREATURE_DB_SYMBOL.include?(creature_form.db_symbol)
  end

  # This function checks whether this form of the creature is an ultra beast
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def ultra_beast?(creature_form)
    return ULTRA_BEASTS_DB_SYMBOL.include?(creature_form.db_symbol)
  end

  # This function checks whether this form of the creature is pseudo legendary
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def pseudo_legendary?(creature_form)
    return PSEUDO_LEGENDARY_CREATURE_DB_SYMBOL.include?(creature_form.db_symbol)
  end

  # This function checks whether this form of the creature is baby
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def baby?(creature_form)
    return BABY_CREATURE_DB_SYMBOL.include?(creature_form.db_symbol)
  end

  # This function checks whether this form of the creature can evolve into valid forms
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def valid_evolutions?(creature_form)
    return false if creature_form.evolutions.empty?
    return false if creature_form.evolutions.reject { |evolution| mega_evolution?(evolution.form) }.empty?

    return true
  end

  # Checks whether the given form corresponds to a Mega Evolution
  # @param form [Integer]
  # @return [Boolean]
  def mega_evolution?(form)
    return (30..39).include?(form)
  end

  # This function checks whether this form of the creature evolves from a baby form
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def evolves_from_baby?(creature_form)
    baby_creature_form = data_creature_form(creature_form.baby_db_symbol, creature_form.baby_form)
    return false unless baby_creature_form.baby_db_symbol == :__undef__
    return false if creature_form.baby_db_symbol == baby_creature_form.baby_db_symbol

    return baby_creature_form.evolutions.any? do |creature_form_evolution|
      next creature_form_evolution.db_symbol == creature_form.db_symbol
    end
  end

  # This function checks whether this form of the creature is on the first stage of evolution
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def first_stage?(creature_form)
    return false unless valid_evolutions?(creature_form)
    return false if creature_form.evolutions.none?(&:middle_stage?)

    return true
  end

  # This function checks whether this form of the creature is on the middle stage of evolution
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def middle_stage?(creature_form)
    return false unless valid_evolutions?(creature_form)
    return false if creature_form.evolutions.none?(&:last_stage?)

    return true
  end

  # This function checks whether this form of the creature is on the third stage of evolution
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def third_stage?(creature_form)
    return false unless last_stage?(creature_form)

    baby_creature_form = data_creature_form(creature_form.baby_db_symbol, creature_form.baby_form)
    return baby_creature_form.evolutions.all? { |creature_form_evolution| creature_form_evolution.db_symbol != creature_form.db_symbol }
  end

  # This function checks whether this form of the creature is on the last stage of evolution
  # @param creature_form [Studio::CreatureForm]
  # @return [Boolean]
  def last_stage?(creature_form)
    return false if valid_evolutions?(creature_form)
    return false if creature_form.baby_db_symbol == :__undef__
    return false if creature_form.baby_db_symbol == creature_form.db_symbol

    return true
  end
  alias single_stage? last_stage?

  # This function checks whether this form of the creature is part of a 2-stage evolution line (base form + 1 final evolution)
  def single_evolution?(creature_form)
    return false unless valid_evolutions?(creature_form)
    return false if creature_form.evolutions.none?(&:last_stage?)

    return true
  end
end
