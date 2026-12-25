# frozen_string_literal: true
# runtime for the update loop

class Runtime
  attr_reader :seconds
  attr_accessor :canvas

  def initialize
    @seconds = 0.0
    @canvas = nil
  end

  def important_draw_loop_stuff
    @seconds += 0.1
    @canvas.queue_redraw_all
    true
  end
end