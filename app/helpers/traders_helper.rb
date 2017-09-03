module TradersHelper
  
  def option_val(value, current)
    return " value='#{value}' #{ value == current ? "selected='selected'" : ""} ".html_safe
  end
  
  def sortable_th(title, sorted_column, current_sorted_column, current_sorted_order)
    icon_classes =  if(sorted_column ==  current_sorted_column) then
      current_sorted_order == 'up' ? 'glyphicon-chevron-up' : 'glyphicon-chevron-down'
    else
      'glyphicon-chevron-up disabled'
    end
    content_tag(:th, class: 'sortable', 'data-sorted-column': sorted_column) do
      concat(content_tag(:i, class: "glyphicon #{icon_classes}"){})
      concat(content_tag(:span){' '})
      concat(content_tag(:span){ title} )
    end
  end
  
end
