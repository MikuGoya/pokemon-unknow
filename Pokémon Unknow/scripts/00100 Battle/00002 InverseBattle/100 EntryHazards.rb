module Battle
  module Effects
    class ToxicSpikes
      module InverseBattle
        def on_switch_event(handler, who, with)
          return kill if with.grounded? && with.type_poison?
          return if with.grounded? && with.type_steel?
          return unless with.grounded?
          return if with.hold_item?(:heavy_duty_boots)
          return if with.type_flying?

          status = @power == 1 ? :poison : :toxic
          handler.logic.status_change_handler.status_change_with_process(status, with)
        end
      end

      prepend InverseBattle
    end
  end
end

module Battle
  module Effects
    class Spikes
      module InverseBattle
        def on_switch_event(handler, who, with)
          return unless with.grounded?
          return if with.has_ability?(:magic_guard)
          return if with.hold_item?(:heavy_duty_boots)
          return if with.type_flying?

          factor = 10 - power * 2 # 8 -> 6 -> 4
          hp = (with.max_hp / factor).clamp(1, Float::INFINITY)
          handler.logic.damage_handler.damage_change(hp, with)
          handler.scene.display_message_and_wait(parse_text_with_pokemon(19, 854, with))
        end
      end

      prepend InverseBattle
    end
  end
end
module Battle
  module Effects
    class StickyWeb
      module InverseBattle
        def on_switch_event(handler, who, with)
          return unless with.grounded?
          return if with.has_ability?(:magic_guard)
          return if with.hold_item?(:heavy_duty_boots)
          return if with.type_flying?

          handler.scene.display_message_and_wait(message(with))
          handler.logic.stat_change_handler.stat_change_with_process(:spd, -1, with, with.has_ability?(:mirror_armor) ? origin : nil)
        end
      end

      prepend InverseBattle
    end
  end
end
