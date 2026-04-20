module ApplicationHelper
  def active_page?(path)
    if current_page?(path)
      {class: "nav-link active", "aria-current": "page"}
    else
      {class: "nav-link"}
    end
  end
end
