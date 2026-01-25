#==============================================================================
# ▼ Spawn Event PSDK v2.1.1.0
# -- Last Updated: April 3rd, 2025
#
#==============================================================================
# ▼ Updates
# =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
# 04.12.2023
# - Updated documentation
# - Created PSDK plugin file
# 03.12.2023 (v1.00)
# - Adapted and Updated for Pokemon Studio 1.X by CrypticSky
# - Fixed overlapping event IDs bug
# - Added new helper functions
# - Added PSDK follower coverage
# - Added random spawn over an area
# 18.08.2024 (v2.00)
# - Added tag for event cloning
# - Renamed generated_event to crypticsky_grab_event_from_map (was confusing)
# - Added possibility to spawn a follower in a specific spot
# - Added function to change self-switches long distance
# - Updated default map values to be @game_map instead of 0
# 09.03.2025
# - Bug fixes
# 03.04.2025
# - Bug fixes
#
#==============================================================================
# ▼ Credits
# =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
#
# Originally edited for RPG Maker XP in 2012 by Wrinkle
# Source: https://rmrk.net/index.php?topic=49541.0
# Based on Yanfly Engine Ace - Spawn Event v1.00
# Credit to Modern Algebra for fixing the graphic refresh bug
# Credit to unknown author (Possibly Drakhaine) for self-switch changing code
# Source: https://www.rpg-maker.fr/scripts-490-interrupteurs-locaux-a-distance.html
# 2023-2024 PSDK overhaul by CrypticSky
#
#==============================================================================
# ▼ Introduction
# =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
# For those who would like to spawn pre-made events from the current map or
# even other maps, this script allows you to do so. With the option of spawning
# the events as a follower,at specific locations or a random spot, you can have
# events spawn using simple script calls. The events remain until a map change.
#
# Warning: This version of the plugin monkey-patches the Event initializer.
#
# -----------------------------------------------------------------------------
# Tags - Include this in the name of your event.
# -----------------------------------------------------------------------------
# [copymap= map_id,copyeventid= event_id]
#
# Replaces event with a perfect copy of another event, except for location and
# ID.
# Using 0 will default to the current map or current id.
#
# Example: [copymap=3,copyeventid=5] will fetch event 5 in map 3.
#
# -----------------------------------------------------------------------------
# Script Calls - These commands are used with script calls.
# -----------------------------------------------------------------------------
#
# # change_self_switch(event_id, switch, status, map_id=@map_id)
# Change a self-switch from a script. Leaving map_id empty will use the current
# map.
#
# Example: change_self_switch(5, "A", true)
# Will change the current map's Event 5's Switch A to true.
#
# # spawn_event_location(x, y, event_id)
#
# # spawn_event_location(x, y, event_id, map_id)
# This causes a new event to be created at location x,y on the current map with
# the data from the corresponding event and map ID.
# The map_id is where the event will be called from according to event_id.
# If no map_id is included it will call the event from your current map.
#
#
# # spawn_event_random_location(lower_x,higher_x,lower_y,higher_y,event_id)
#
# # spawn_event_random_location(lower_x,higher_x,lower_y,higher_y,event_id, map_id)
# This causes a new event to spawn somewhere random in the area defined by the
# x and y parameters. Please make sure lower_ is smaller than higher_ or you may
# get strange results.
#
#
# # spawn_event_follower(event_id)
#
# # spawn_event_follower(event_id, map_id, follow_this_event_id, movetocharacter)
#
# This causes a new event to spawn and start following the player or an event
# from the current map around.
# Leave follow_this_event_id at 0 to make it follow the player. The event will
# automatically put itself at the end of the tail of the player's follower
# chain.
# The new follower will move to what it follows unless you pass movetocharacter
# as false. (See PSDK documentation; not my function)
#
# # spawn_event_follower_at_location(event_id,dx,dy)
#
# # spawn_event_follower_at_location(event_id, dx, dy, map_id, follow_this_event_id, movetocharacter)
#
# Same as spawn_event_follower but allows specifying the position of the follower
# when it spawns.
#
#
#==============================================================================

