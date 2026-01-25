module Scheduler
  add_proc(:on_scene_switch, GamePlay::Load, 'Randomizer: add randomizer_properties', 1000) do
    next unless $scene.is_a?(Scene_Map)

    log_info('Randomizer: adding randomizer_properties to all pokemon')
    block = proc { |pokemon| pokemon&.randomizer_properties ||= {} }
    $actors.each(&block)
    $storage.each_pokemon(&block)
    $wild_battle.each_roaming_pokemon(&block)
  end
end
