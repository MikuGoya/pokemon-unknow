class CreatureGenerator
  # Generates all creature forms from the database, excluding Mega Evolutions
  # @note Applies optional filters for legendary, mythical, ultra beast, pseudo-legendary, and baby creatures
  # @return [Array<Studio::CreatureForm>]
  def generate_all_creature_forms
    # @type [Array<Studio::CreatureForm>]
    all_creature_forms = each_data_creature.flat_map(&:forms)
    all_creature_forms.reject! { |creature_form| mega_evolution?(creature_form.form) }
    all_creature_forms.reject! { |creature_form| legendary?(creature_form) } unless @allow_legendary
    all_creature_forms.reject! { |creature_form| mythical?(creature_form) } unless @allow_mythical
    all_creature_forms.reject! { |creature_form| ultra_beast?(creature_form) } unless @allow_ultra_beast
    all_creature_forms.reject! { |creature_form| pseudo_legendary?(creature_form) } unless @allow_pseudo_legendary
    all_creature_forms.reject! { |creature_form| baby?(creature_form) } unless @allow_baby
    raise 'No creature forms found' if all_creature_forms.empty?

    log_data("Generated #{all_creature_forms.size} creature forms.")
    return all_creature_forms
  end
  alias all_forms generate_all_creature_forms

  # Generates creature forms with a specific EV value for the given stat
  # @param ev_stat [Symbol] The EV stat to filter by (e.g., :hp, :atk). Will be normalized to 'ev_' prefix
  # @param amount [Integer] The EV value to match
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_by_ev(ev_stat, amount, all_creature_forms = generate_all_creature_forms)
    # Normalize the stat symbol to ensure it starts with 'ev_'
    ev_stat = :"ev_#{ev_stat}" unless ev_stat.to_s.start_with?('ev_')
    valid_stats = %i[ev_hp ev_atk ev_dfe ev_ats ev_dfs ev_spd]

    raise ArgumentError, "Invalid stat: #{ev_stat}" unless valid_stats.include?(ev_stat)
    raise ArgumentError, "Invalid amount: #{amount}" unless amount.is_a?(Integer) && amount.positive?
    raise ArgumentError, 'Invalid all_creature_forms' unless valid_creature_forms_array?(all_creature_forms)

    all_creature_forms.filter! { |creature_form| creature_form.send(ev_stat) == amount }
    raise "No creature forms found with #{ev_stat} = #{amount}" if all_creature_forms.empty?

    log_data("Generated #{all_creature_forms.size} creature forms with #{ev_stat} = #{amount}.")
    return all_creature_forms
  end
  alias by_ev generate_creature_forms_by_ev

  # Generates creature forms with a specific given type (primary or secondary)
  # @param type [Symbol] The type to match (e.g., :fire, :water)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_by_type(type, all_creature_forms = generate_all_creature_forms)
    raise ArgumentError, "Invalid type: #{type}" unless type.is_a?(Symbol)
    raise ArgumentError, "Invalid type: #{type}" if data_type(type).id.zero?
    raise ArgumentError, 'Invalid all_creature_forms' unless valid_creature_forms_array?(all_creature_forms)

    all_creature_forms.filter! { |creature_form| creature_form.type1 == type || creature_form.type2 == type }
    raise "No creature forms found with type: #{type}" if all_creature_forms.empty?

    log_data("Generated #{all_creature_forms.size} creature forms with type: #{data_type(type).name}.")
    return all_creature_forms
  end
  alias by_type generate_creature_forms_by_type

  # Generates creature forms with a specific given ability
  # @param ability [Symbol] The ability to filter by (e.g., :overgrow, :blaze, :torrent)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_by_ability(ability, all_creature_forms = generate_all_creature_forms)
    raise ArgumentError, "Invalid ability: #{ability}" unless ability.is_a?(Symbol)
    raise ArgumentError, "Invalid ability: #{ability}" if data_ability(ability).id.negative?
    raise ArgumentError, 'Invalid all_creature_forms' unless valid_creature_forms_array?(all_creature_forms)

    all_creature_forms.filter! do |creature_form|
      filtered_abilities = creature_form.abilities.reject.with_index { |_, index| index == 2 }
      next filtered_abilities.include?(ability)
    end
    raise "No creature forms found with ability: #{ability}" if all_creature_forms.empty?

    log_data("Generated #{all_creature_forms.size} creature forms with ability: #{data_ability(ability).name}.")
    return all_creature_forms
  end
  alias by_ability generate_creature_forms_by_ability

  # Generates creature forms with a specific given evolution stage
  # @param evolution_stage [Integer] The stage to match (0 = first, 1 = middle, 2 = final)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_by_evolution_stage(evolution_stage, all_creature_forms = generate_all_creature_forms)
    raise ArgumentError, "Invalid evolution stage: #{evolution_stage}" unless evolution_stage.is_a?(Integer)
    raise ArgumentError, "Invalid evolution stage: #{evolution_stage}" unless (0..2).include?(evolution_stage)
    raise ArgumentError, 'Invalid all_creature_forms' unless valid_creature_forms_array?(all_creature_forms)

    stage_filters = [
      method(:first_stage?),
      method(:middle_stage?),
      method(:third_stage?)
    ]

    all_creature_forms.filter!(&stage_filters[evolution_stage])
    raise "No creature forms found with evolution stage: #{evolution_stage}" if all_creature_forms.empty?

    log_data("Generated #{all_creature_forms.size} creature forms with evolution stage: #{evolution_stage}.")
    return all_creature_forms
  end
  alias by_evolution_stage generate_creature_forms_by_evolution_stage

  # Generates creature forms without evolution (no evolutions or pre-evolutions)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_without_evolution(all_creature_forms = generate_all_creature_forms)
    raise ArgumentError, 'Invalid all_creature_forms' unless valid_creature_forms_array?(all_creature_forms)

    all_creature_forms.filter!(&method(:single_stage?))
    raise 'No single stage creature forms found' if all_creature_forms.empty?

    log_data("Generated #{all_creature_forms.size} creature forms without evolution.")
    return all_creature_forms
  end
  alias without_evolution generate_creature_forms_without_evolution

  # Generates creature forms with a single evolution line (base form + 1 final evolution)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_with_single_evolution(all_creature_forms = generate_all_creature_forms)
    raise ArgumentError, 'Invalid all_creature_forms' unless valid_creature_forms_array?(all_creature_forms)

    all_creature_forms.filter!(&method(:single_evolution?))
    raise 'No creature forms with single evolution found' if all_creature_forms.empty?

    log_data("Generated #{all_creature_forms.size} creature forms with single evolution.")
    return all_creature_forms
  end
  alias with_single_evolution generate_creature_forms_with_single_evolution

  # Generates creature forms with a specific base stat condition
  # @param base_stat [Symbol] The base stat to filter by (e.g., :hp, :atk). Will be normalized to 'base_' prefix
  # @param amount [Integer] The reference value for comparison
  # @param second_amount [Integer, nil] The upper bound for :between comparison
  # @param comparison_type [Symbol] The comparison type (:equal, :lte, :gte, :between)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_by_base_stats(base_stat, amount, second_amount = nil, comparison_type = :equal, all_creature_forms = generate_all_creature_forms)
    # Normalize the stat symbol to ensure it starts with 'base_'
    base_stat = :"base_#{base_stat}" unless base_stat.to_s.start_with?('base_')
    valid_stats = %i[base_hp base_atk base_dfe base_ats base_dfs base_spd]

    raise ArgumentError, "Invalid base stat: #{base_stat}" unless valid_stats.include?(base_stat)

    filter_creature_forms_by_stat(amount, second_amount, comparison_type, all_creature_forms) do |creature_form|
      creature_form.send(base_stat)
    end
  end
  alias by_base_stats generate_creature_forms_by_base_stats

  # Generates creature forms with a specific total base stat condition
  # @param amount [Integer] The reference value for comparison
  # @param second_amount [Integer, nil] The upper bound for :between comparison
  # @param comparison_type [Symbol] The comparison type (:equal, :lte, :gte, :between)
  # @param all_creature_forms [Array<Studio::CreatureForm>]
  # @return [Array<Studio::CreatureForm>]
  def generate_creature_forms_by_total_base_stats(amount, second_amount = nil, comparison_type = :equal, all_creature_forms = generate_all_creature_forms)
    filter_creature_forms_by_stat(amount, second_amount, comparison_type, all_creature_forms) do |creature_form|
      %i[base_hp base_atk base_dfe base_ats base_dfs base_spd].sum { |stat| creature_form.send(stat) }
    end
  end
  alias by_total_base_stats generate_creature_forms_by_total_base_stats
end
