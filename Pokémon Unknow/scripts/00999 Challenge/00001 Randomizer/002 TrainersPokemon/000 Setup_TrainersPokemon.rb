module PFM
  # The class responsible of managing the randomizer plugin
  class Randomizer
    # The class responsible of telling the state of the random trainer Pokemon mode
    class TrainersPokemon
      # Get the game state responsive of the whole game state
      # @return [PFM::GameState]
      attr_accessor :game_state

      # Set the state of the system
      # @param [Boolean]
      attr_writer :enabled

      # Set the db_symbol of the dex that will be sampled
      # @param [Symbol]
      attr_accessor :pokedex_symbol

      # Set the randomizer mode
      # @param [Symbol]
      attr_accessor :mode

      # Get the correspondance hash of the shuffle
      # @param [Hash]
      attr_accessor :correspondance_hash

      # Get the current seed
      # @param [Integer]
      attr_reader :seed

      # Create a new TrainersPokemon object
      # @param game_state [PFM::GameState] game state storing this instance
      def initialize(_game_state = PFM.game_state)
        @enabled = false
        @pokedex_symbol = :national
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
      end

      # Disable the Random mode
      def disable
        @enabled = false
      end

      # Switch between modes
      def switch
        @mode = @mode == :random ? :shuffle : :random
        log_info("The random trainer's pokemon mode has been switched to #{@mode}.")
        return
      end

      # Create a correspondance hash for shuffle
      def create_correspondance_hash(seed = nil)
        @seed = seed || Random.new_seed
        initial_order = data_dex(@pokedex_symbol).creatures.map(&:db_symbol)
        new_order = initial_order.dup.shuffle(random: Random.new(@seed))
        log_info('A correspondance Hash has been created.')
        initial_order.zip(new_order).to_h
      end

      # Explicit callable method that creates a new correspondance hash
      # @param seed [Integer, nil] potential seed used
      def shuffle_pokedex(seed = nil)
        @correspondance_hash = create_correspondance_hash(seed)
        log_info("The Pokedex has been shuffled! Type '$randomizer.trainers_pokemon.correspondance_hash' to get the new table.")
        log_info("New seed generated: #{@seed}") if seed.nil?
        return
      end
    end
  end
end
