module PFM
  # The class responsible of managing the randomizer plugin
  class Randomizer
    # The class responsible of telling the state of the random abilities mode
    class Abilities
      # Set the state of the system
      # @param [Boolean]
      attr_writer :enabled

      # Set the randomizer mode
      # @param [Symbol]
      attr_accessor :mode

      # Get the correspondance hash of the shuffle
      # @param [Hash]
      attr_accessor :correspondance_hash

      # Get the current seed
      # @param [Integer]
      attr_reader :seed

      ABILITIES_BANLIST = %i[__undef__]

      # Create a new RandomWild object
      # @param game_state [PFM::GameState] game state storing this instance
      def initialize(_game_state = PFM.game_state)
        @enabled = false
        @mode = :shuffle
        @correspondance_hash = create_correspondance_hash
      end

      # If the system is activated
      # @return [Boolean]
      def enabled?
        @enabled
      end

      # Enable the Random mode
      def enable
        @mode ||= :shuffle
        @correspondance_hash ||= create_correspondance_hash
        @enabled = true
        update_every_ability
      end

      # Disable the Random mode
      def disable
        @enabled = false
        update_every_ability
      end

      # Create a correspondance hash for shuffle
      # @param seed [Integer, nil] potential seed used
      def create_correspondance_hash(seed = nil)
        @seed = seed || Random.new_seed
        abilities_array = __game_data[:abilities__id].map(&:db_symbol).reject { |symbol| ABILITIES_BANLIST.include?(symbol) }
        log_info('A correspondance Hash has been created.')
        return abilities_array.zip(abilities_array.shuffle(random: Random.new(@seed))).to_h
      end

      # Switch between modes
      def switch
        @mode = @mode == :random ? :shuffle : :random
        log_info("The random abilities mode has been switched to #{@mode}.")
        nil
      end

      # Explicit callable method that creates a new correspondance hash
      # @param seed [Integer, nil] potential seed used
      def shuffle_abilities(seed = nil)
        @correspondance_hash = create_correspondance_hash(seed)
        log_info("The Abilities have been shuffled! Type '$randomizer.abilities.correspondance_hash' to get the new table.")
        log_info("New seed generated: #{@seed}") if seed.nil?
        nil
      end
      alias shuffle shuffle_abilities

      # Triggers `update_ability` for every Pokémon
      def update_every_ability
        log_info('Updating every ability')
        block = proc { |pokemon| pokemon&.update_ability }
        $actors.each(&block)
        $storage.each_pokemon(&block)
        $wild_battle.each_roaming_pokemon(&block)
      end

      alias hash correspondance_hash
    end
  end
end