#==============================================================================
# ■ Game_Map
#==============================================================================

class Game_Map
  #--------------------------------------------------------------------------
  # spawn_event_follower(event_id, dx, dy, map_id, follow_this_event_id, movetocharacter)
  #--------------------------------------------------------------------------
  def spawn_event_follower(event_id, dx, dy, map_id, follow_this_event_id, movetocharacter)
    key_id = crypticsky_create_event(map_id, event_id)
    @events[key_id].moveto(dx || @events[key_id].x, dy || @events[key_id].y)
    if follow_this_event_id == 0
      $game_player.follower_tail.set_follower(@events[key_id])
    else
      return unless event_exist_on_current_map?(follow_this_event_id)

      @events[follow_this_event_id].set_follower(@events[key_id])
    end
    @events[follow_this_event_id].move_follower_to_character if movetocharacter && follow_this_event_id != 0
    $scene.spriteset.wrinkle_refresh_event(@events[key_id])
    return @events[key_id].id
  end

  #--------------------------------------------------------------------------
  # new method: spawn_event
  #--------------------------------------------------------------------------
  def spawn_event(dx, dy, event_id, map_id)
    key_id = crypticsky_create_event(map_id, event_id)
    @events[key_id].moveto(dx, dy)
    $scene.spriteset.wrinkle_refresh_event(@events[key_id])
    return @events[key_id].id
  end

  #--------------------------------------------------------------------------
  # new method: crypticsky_create_event
  #--------------------------------------------------------------------------
  def crypticsky_create_event(map_id, event_id)
    event = crypticsky_generate_event_data(map_id, event_id)
    return 0 if event.nil?

    key_id = @events.keys.max + 1
    event = crypticsky_give_new_ids(event, key_id)
    @events[key_id] = Game_Event.new(@map_id, event)
    return key_id
  end

  #--------------------------------------------------------------------------
  # new method: crypticsky_generate_event_data
  #--------------------------------------------------------------------------

  def crypticsky_generate_event_data(map_id, event_id)
    map_id = @map_id if map_id == 0
    map = load_data(format('Data/Map%03d.rxdata', map_id))
    event = crypticsky_grab_event_from_map(map, event_id)
    return event
  end

  #--------------------------------------------------------------------------
  # new method: crypticsky_give_new_ids
  #--------------------------------------------------------------------------
  def crypticsky_give_new_ids(event, key_id)
    event.id = key_id
    map.events.eac
    event.id = event.id + 1 while event_exist_on_current_map?(event.id)
    return event
  end

  #--------------------------------------------------------------------------
  # new method: crypticsky_grab_event_from_map
  #--------------------------------------------------------------------------
  def crypticsky_grab_event_from_map(map, event_id)
    return nil unless event_exist_on_current_map?(event_id)
  end

  #--------------------------------------------------------------------------
  # new method: event_exist_on_current_map?
  #--------------------------------------------------------------------------
  def event_exist_on_current_map?(event_id)
    return @events.any? { |map_events| map_events[1].id == event_id }
  end
end

#==============================================================================
# ■ Game_Interpreter
#==============================================================================

