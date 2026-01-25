module PFM
  # The class responsible of telling the state of the system and eventual parameters
  class Randomizer
    # Get the game state responsive of the whole game state
    # @return [PFM::GameState]
    attr_accessor :game_state
    # Get the state of the wild pokemon module
    # @return [PFM::Randomizer::WildPokemon]
    attr_accessor :wild_pokemon
    # Get the state of the abilities module
    # @return [PFM::Randomizer::Abilities]
    attr_accessor :abilities
    # Get the state of the trainer's pokemon module
    # @return [PFM::Randomizer::TrainersPokemon]
    attr_accessor :trainers_pokemon
    # Get the state of the evolutions module
    # @return [PFM::Randomizer::Evolutions]
    attr_accessor :evolutions
    # Get the state of the moves module
    # @return [PFM::Randomizer::Moves]
    attr_accessor :moves
    # Get the state of the given pokemon module
    # @return [PFM::Randomizer::Moves]
    attr_accessor :given_pokemon
    # Get the current seed
    # @return [Integer]
    attr_accessor :seed

    # Create a new RandomWild object
    # @param game_state [PFM::GameState] game state storing this instance
    def initialize(game_state = PFM.game_state, seed = Random.new_seed)
      @game_state = game_state
      @seed = seed
    end

    ALL_RANDOMIZER = %i[wild_pokemon given_pokemon trainers_pokemon evolutions abilities moves]

    def each
      return to_enum(__method__) unless block_given?

      ALL_RANDOMIZER.each { |key| yield(send(key)) }
    end

    def each_with_key
      return to_enum(__method__) unless block_given?

      ALL_RANDOMIZER.each { |key| yield(send(key), key) }
    end

    # Enables all random modes
    def enable_all
      each(&:enable)
    end

    # Disables all random modes
    def disable_all
      each(&:disable)
    end

    # Shows if any of the randomizer modes is enabled.
    def enabled?
      return ALL_RANDOMIZER.any? { |mode| send(mode).enabled? }
    end

    # Method showing the states of the modules
    def list
      each_with_key do |randomizer, key|
        randomizer.enabled? ? log_info("#{key}: #{randomizer.enabled?}") : log_error("#{key}: #{randomizer.enabled?}")
      end
    end

    # Get the current seed, if none exists, create a new one
    # @return [Integer]
    def seed
      @seed ||= Random.new_seed
      return @seed
    end

    # Get a random pokemon
    # @param creature [PFM::Pokemon] the pokemon to be replaced
    # @param force_shiny [Boolean] if the pokemon should be forced shiny
    # @param no_shiny [Boolean] if the pokemon should not be shiny
    def randomize_pokemon(creature, force_shiny = false, no_shiny = false)
      return creature unless enabled?
      return creature if creature.randomizer_properties&.include?(:species)

      case wild_pokemon.mode
      when :random
        new_mon_symbol = data_dex(@pokedex_symbol).creatures.sample.db_symbol
      when :shuffle
        new_mon_symbol = wild_pokemon.correspondance_hash[creature.db_symbol]
      end

      # Get a random form in the possible existing, excluding megas
      new_mon_form = data_creature(new_mon_symbol).forms.select { |f| f.form < 30 }.sample.form

      new_pokemon = PFM::Pokemon.new(new_mon_symbol, creature.level, force_shiny, no_shiny, new_mon_form)
      new_pokemon.randomizer_properties[:species] ||= nil
      return new_pokemon
    end

    # Method displaying the choice message to manually toggle the modes in game
    def open_menu
      loop do
        choices = [
          "#{wild_pokemon.enabled?     ? "\\c[13]Wild Pokemon"      : "\\c[12]Wild Pokemon"}",
          "#{given_pokemon.enabled?    ? "\\c[13]Given Pokemon"     : "\\c[12]Given Pokemon"}",
          "#{trainers_pokemon.enabled? ? "\\c[13]Trainers' Pokemon" : "\\c[12]Trainers' Pokemon"}",
          "#{evolutions.enabled?       ? "\\c[13]Evolutions"        : "\\c[12]Evolutions"}",
          "#{abilities.enabled?        ? "\\c[13]Abilities"         : "\\c[12]Abilities"}",
          "#{moves.enabled?            ? "\\c[13]Moves"             : "\\c[12]Moves"}",
          "Exit"
        ]
        choice = $scene.display_message("Toggle Randomizer Modes:", 1, *choices)
        break if choice == 6
        send(ALL_RANDOMIZER[choice]).enabled? ? send(ALL_RANDOMIZER[choice]).disable : send(ALL_RANDOMIZER[choice]).enable
      end
    end
  end

  class << self
    # Get the class handling the Random mode in the game
    # @return [Class<Randomizer>]
    attr_accessor :randomizer_class
  end

  class GameState
    # The Random Mode
    # @return [PFM::RandomWild]
    attr_accessor :randomizer

    on_player_initialize(:randomizer) { @randomizer = PFM.randomizer_class.new(self) }
    on_expand_global_variables(:randomizer) do
      @randomizer ||= PFM.randomizer_class.new(self)
      @randomizer.wild_pokemon ||= PFM::Randomizer::WildPokemon.new
      @randomizer.abilities ||= PFM::Randomizer::Abilities.new
      @randomizer.trainers_pokemon ||= PFM::Randomizer::TrainersPokemon.new
      @randomizer.evolutions ||= PFM::Randomizer::Evolutions.new
      @randomizer.moves ||= PFM::Randomizer::Moves.new
      @randomizer.given_pokemon ||= PFM::Randomizer::GivenPokemon.new
      # Variable containing the Random Mode Information
      $randomizer = @randomizer
      @randomizer.game_state = self
    end
  end
end

PFM.randomizer_class = PFM::Randomizer
