class FancyMicrowave
  attr_reader :display, :buttons, :memory

  def initialize(display = '0', buttons = [], memory = [])
    @buttons = buttons
    @display = display
    @memory = memory
  end

  def clone
    FancyMicrowave.new(@display, @buttons.clone, @memory.clone)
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
    @display = ((display.to_i * 10) + value).to_s
  end

  def multiply(value)
    @display = (display.to_i * value).to_s
  end

  def divide(value)
    @display = (display.to_i / value).to_s
  end

  def translate(from, to)
    @display = display.gsub from, to
  end

  def octal
    @display = format '%o', display.to_i
  end

  def to_s
    "\"#{display}\" -- #{memory.join}"
  end
end
