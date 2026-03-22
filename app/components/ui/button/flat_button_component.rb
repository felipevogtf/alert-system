class Ui::Button::FlatButtonComponent < ViewComponent::Base
  renders_one :icon

  def initialize(label:, path: nil, type: :link)
    @label = label
    @path = path
    @type = type
  end

  def submit?
    @type == :submit
  end
end
