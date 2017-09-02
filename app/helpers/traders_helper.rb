module TradersHelper
  def option_val(value, current)
    return " value='#{value}' #{ value == current ? "selected='selected'" : ""} ".html_safe
  end
end
