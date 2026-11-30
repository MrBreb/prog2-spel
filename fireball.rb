class Fireball
    def initialize(dodger_x, dodger_y)
        @width = 15    #Kombinera dessa till en array senare (kanske)
        @height = 15   #Kombinera dessa till en array senare (kanske)
        @speed = 15
        @warning_lifetime = 0.2   #Varningens livstid i sekunder
        @fisnish_time = nil
        warning(dodger_x, dodger_y)
    end

    def warning(dodger_x, dodger_y)
        @warning_death_time = Gosu.milliseconds + @warning_lifetime * 1000  #Definerar ett värde på hur länge varningen ska existera
        @warning_height = 20
        @warning_width = 20

        angle = Gosu.random(0,2 * Math::PI)
        radius = 100

        @warning_pos_x = dodger_x + Math.cos(angle) * radius
        @warning_pos_y = dodger_y + Math.sin(angle) * radius
        
        randomize_spawn(dodger_x, dodger_y, angle)
    end

    def randomize_spawn(dodger_x, dodger_y, angle)
        radius = 450
        @pos_x = dodger_x + Math.cos(angle) * radius
        @pos_y = dodger_y + Math.sin(angle) * radius
        @spd_x = Math.cos(angle) * -@speed
        @spd_y = Math.sin(angle) * -@speed
    end

    

    def delay(delay_time)
        @finish_time ||= Gosu.milliseconds + delay_time * 1000  #"||" har jag lärt mig är en "conditinall assignment" som ändast deffinerar värdet ifall det värdet är nil, hindrar den från att deffineras 60 per sekund (i update)
        if Gosu.milliseconds >= @finish_time
            true
        else
            false
        end
    end

    def should_warning_remain
        return false if Gosu.milliseconds >= @warning_death_time
        (Gosu.milliseconds / 10).even?
    end

    def update
        @pos_x += @spd_x
        @pos_y += @spd_y
    end

    def draw
        Gosu.draw_rect(@pos_x, @pos_y, @width/2, @height/2, Gosu::Color::RED)

        if Gosu.milliseconds <= @warning_death_time
            if (Gosu.milliseconds / 10).even?
                Gosu.draw_rect(@warning_pos_x, @warning_pos_y, @warning_width/2, @warning_height/2, Gosu::Color::RED)
            end
        end
    end
end