class Interpreter
  #===============================================================================
  # POKÉMON XY TRASH CAN ENCOUNTERS
  # Originally made by:   RiqueRique for Essentials v21.1
  # Ported & improved by: Invatorzen for PSDK
  #===============================================================================
  # THESE ARE THE ONLY REQUIRED ARRAYS. CHANGE THE NUMBER TO YOUR MAP ID.
  # IN THE ENCOUNTER ARRAY YOU CAN DECALRE FORM LIKE "_1", "_2", etc
  # EXAMPLE ON HOW TO USE, IN A NEW SCRIPT:
  # class Interpreter
  #   DAILY_ENCOUNTERS_6 = [
  #     rotom_1,
  #     rotom_2
  #   ]
  #   DAILY_COMMON_ITEMS_6 = [
  #     :dusk_ball,
  #     :escape_rope,
  #     :super_repel
  #   ]
  #   ENCOUNTERS_LEVELS_6 = [35, 36, 37, 38]
  # end
  #===============================================================================
  # SETTINGS
  #===============================================================================
  # If true item is more common, if false pokemon are more common
  ITEM_MORE_COMMON = true
  # Chance of getting whatever is more common (item/pokemon) over the other, 3 means that is 1/3 for example.
  DENOMENATOR = 3
  #===============================================================================
  # Arrays defining the possible items. Uncommon and rare are optional.
  #===============================================================================
  # DAILY COMMON ITEMS ARRAY (Required)
  DAILY_COMMON_ITEMS_5 = [
    :dusk_ball,
    :escape_rope,
    :super_repel
  ]

  # DAILY UNCOMMON ITEMS ARRAY (Optional)
  DAILY_UNCOMMON_ITEMS_5 = [
    :hp_up,
    :iron,
    :protein
  ]

  # DAILY RARE ITEMS ARRAY (Optional)
  DAILY_RARE_ITEMS_5 = [
    :max_elixir
  ]

  #===============================================================================
  # Arrays defining the possible items on Tuesdays. Optional. If empty, defaults to daily.
  #===============================================================================
  # TUESDAY COMMON ITEMS ARRAY (Optional)
  TUESDAY_COMMON_ITEMS_5 = [ 
    :escape_rope,
    :max_repel,
    :nugget
  ]

  # TUESDAY UNCOMMON ITEMS ARRAY (Optional)
  TUESDAY_UNCOMMON_ITEMS_5 = [
    :calcium,
    :carbos,
    :zinc
   ]

  # TUESDAY RARE ITEMS ARRAY (Optional)
  TUESDAY_RARE_ITEMS_5 = [
    :big_nugget
  ]
  #===============================================================================
  # Arrays defining the possible items on Thursdays. Optional. If empty, defaults to daily.
  #===============================================================================
  # THURSDAY COMMON ITEMS ARRAY (Optional)
  THURSDAY_COMMON_ITEMS_5 = [
    :big_mushroom,
    :honey,
    :prism_scale
  ]

  # TUESDAY UNCOMMON ITEMS ARRAY (Optional)
  THURSDAY_UNCOMMON_ITEMS_5 = [
    :balm_mushroom,
    :heal_powder,
    :revival_herb
   ]

  # TUESDAY RARE ITEMS ARRAY (Optional)
  THURSDAY_RARE_ITEMS_5 = [
    :eviolite
  ]
  #===============================================================================
  # Arrays defining the possible encounters. Tuesday & Thursday optional.
  #===============================================================================
  # DAILY ENCOUNTERS ARRAY
  DAILY_ENCOUNTERS_5 = [
    :garbodor,
    :trubbish
  ]

  # DAILY RARE ENCOUNTERS ARRAY (Optional)
  DAILY_RARE_ENCOUNTERS_5 = [
    :bulbasaur
  ]

  # TUESDAY ENCOUNTERS ARRAY (Optional)
  TUESDAY_ENCOUNTERS_5 = [
    :rotom,
    :rotom_1,
    :rotom_2,
    :rotom_3,
    :rotom_4,
    :rotom_5
  ]
  
  # TUESDAY RARE ENCOUNTERS ARRAY (Optional)
  TUESDAY_RARE_ENCOUNTERS_5 = [
    :victini
  ]

  # THURSDAY ENCOUNTERS ARRAY (Optional)
  THURSDAY_ENCOUNTERS_5 = [
    :banette
  ]

  # THURSDAY RARE ENCOUNTERS ARRAY (Optional)
  THURSDAY_RARE_ENCOUNTERS_5 = [
    :palkia
]

  #===============================================================================
  # Levels for encounter table. (Required)
  ENCOUNTERS_LEVELS_5 = [35, 36, 37, 38]
  #===============================================================================

  # Call trash can
  def trashcan
    num = rand(DENOMENATOR)
    day = Time.now.wday # TJN_WDay kept returning 0 in demo
    daily_i, tuesday_i, thursday_i, daily_e, tuesday_e, thursday_e, levels_e, daily_u_i, daily_r_i, daily_r_e, tuesday_u_i, tuesday_r_i, tuesday_r_e, thursday_u_i, thursday_r_i, thursday_r_e = get_array_for_map
    if num == 0
      !ITEM_MORE_COMMON ? determine_items(day, daily_i, tuesday_i, thursday_i, daily_u_i, daily_r_i, tuesday_u_i, tuesday_r_i, thursday_u_i, thursday_r_i) : determine_pokemon(day, levels_e, daily_e, tuesday_e, thursday_e, daily_r_e, tuesday_r_e, thursday_r_e)
    else
      ITEM_MORE_COMMON ? determine_items(day, daily_i, tuesday_i, thursday_i, daily_u_i, daily_r_i, tuesday_u_i, tuesday_r_i, thursday_u_i, thursday_r_i) : determine_pokemon(day, levels_e, daily_e, tuesday_e, thursday_e, daily_r_e, tuesday_r_e, thursday_r_e)
    end
  end
  
  private
  
  def get_array_for_map(map_id = $game_map.map_id)
    daily_items_array_name             = "DAILY_COMMON_ITEMS_#{map_id}"
    daily_uncommon_items_array_name    = "DAILY_UNCOMMON_ITEMS_#{map_id}"
    daily_rare_items_array_name        = "DAILY_RARE_ITEMS_#{map_id}"
    daily_encounters_array_name        = "DAILY_ENCOUNTERS_#{map_id}"
    daily_rare_encounters_array_name   = "DAILY_RARE_ENCOUNTERS_#{map_id}"
    tuesday_items_array_name           = "TUESDAY_COMMON_ITEMS_#{map_id}"
    tuesday_uncommon_items_array_name  = "TUESDAY_UNCOMMON_ITEMS_#{map_id}"
    tuesday_rare_items_array_name      = "TUESDAY_RARE_ITEMS_#{map_id}"
    tuesday_rare_encounters_array_name = "TUESDAY_RARE_ENCOUNTERS_#{map_id}"
    thursday_items_array_name          = "THURSDAY_COMMON_ITEMS_#{map_id}"
    thursday_uncommon_items_array_name = "THURSDAY_UNCOMMON_ITEMS_#{map_id}"
    thursday_rare_items_array_name     = "THURSDAY_RARE_ITEMS_#{map_id}"
    thursday_rare_encounters_array_name = "THURSDAY_RARE_ENCOUNTERS_#{map_id}"
    encounters_levels_array_name       = "ENCOUNTERS_LEVELS_#{map_id}"
  
    daily_items               = Interpreter.const_get(daily_items_array_name) if Interpreter.const_defined?(daily_items_array_name)
    daily_uncommon_items      = Interpreter.const_get(daily_uncommon_items_array_name) if Interpreter.const_defined?(daily_uncommon_items_array_name)
    daily_rare_items          = Interpreter.const_get(daily_rare_items_array_name) if Interpreter.const_defined?(daily_rare_items_array_name)
    daily_encounters          = Interpreter.const_get(daily_encounters_array_name) if Interpreter.const_defined?(daily_encounters_array_name)
    daily_rare_encounters     = Interpreter.const_get(daily_rare_encounters_array_name) if Interpreter.const_defined?(daily_rare_encounters_array_name)
    tuesday_items             = Interpreter.const_get(tuesday_items_array_name) if Interpreter.const_defined?(tuesday_items_array_name)
    tuesday_uncommon_items    = Interpreter.const_get(tuesday_uncommon_items_array_name) if Interpreter.const_defined?(tuesday_uncommon_items_array_name)
    tuesday_rare_items        = Interpreter.const_get(tuesday_rare_items_array_name) if Interpreter.const_defined?(tuesday_rare_items_array_name)
    tuesday_rare_encounters   = Interpreter.const_get(tuesday_rare_encounters_array_name) if Interpreter.const_defined?(tuesday_rare_encounters_array_name)
    thursday_items            = Interpreter.const_get(thursday_items_array_name) if Interpreter.const_defined?(thursday_items_array_name)
    thursday_uncommon_items   = Interpreter.const_get(thursday_uncommon_items_array_name) if Interpreter.const_defined?(thursday_uncommon_items_array_name)
    thursday_rare_items       = Interpreter.const_get(thursday_rare_items_array_name) if Interpreter.const_defined?(thursday_rare_items_array_name)
    thursday_rare_encounters  = Interpreter.const_get(thursday_rare_encounters_array_name) if Interpreter.const_defined?(thursday_rare_encounters_array_name)
    encounters_levels         = Interpreter.const_get(encounters_levels_array_name) if Interpreter.const_defined?(encounters_levels_array_name)
  
    # Use daily arrays as defaults if Tuesday and Thursday arrays are not defined
    tuesday_items ||= daily_items
    thursday_items ||= daily_items
    tuesday_encounters ||= daily_encounters
    thursday_encounters ||= daily_encounters

    # Uncommon items default to common
    daily_uncommon_items ||= daily_items
    tuesday_uncommon_items ||= tuesday_items
    thursday_uncommon_items ||= thursday_items

    # Rare item & encounters default to uncommon and regular
    daily_rare_items ||= daily_uncommon_items
    tuesday_rare_items ||= tuesday_uncommon_items
    thursday_rare_items ||= thursday_uncommon_items
    daily_rare_encounters ||= daily_encounters
    tuesday_rare_encounters ||= tuesday_encounters
    thursday_rare_encounters ||= thursday_encounters

    return daily_items, tuesday_items, thursday_items, daily_encounters, tuesday_encounters, thursday_encounters, encounters_levels, daily_uncommon_items, daily_rare_items, daily_rare_encounters, tuesday_uncommon_items, tuesday_rare_items, tuesday_rare_encounters, thursday_uncommon_items, thursday_rare_items, thursday_rare_encounters
  end

  # Splits the pokemon form if there is one
  def split_form(mon)
    pokemon_and_form = mon.to_s.match(/^(.*)_([0-9]+)$/) 
    if pokemon_and_form
      pokemon = pokemon_and_form[1].to_sym
      form = pokemon_and_form[2].to_i
      return pokemon, form
    else
      return mon, 0
    end
  end

  def determine_items(day, daily_i, tuesday_i, thursday_i, daily_u_i, daily_r_i, tuesday_u_i, tuesday_r_i, thursday_u_i, thursday_r_i)
    # Determine rarity for items
    rarity = rand(1..10)
    puts "item, rarity: #{rarity}"
    case rarity
    when 1..6 # Common items
      items_array = (day == 2 ? tuesday_i : day == 4 ? thursday_i : daily_i)
    when 7..9 # Uncommon items
      items_array = (day == 2 ? tuesday_u_i : day == 4 ? thursday_u_i : daily_u_i)
    else # Rare items
      items_array = (day == 2 ? tuesday_r_i : day == 4 ? thursday_r_i : daily_r_i)
    end
    item_found = items_array.sample
    add_item(item_found, 1)
    return
  end 
  
  def determine_pokemon(day, levels_e, daily_e, tuesday_e, thursday_e, daily_r_e, tuesday_r_e, thursday_r_e)
    emotion(:exclamation, -1, 34, oy_offset: 10)
    # Determine rarity for encounters
    rarity = rand(1..10)
    puts "pokemon, rarity: #{rarity}"
    case rarity
    when 1..8 # Common encounters
      encounter_array = (day == 2 ? tuesday_e : day == 4 ? thursday_e : daily_e)
    else # Rare encounters
      encounter_array = (day == 2 ? tuesday_r_e : day == 4 ? thursday_r_e : daily_r_e)
    end
    encounter_found = encounter_array.sample
    pokemon_has_form = encounter_found.to_s.match(/^(.*)_([0-9]+)$/)
    encounter_found, form = split_form(encounter_found) if pokemon_has_form
    random_level = levels_e.sample
    pokemon = PFM::Pokemon.generate_from_hash(id: encounter_found, level: random_level, form: pokemon_has_form ? form : 0)
    call_battle_wild(pokemon, nil)
  end
end