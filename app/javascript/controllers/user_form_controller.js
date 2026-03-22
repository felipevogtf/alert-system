import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["company", "role"]

  connect() {
    this.loadRoles()
  }

  companyChanged() {
    this.loadRoles()
  }

  loadRoles() {
    const companyId = this.companyTarget.value
    const url = `/roles/options${companyId ? `?company_id=${companyId}` : ""}`
    const currentRoleId = this.roleTarget.dataset.selected

    fetch(url, { headers: { "Accept": "application/json" } })
      .then(r => r.json())
      .then(roles => {
        this.roleTarget.innerHTML = '<option value="">Sin rol</option>'
        roles.forEach(role => {
          const option = document.createElement("option")
          option.value = role.id
          option.textContent = role.name
          if (String(role.id) === String(currentRoleId)) option.selected = true
          this.roleTarget.appendChild(option)
        })
      })
  }
}
