module Battle
    class Move
        class WeatherTackle < Basic
          private
            def definitive_types(user, target)
                type = self.type
                type = 2 if $env.hardsun? || $env.sunny?
                type = 3 if $env.hardrain? || $env.rain?
                type = 6 if $env.hail? || $env.snow?
                type = 13 if $env.sandstorm?
                type = 18 if $env.twilight?
                exec_hooks(Move, :move_type_change, binding)
                return [*type]
              ensure
                log_data(format('types = %<types>s # ie: %<ie>s', types: type.to_s, ie: [*type].map { |t| data_type(t).name }.join(', ')))
              end

        end
        public
        Move.register(:s_weather_tackle, WeatherTackle)
    end
end
