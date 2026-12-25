# frozen_string_literal: true
# class for creating hitboxes for interactable elements

class Hitbox
  attr_accessor :type, :x, :y, :width, :height, :radius
  attr_reader :moved, :down, :up, :exited

  def initialize(type, x:, y:, width: 0, height: 0, radius: 0)
    @type = type
    @x = x
    @y = y
    @width = width
    @height = height
    @radius = radius
    mouse_exited
  end

  def mouse_moved(mx, my)
    @moved = hit?(mx, my)
    @exited = !@moved
    @up = false
  end

  def mouse_down(mx, my)
    @down = hit?(mx, my)
    @up = false
  end

  def mouse_up(mx, my)
    @up = @down && hit?(mx, my)
    @down = false
  end

  def mouse_exited
    @moved = false
    @down = false
    @up = false
    @exited = true
  end

  def hit?(mx, my)
    case type
    when :rectangle
      mx >= x && mx <= x + width && my >= y && my <= y + height
    when :circle
      (mx - x)**2 + (my - y)**2 <= radius**2
    end
  end
end