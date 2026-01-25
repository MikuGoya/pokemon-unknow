class CreatureGenerator
  # Generates a random creature forms from the database, excluding Mega Evolutions
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Studio::CreatureForm]
  def generate_random_creature_form(all_creature_forms = generate_all_creature_forms)
    return all_creature_forms.sample.tap do |creature|
      log_data("Generated random creature form: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_form generate_random_creature_form

  # Generates a random creature forms with a specific EV value for the given stat
  # @param ev_stat [Symbol] The EV stat to filter by (e.g., :hp, :atk). Will be normalized to 'ev_' prefix
  # @param amount [Integer] The EV value to match
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_random_creature_form_by_ev(ev_stat, amount, all_creature_forms = generate_all_creature_forms)
    return generate_creature_forms_by_ev(ev_stat, amount, all_creature_forms).sample.tap do |creature|
      log_data("Generated random creature form by EV: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_by_ev generate_random_creature_form_by_ev

  # Generates a random creature forms with a specific given type (primary or secondary)
  # @param type [Symbol] The type to match (e.g., :fire, :water)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_random_creature_form_by_type(type, all_creature_forms = generate_all_creature_forms)
    return generate_creature_forms_by_type(type, all_creature_forms).sample.tap do |creature|
      log_data("Generated random creature form by type: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_by_type generate_random_creature_form_by_type

  # Generates a random creature forms with a specific given ability
  # @param ability [Symbol] The ability to filter by (e.g., :overgrow, :blaze, :torrent)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_random_creature_form_by_ability(ability, all_creature_forms = generate_all_creature_forms)
    return generate_creature_forms_by_ability(ability, all_creature_forms).sample.tap do |creature|
      log_data("Generated random creature form by ability: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_by_ability generate_random_creature_form_by_ability

  # Generates a random creature forms with a specific given evolution stage
  # @param evolution_stage [Integer] The stage to match (0 = first, 1 = middle, 2 = final)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_random_creature_form_by_evolution_stage(evolution_stage, all_creature_forms = generate_all_creature_forms)
    return generate_creature_forms_by_evolution_stage(evolution_stage, all_creature_forms).sample.tap do |creature|
      log_data("Generated random creature form by evolution stage: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_by_evolution_stage generate_random_creature_form_by_evolution_stage

  # Generates a random creature forms without evolution (no evolutions or pre-evolutions)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Studio::CreatureForm]
  def generate_random_creature_form_without_evolution(all_creature_forms = generate_all_creature_forms)
    return all_creature_forms.filter(&method(:single_stage?)).sample.tap do |creature|
      log_data("Generated random creature form without evolution: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_without_evolution generate_random_creature_form_without_evolution

  # Generates a random creature forms with a single evolution line (base form + 1 final evolution)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Studio::CreatureForm]
  def generate_random_creature_form_with_single_evolution(all_creature_forms = generate_all_creature_forms)
    return all_creature_forms.filter(&method(:single_evolution?)).sample.tap do |creature|
      log_data("Generated random creature form with single evolution: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_with_single_evolution generate_random_creature_form_with_single_evolution

  # Generates a random creature forms with a specific base stat condition
  # @param base_stat [Symbol] The base stat to filter by (e.g., :hp, :atk). Will be normalized to 'base_' prefix
  # @param amount [Integer] The reference value for comparison
  # @param second_amount [Integer, nil] The upper bound for :between comparison
  # @param comparison_type [Symbol] The comparison type (:equal, :lte, :gte, :between)
  # @param all_creature_forms [Array<Studio::CreatureForm>] Optional: List of creature forms to filter
  # @return [Array<Studio::CreatureForm>]
  def generate_random_creature_form_by_base_stats(base_stat, amount, second_amount = nil, comparison_type = :equal, all_creature_forms = generate_all_creature_forms)
    return generate_creature_forms_by_base_stats(base_stat, amount, second_amount, comparison_type, all_creature_forms).sample.tap do |creature|
      log_data("Generated random creature form by base stats: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_by_base_stats generate_random_creature_form_by_base_stats

  # Generates a random creature forms with a specific total base stat condition
  # @param amount [Integer] The reference value for comparison
  # @param second_amount [Integer, nil] The upper bound for :between comparison
  # @param comparison_type [Symbol] The comparison type (:equal, :lte, :gte, :between)
  # @param all_creature_forms [Array<Studio::CreatureForm>] Optional: List of creature forms
  # @return [Array<Studio::CreatureForm>]
  def generate_random_creature_form_by_total_base_stats(amount, second_amount = nil, comparison_type = :equal, all_creature_forms = generate_all_creature_forms)
    return generate_creature_forms_by_total_base_stats(amount, second_amount, comparison_type, all_creature_forms).sample.tap do |creature|
      log_data("Generated random creature form by total base stats: #{creature.name} (Form: #{creature.form})")
    end
  end
  alias random_by_total_base_stats generate_random_creature_form_by_total_base_stats
end
