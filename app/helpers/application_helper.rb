module ApplicationHelper
  def nav_link(name, path)
    is_active = (request.path === path)
    content_tag(:li, class: is_active ? "active" : '') do
      content_tag(:a, href: path) do
        name
      end
    end
  end
end
