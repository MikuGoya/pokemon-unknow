module Battle
    class Move
        class MaterialBeam < Basic  
           def definitive_types(user, target)
                type = user.type1
                exec_hooks(Move, :move_type_change, binding)
                return [*type]
              ensure
                log_data(format('types = %<types>s # ie: %<ie>s', types: type.to_s, ie: [*type].map { |t| data_type(t).name }.join(', ')))
              end
    end
    Move.register(:s_material_beam, MaterialBeam)
end
end