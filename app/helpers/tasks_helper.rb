module TasksHelper
  def due_date_badge(task)
    return content_tag(:span, "No due date", class: "text-muted fst-italic") unless task.due_date.present?

    remaining = task.days_remaining

    if remaining > 0
      color_class = "bg-primary"
      label = remaining.to_s
      tooltip = "#{remaining} days remaining"
    elsif remaining == 0
      color_class = "bg-warning text-dark"
      label = "0"
      tooltip = "Due today"
    else
      color_class = "bg-danger"
      label = remaining.abs.to_s
      tooltip = "#{remaining.abs} days overdue"
    end

    safe_join([
      task.due_date.strftime("%A, %b %d, %Y"),
      content_tag(:span, label,
        class: "badge #{color_class} rounded-circle ms-2",
        style: "width: 35px; height: 35px; line-height: 35px; border-radius: 50%;",
        data: { bs_toggle: "tooltip", bs_title: tooltip }
      )
    ], " ")
  end
end
