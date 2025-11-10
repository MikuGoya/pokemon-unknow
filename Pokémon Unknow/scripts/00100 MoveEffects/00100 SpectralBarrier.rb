module Battle
  module Effects
      class SpectralBarrier < AuroraVeil
    
        def on_switch_event(handler, who, with)
            kill if who == @origin
        end

        def name
            return :spectral_barrier
        end
      end
  end
end
 
