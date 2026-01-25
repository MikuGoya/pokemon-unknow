module Battle
  class Logic
    class BattleInfo
      module RandomTrainers
        # Add a trainer to the battle_info object
        # @param battle_info [BattleInfo]
        # @param bank [Integer] bank of the trainer
        # @param id_trainer [Integer] ID of the trainer in the database
        def add_trainer(battle_info, bank, id_trainer)
          trainer = data_trainer(id_trainer)
          klass = trainer.class_name
          battler = trainer.resources
          name = trainer.name
          party = trainer.party.map(&:to_creature)

          ### Ajout Randomizer
          rand = PFM.game_state.randomizer.trainers_pokemon
          party = randomize_trainer_party(party) if rand.enabled?
          ### Fin Ajout Randomizer

          bag = PFM::Bag.new
          victory_text = trainer.victory_text.empty? ? nil : trainer.victory_text
          defeat_text = trainer.victory_text.empty? ? nil : trainer.defeat_text
          trainer.bag_entries.each { |bag_entry| bag.add_item(bag_entry[:dbSymbol], bag_entry[:amount]) }
          battle_info.add_party(bank, party, name, klass, battler, bag, nil, trainer.ai, victory_text, defeat_text)
          # We add the base money only for the enemy side (prevents the ally to have a base money)
          battle_info.base_moneys[bank] << trainer.base_money if bank == 1
          battle_info.trainer_is_couple = battle_info.parties[1].size == 1 if bank == 1 && trainer.vs_type == 2
          battle_info.battle_id = trainer.battle_id if trainer.battle_id != 0
          change_battle_bgms(battle_info, trainer)
        end

        private

        # Randomize the trainer party
        # @param party [Array<PFM::Pokemon>] the party of the trainer
        # @return [Array<PFM::Pokemon>] the randomized party
        def randomize_trainer_party(party)
          return party.map do |party_member|
            # On ne randomise pas les acteurs joueurs
            next party_member if party_member.nil?

            next PFM.game_state.randomizer.randomize_pokemon(party_member, party_member.shiny?)
          end
        end
      end

      class << self
        prepend RandomTrainers
      end
    end
  end
end
