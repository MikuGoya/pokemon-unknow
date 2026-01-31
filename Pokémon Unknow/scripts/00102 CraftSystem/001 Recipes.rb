# ============================================================
# CraftSystem::Recipes
# ------------------------------------------------------------
# Loads and exposes crafting recipes from JSON configuration.
# ============================================================
module CraftSystem
  module Recipes
    module_function
    
    # @return [Hash{Symbol => Hash}]
    def data
      @data ||= normalize(Configs.recipes.data)
    end
    
    # @param key [Symbol]
    # @return [Hash, nil]
    def [](key)
      data[key]
    end
    
    # @return [Array<Symbol>]
    def keys
      data.keys
    end
    
    def categories
      @categories ||= Configs.recipes.categories
    end
    
    # -------------------------
    # Normalization
    # -------------------------
    
    def normalize(raw)
      raw.transform_keys(&:to_sym).transform_values do |recipe|
        normalize_recipe(recipe)
      end
    end
    private :normalize
    
    def normalize_recipe(recipe)
      recipe[:ingredients]&.transform_keys!(&:to_sym)
      
      if (cond = recipe[:unlock_condition])
        cond[:type] = cond[:type].to_sym
        cond[:key]  = cond[:key].to_sym if cond[:key]
      end
      
      recipe[:result]   = recipe[:result].to_sym
      recipe[:category] = recipe[:category].to_sym
      
      recipe
    end
    private :normalize_recipe
  end
end
