module ApplicationHelper
  ALERT_CLASSES = {
    notice: "alert alert-info",
    success: "alert alert-success",
    error: "alert alert-warning",
    alert: "alert alert-danger"
  }.freeze

  # https://coderwall.com/p/jzofog/ruby-on-rails-flash-messages-with-bootstrap
  def flash_class(level)
    ALERT_CLASSES[level.to_sym]
  end

  def feather_icon(icon)
    tag.i nil, data: { feather: icon }
  end

  def admin_sidebar_nav_item(icon, label, path)
    tag.li link_to("#{feather_icon(icon)} #{label}".html_safe, path)
  end

  def admin_edit_button(obj)
    path = edit_polymorphic_path [ :admin, obj ].flatten
    link_to(feather_icon("edit-2"), path, aria: { label: "Edit" }, title: "Edit")
  end

  def admin_deactivate_button(obj, params = nil)
    path = polymorphic_path([ :admin, obj ].flatten, action: :deactivate)

    html_options = {
      method: :patch,
      aria: { label: "Deactivate" },
      title: "Deactivate"
    }

    if obj.is_a?(User) && current_user == obj
      html_options["data-confirm"] = "Are you sure you want to deactivate your account? You will not be able to sign in again."
    end

    if params
      html_options["params"] = params
    end

    button_to(feather_icon("toggle-left"), path, html_options)
  end

  def admin_reactivate_button(obj, params = nil)
    path = polymorphic_path([ :admin, obj ].flatten, action: :reactivate)

    html_options = {
      method: :patch,
      aria: { label: "Reactivate" },
      title: "Reactivate"
    }

    if params
      html_options["params"] = params
    end

    button_to(feather_icon("toggle-right"), path, html_options)
  end

  def admin_destroy_button(obj)
    path = polymorphic_path [ :admin, obj ].flatten
    html_options = {
      method: :delete,
      aria: { label: "Permanently delete" },
      title: "Permanently delete"
    }
    message = if obj.is_a?(User) && current_user == obj
      "Are you sure you want to delete your account? You will not be able to sign in again."
    else
      "Are you sure you want to permanently delete this record? This action cannot be undone."
    end
    html_options.merge!({ form: { data: { confirm: message } } })
    button_to(feather_icon("trash"), path, html_options)
  end
end
