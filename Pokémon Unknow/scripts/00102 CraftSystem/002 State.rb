# ============================================================
# CraftSystem::State
# ------------------------------------------------------------
# Stores runtime crafting state (unlocked recipes).
# This module is save-friendly.
# ============================================================

module CraftSystem
  module State
    module_function
    
    # Internal unlocked recipes hash.
    #
    # @return [Hash{Symbol => Boolean}]
    def unlocked
      $craft_unlocked ||= {}
    end
    
    # Check if a recipe is unlocked.
    #
    # @param key [Symbol]
    # @return [Boolean]
    def unlocked?(key)
      unlocked[key] == true
    end
    
    # Unlock a recipe.
    #
    # @param key [Symbol]
    # @return [void]
    def unlock(key)
      unlocked[key] = true
    end
    
    # Lock a recipe.
    #
    # @param key [Symbol]
    # @return [void]
    def lock(key)
      unlocked.delete(key)
    end
  end
end
