class Ui::Breadcrumb::BreadcrumbComponent < ViewComponent::Base
  Item = Data.define(:label, :path)

  def initialize(items:)
    @items = items
  end
end
