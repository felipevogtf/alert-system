class Ui::Table::TdComponent < ViewComponent::Base
  def initialize(muted: false, align: :left)
    @muted = muted
    @align = align
  end

  def css
    base = "px-6 py-5 text-sm"
    base += @muted ? " text-gray-400 tabular-nums" : " text-gray-900"
    base += " text-right" if @align == :right
    base
  end
end