class Interpreter
  #--------------------------------------------------------------------------
  # new method: change_self_switch
  #--------------------------------------------------------------------------
  def change_self_switch(event_id, switch, status, map_id = @map_id)
    set_self_switch(status, switch, event_id, map_id)
    return true
  end

  # Note that PSDK already has set_local_variable(value, id_var, id_event = @event_id, id_map = @map_id)

  #--------------------------------------------------------------------------
  # new method: spawn_event_location
  #--------------------------------------------------------------------------
  def spawn_event_location(dx, dy, event_id, map_id = @map_id)
    map_id = @map_id if map_id == 0
    $game_map.spawn_event(dx, dy, event_id, map_id)
  end

  #--------------------------------------------------------------------------
  # new method: spawn_event_random_location
  #--------------------------------------------------------------------------
  def spawn_event_random_location(lower_x, higher_x, lower_y, higher_y, event_id, map_id = @map_id)
    map_id = @map_id if map_id == 0
    i = 0
    dx = 0
    dy = 0
    loop do
      dx = rand((higher_x - lower_x).abs) + [lower_x, higher_x].min
      dy = rand((higher_y - lower_y).abs) + [lower_y, higher_y].min
      break if $game_map.passable?(dx, dy, 0, nil)

      i += 1
      break if i > 100
    end
    if i > 100
      log_error('Spawn_event_random_location: No available space to spawn an event')
      return
    end
    $game_map.spawn_event(dx, dy, event_id, map_id)
  end

  #--------------------------------------------------------------------------
  # new method: spawn_event_follower
  #--------------------------------------------------------------------------
  def spawn_event_follower(event_id, map_id = @map_id, follow_this_event_id = 0, movetocharacter: true)
    map_id = @map_id if map_id == 0
    $game_map.spawn_event_follower(event_id, nil, nil, map_id, follow_this_event_id, movetocharacter)
  end

  #--------------------------------------------------------------------------
  # new method: spawn_event_follower_at_location
  #--------------------------------------------------------------------------
  def spawn_event_follower_at_location(event_id, dx, dy, map_id = @map_id, follow_this_event_id = 0, movetocharacter: true)
    map_id = @map_id if map_id == 0
    $game_map.spawn_event_follower(event_id, dx, dy, map_id, follow_this_event_id, movetocharacter)
  end
end

#==============================================================================
# ■ Scene_Map
#==============================================================================

class Scene_Map
  #--------------------------------------------------------------------------
  # public instance variables
  #--------------------------------------------------------------------------

  # @return the Spriteset
  attr_reader :spriteset
end

class Spriteset_Map
  #--------------------------------------------------------------------------
  # * Refresh Event
  #--------------------------------------------------------------------------

  def wrinkle_refresh_event(event)
    # Refresh new region event
    index = @character_sprites.size - 1
    @character_sprites.insert(index, Sprite_Character.new(@viewport1, event))
  end
end

class Game_Event < Game_Character
  # Tag that detect offset_screen_x
  CRYPTICSKY_COPY_EVENT_TAG = /\[copymap=([0-9\-]+),copyeventid=([0-9\-]+)\]/

  alias psdk_initialize initialize
  # Initialize the Game_Event with its map_id and its RPG::Event data
  # @param map_id [Integer] id of the map where the event is instanciated
  # @param event [RPG::Event] data of the event
  def initialize(map_id, event)
    # [RPG::Event] Copy of the dummy event
    dummy_event = event
    copy_map = 0
    copy_event_id = 0

    super()

    # Map ID being copied
    dummy_event.name.sub(CRYPTICSKY_COPY_EVENT_TAG) { copy_map = ::Regexp.last_match(1).to_i || map_id }

    # Event ID being copied
    dummy_event.name.sub(CRYPTICSKY_COPY_EVENT_TAG) { copy_event_id = ::Regexp.last_match(2).to_i || dummy_event.id }

    # replace event if this is a copy
    if copy_map.positive? && copy_event_id.positive? && (map_id != copy_map || dummy_event.id != copy_event_id)
      # [RPG::Event]
      new_event = $game_map.crypticsky_generate_event_data(copy_map, copy_event_id) || dummy_event
      new_event.id = dummy_event.id
      new_event.original_map = dummy_event.original_map || map_id
      new_event.original_id = dummy_event.original_id || dummy_event.id
      new_event.x = dummy_event.x
      new_event.y = dummy_event.y
    end

    psdk_initialize(map_id, new_event || event)
  end
end

#==============================================================================
#
# ▼ End of File
#
#==============================================================================
