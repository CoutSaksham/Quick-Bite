import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "template"]

  add() {
    const index = Date.now().toString()
    const fields = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, index)
    this.containerTarget.insertAdjacentHTML("beforeend", fields)
  }

  remove(event) {
    const row = event.target.closest("[data-nested-fields-row]")
    if (!row) return

    if (row.dataset.newRecord === "true") {
      row.remove()
      return
    }

    row.querySelector("input[name*='[_destroy]']").value = "1"
    row.hidden = true
  }
}
