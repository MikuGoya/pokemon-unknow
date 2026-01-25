module PFM
  class Pokemon
    def elv_milcery
      return false # Always false is handled by MilcerySpecialEvolutionCase
    end
  end
end

module MilcerySpecialEvolutionCase
  module_function

  SUGAR_ITEMS = %i[
    strawberry
    berry
    love
    star
    clover
    flower
    ribbon
  ].map { |name| :"#{name}_sweet" }.freeze

  DIRECTION_ORDER = [2, 4, 8, 6]

  def check_evolve_condition
    return unless $scene.is_a?(Scene_Map) # $scene.spriteset return the Spriteset_Map
    return if $game_temp.in_battle

    creature = $actors.find do |pkmn|
      pkmn.db_symbol == :milcery && pkmn.item_holding && SUGAR_ITEMS.include?(data_item(pkmn.item_holding).db_symbol)
    end
    return unless creature

    gp = $game_player
    spriteset = $scene.spriteset

    @direction ||= gp.direction
    @position ||= [gp.x, gp.y]

    # If the player moves → reset
    if @position != [gp.x, gp.y]
      reset
      return
    end

    if gp.direction != @direction
      start_timer if spriteset.milcery_timer == 0
      @rotation ||= []
      @rotation << gp.direction
      @direction = gp.direction
    end

    timer = spriteset.milcery_timer
    check_rotation(creature, timer, timer > 10)
  end

  def check_rotation(creature, timer, forced)
    spriteset = $scene.spriteset

    spriteset.milcery_cooldown = cooldown_milcery_method(creature) unless forced
    return unless spriteset.milcery_cooldown.done? || forced

    clockwise = rotation_clockwise?
    counter = rotation_counter_clockwise?

    day = $game_switches[Yuki::Sw::TJN_DayTime]
    night = $game_switches[Yuki::Sw::TJN_NightTime]
    sunset = $game_switches[Yuki::Sw::TJN_SunsetTime]
    reset

    form =
      if day && clockwise && timer < 5 # Vanilla Cream
        0
      elsif day && counter && timer < 5 # Ruby Cream
        7
      elsif night && clockwise && timer < 5 # Matcha Cream
        14
      elsif night && counter && timer >= 5 # Mint Cream
        21
      elsif night && clockwise && timer >= 5 # Lemon Cream
        28
      elsif night && counter && timer < 5 # Salted Cream
        35
      elsif day && counter && timer >= 5 # Ruby Swirl
        42
      elsif day && clockwise && timer >= 5 # Caramel Swirl
        49
      elsif sunset && counter && timer >= 10 # Rainbow Swirl
        56
      end

    if form
      form += SUGAR_ITEMS.index(data_item(creature.item_holding).db_symbol)
      form = 63 if form == 40 # Avoid the Gigantamax form
      start_evolution(creature, form)
    end
  end

  def cooldown_milcery_method(creature)
    ya = Yuki::Animation

    return ya.player(
      ya.wait(0.5),
      ya.send_command_to(MilcerySpecialEvolutionCase, :check_rotation, creature, $scene.spriteset.milcery_timer, true)
    ).start
  end

  def start_evolution(creature, form)
    reset
    creature.item_holding = 0
    return GamePlay.make_pokemon_evolve(creature, data_creature(:alcremie).id, form)
  end

  def rotation_clockwise?
    return false unless @rotation&.size.to_i >= 4

    @rotation.each_cons(2).all? do |a, b|
      DIRECTION_ORDER[(DIRECTION_ORDER.index(a) + 1) % 4] == b
    end
  end

  def rotation_counter_clockwise?
    return false unless @rotation&.size.to_i >= 4

    @rotation.each_cons(2).all? do |a, b|
      DIRECTION_ORDER[(DIRECTION_ORDER.index(a) - 1) % 4] == b
    end
  end

  def start_timer
    $scene.spriteset.milcery_animation =
      Yuki::Animation.scalar(11, $scene.spriteset, :milcery_timer=, 0, 11).start
  end

  def stop_timer
    $scene.spriteset.milcery_animation = nil
    $scene.spriteset.milcery_timer = 0
  end

  def reset
    stop_timer
    @rotation = nil
    @direction = nil
    @position = nil
  end
end

module MilceryTimer
  attr_accessor :milcery_animation
  attr_accessor :milcery_timer
  attr_accessor :milcery_cooldown

  def init_sprites
    super
    @milcery_timer = 0
  end

  def update_sprites
    super
    @milcery_animation&.update
    @milcery_cooldown&.update
  end
end
Spriteset_Map.prepend(MilceryTimer)

module MilceryInputDetector
  def player_turn(swamp_detect)
    input_direction = Input.dir4

    super

    return if input_direction == 0
    return unless Input.repeat?(input_key_for(input_direction))

    MilcerySpecialEvolutionCase.check_evolve_condition
  end

  private

  def input_key_for(dir)
    case dir
    when 2 then :DOWN
    when 4 then :LEFT
    when 6 then :RIGHT
    when 8 then :UP
    end
  end
end
Game_Player.prepend(MilceryInputDetector)
