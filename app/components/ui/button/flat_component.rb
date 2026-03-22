class Ui::Button::FlatComponent < ViewComponent::Base
  renders_one :icon

  def initialize(label:, path:)
    @label = label
    @path = path
  end
end
