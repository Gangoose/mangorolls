require 'glimmer-dsl-libui'
require_relative "hitbox"
require_relative "runtime"
require_relative "helpers"

include Glimmer

runtime = Runtime.new

music_file = nil

button = Hitbox.new(:rectangle, x: 20, y: 20, width: 180, height: 44)

app_window = window('music player', 1280, 720) {
  runtime.canvas = area {
    path { # declarative stable path (explicit path syntax for multiple shapes sharing attributes)
      rectangle(button.x, button.y, button.width, button.height)

      fill :blue
    }

    path

    # both events must be running in order for a click to register
    on_mouse_down do |e|
      button.mouse_down(e[:x], e[:y])
      # puts "down" if button.down
    end

    on_mouse_up do |e|
      button.mouse_up(e[:x], e[:y])
      music_file = open_file if button.up
    end

    # on_mouse_exited do
    #   button.mouse_exited
    #   puts "exited"
    # end

    on_mouse_moved do |e|
      # button.mouse_moved(e[:x], e[:y])
      # puts "moved" if button.moved
    end
  }
}

Glimmer::LibUI.timer(0.1) do
  puts music_file
  runtime.important_draw_loop_stuff
end

maximize(app_window)
app_window.show
