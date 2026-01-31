module Configs
  KEY_TRANSLATIONS[:categories] = :categories
  KEY_TRANSLATIONS[:data] = :data
  
  module Project
    class Recipes
      # @return [Hash{Symbol => Hash}]
      attr_accessor :categories
      attr_accessor :data
    end
  end
  
  register(:recipes, 'recipes_config', :json, false, Project::Recipes)
end
