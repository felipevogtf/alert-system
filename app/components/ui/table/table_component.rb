class Ui::Table::TableComponent < ViewComponent::Base
  renders_one :head
  renders_one :body

  def initialize(pagy:, empty_message: "No hay registros", empty_description: nil)
    @pagy = pagy
    @empty_message = empty_message
    @empty_description = empty_description
  end

  def any?
    @pagy.count > 0
  end
end
