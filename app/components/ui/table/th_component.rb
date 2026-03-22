class Ui::Table::ThComponent < ViewComponent::Base
  def initialize(label:, align: :left)
    @label = label
    @align = align
  end

  def css
    base = "px-6 py-4 text-sm font-bold uppercase text-slate-500"
    @align == :right ? "#{base} text-right" : base
  end
end
