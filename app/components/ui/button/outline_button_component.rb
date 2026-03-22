class Ui::Button::OutlineButtonComponent < ViewComponent::Base
  renders_one :icon

  COLORS = {
    default: "text-slate-600 border-slate-200 hover:bg-slate-100 hover:border-slate-300",
    danger:  "text-red-500 border-red-200 hover:bg-red-50 hover:border-red-300"
  }.freeze

  def initialize(label:, path:, color: :default, type: :link, confirm: nil)
    @label = label
    @path = path
    @color = color
    @type = type
    @confirm = confirm
  end

  def css
    base = "inline-flex items-center gap-2 text-sm font-semibold border px-5 py-3 rounded-md active:scale-95 transition-all"
    "#{base} #{COLORS[@color]}"
  end

  def delete?
    @type == :delete
  end
end
