# frozen_string_literal: true
# helper functions
# mostly consisting of functions that should be in the base library

def maximize(window)
  gtk = Fiddle.dlopen('libgtk-3.so.0')
  gtk_window_maximize = Fiddle::Function.new(
    gtk['gtk_window_maximize'], [Fiddle::TYPE_VOIDP], Fiddle::TYPE_VOID
  )
  gtk_window_maximize.call(LibUI.control_handle(window.libui).to_i)
end

