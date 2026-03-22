module ApplicationHelper
  def safe_return_to(fallback)
    path = params[:return_to]
    return fallback unless path.present?
    uri = URI.parse(path)
    uri.relative? && uri.path.start_with?("/") ? path : fallback
  rescue URI::InvalidURIError
    fallback
  end

  def sidebar_link(label, path, controller_name:, &block)
    active = current_page?(path) || request.path.start_with?(path == root_path ? "\0" : path)
    css = active \
      ? "flex items-center gap-3 px-3 py-2 bg-white text-slate-900 ring-1 ring-slate-200 rounded-md font-medium shadow-xs" \
      : "flex items-center gap-3 px-3 py-2 text-slate-500 rounded-md font-medium hover:text-slate-700 hover:bg-slate-200/50"
    link_to path, class: css do
      concat capture(&block)
      concat label
    end
  end
end
