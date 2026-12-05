class FancyMicrowave
  attr_reader :buttons, :display, :display_size, :memory

  def initialize(buttons, display = '0', display_size = 4, memory = [])
    @buttons = buttons
    @display = display
    @display_size = display_size
    @memory = memory
  end

  def clone
    FancyMicrowave.new(buttons, display, display_size, memory.clone)
  end

  def press(button)
    @memory << button

    case
    when match = button.match(/\[(?<digit>\d)\]/)
      append match[:digit].to_i
    when match = button.match(/\[\*(?<digit>\d)\]/)
      multiply match[:digit].to_i
    when match = button.match(/\[\/(?<digit>\d)\]/)
      divide match[:digit].to_i
    when match = button.match(/\[(?<from>\d)->(?<to>\d)\]/)
      translate match[:from], match[:to]
    when button.match(/\[oct\]/)
      octal
    when button.match(/\[bksp\]/)
      divide 10
    else
      raise "Unknown button #{button}"
    end

    self
  end

  def append(value)
    new_display = ((display.to_i * 10) + value).to_s

    @display = new_display if new_display.size <= display_size || display == '0'
  end

  def multiply(value)
    new_display = (display.to_i * value).to_s

    @display = new_display if new_display.size <= display_size
  end

  def divide(value)
    @display = (display.to_i / value).to_s
  end

  def translate(from, to)
    @display = display.gsub from, to
  end

  def octal
    new_display = format '%o', display.to_i

    @display = new_display if new_display.size <= display_size
  end

  def to_s
    "\"#{display}\" -- #{memory.join}"
  end
end
