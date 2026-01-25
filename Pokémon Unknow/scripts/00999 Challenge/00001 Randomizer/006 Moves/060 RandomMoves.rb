module PFM
  class Pokemon
    module RandomMoves
      # Check if the Pokemon can learn a new skill and make it learn the skill
      # @param silent [Boolean] if the skill is automatically learnt or not (false = show skill learn interface & messages)
      # @param level [Integer] The level to check in order to learn the moves (<= 0 = evolution)
      def check_skill_and_learn(silent = false, level = @level)
        return super unless PFM.game_state.randomizer.moves.enabled?

        @randomized = true

        learn_move = proc do |db_symbol|
          next if skill_learnt?(db_symbol)
          next GamePlay.open_move_teaching(self, db_symbol) unless silent

          @skills_set << PFM::Skill.new(db_symbol)
          @skills_set.shift if @skills_set.size > 4
          @skill_learnt << db_symbol unless @skill_learnt.include?(id) || @skill_learnt.include?(db_symbol)
        end

        if level <= 0
          data.move_set.select(&:evolution_learnable?).each do
            learn_move.call(randomize_move)
          end
        else
          data.move_set.select { |move| move.level_learnable? && move.level == level }.each do
            learn_move.call(randomize_move)
          end
        end

        @randomized = false
      end

      # Learn a new skill
      # @param db_symbol [Symbol] db_symbol of the move in the database
      # @return [Boolean, nil] true = learnt, false = already learnt, nil = couldn't learn
      def learn_skill(db_symbol)
        move = data_move(db_symbol)
        move = data_move(randomize_move) if PFM.game_state.randomizer.moves.enabled? && !@randomized

        return false if skill_learnt?(move.db_symbol, only_in_move_set: false)
        if @skills_set.size < 4
          @skills_set << PFM::Skill.new(move.db_symbol)
          @skill_learnt << move.db_symbol unless @skill_learnt.include?(move.id) || @skill_learnt.include?(move.db_symbol)
          form_calibrate if data.db_symbol == :keldeo
          return true
        end
        return nil
      end

      # Get the list of all the skill the Pokemon can learn again
      # @param mode [Integer] Define the moves that can be learnt again :
      #   1 = breed_moves + learnt + potentially_learnt
      #   2 = all moves
      #   other = learnt + potentially_learnt
      # @return [Array<Symbol>]
      def remindable_skills(mode = 0)
        return super unless PFM.game_state.randomizer.moves.enabled?

        if randomizer_properties[:moves].nil? || randomizer_properties[:moves].empty?
          move_set = data.move_set
          level = mode == 2 ? Float::INFINITY : @level

          moves = move_set.select { |move| move.level_learnable? && level >= move.level }.map(&:move)
          moves.concat(move_set.select { |move| move.breed_learnable? || move.evolution_learnable? }.map(&:move)) if mode == 1 || mode == 2

          randomizer_properties[:moves] = moves.map { randomize_move }
        end

        moves = randomizer_properties[:moves]
        moves.concat(@skill_learnt.map { |move| move.is_a?(Integer) ? data_move(move).db_symbol : move })

        return (moves - skills_set.map(&:db_symbol)).uniq
      end

      SHOULD_NOT_BE_SELECTED = %i[
        struggle
        breakneck_blitz
        breakneck_blitz2
        all_out_pummeling
        all_out_pummeling2
        supersonic_skystrike
        supersonic_skystrike2
        acid_downpour
        acid_downpour2
        tectonic_rage
        tectonic_rage2
        continental_crush
        continental_crush2
        savage_spin_out
        savage_spin_out2
        never_ending_nightmare
        never_ending_nightmare2
        corkscrew_crash
        corkscrew_crash2
        inferno_overdrive
        inferno_overdrive2
        hydro_vortex
        hydro_vortex2
        bloom_doom
        bloom_doom2
        gigavolt_havoc
        gigavolt_havoc2
        shattered_psyche
        shattered_psyche2
        subzero_slammer
        subzero_slammer2
        devastating_drake
        devastating_drake2
        black_hole_eclipse
        black_hole_eclipse2
        twinkle_tackle
        twinkle_tackle2
        catastropika
        sinister_arrow_raid
        malicious_moonsault
        oceanic_operetta
        guardian_of_alola
        soul_stealing_7_star_strike
        stoked_sparksurfer
        pulverizing_pancake
        extreme_evoboost
        genesis_supernova
        s10_000_000_volt_thunderbolt
      ]

      private

      # Get a random move from the entire skill list, excluding moves with 1 pp that aren't status (Z Moves)
      # @return [Symbol] db_symbol of the move sampled
      def randomize_move
        return each_data_move.reject { |move| SHOULD_NOT_BE_SELECTED.include?(move.db_symbol) }.sample.db_symbol
      end
    end
  end
end

PFM::Pokemon.prepend(PFM::Pokemon::RandomMoves)
