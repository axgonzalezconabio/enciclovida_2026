// app/javascript/controllers/search_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "results", "autocomplete"]
  
  connect() {
    this.debounceTimer = null
    this.hideTimeout = null
  }
  
  updateAutocomplete() {
    clearTimeout(this.debounceTimer)
    const query = this.inputTarget.value
    
    if (query.length < 2) {
      this.hideAutocomplete()
      return
    }
    
    this.debounceTimer = setTimeout(() => {
      this.fetchAutocomplete(query)
    }, 300)
  }
  
  fetchAutocomplete(query) {
    fetch(`/autocomplete?q=${encodeURIComponent(query)}`)
      .then(response => response.json())
      .then(data => this.renderAutocomplete(data))
  }
  
  renderAutocomplete(items) {
    if (items.length === 0) {
      this.hideAutocomplete()
      return
    }
    
    const html = items.map(item => `
      <div class="px-4 py-2 hover:bg-gray-100 cursor-pointer border-b"
           data-action="click->search#selectAutocomplete"
           data-cientifico="${item.nombre_cientifico}"
           data-comun="${item.nombre_comun}">
        <div class="font-semibold">${item.nombre_cientifico}</div>
        <div class="text-sm text-gray-600">${item.nombre_comun}</div>
      </div>
    `).join('')
    
    this.autocompleteTarget.innerHTML = html
    this.showAutocomplete()
  }
  
  selectAutocomplete(event) {
    const cientifico = event.currentTarget.dataset.cientifico
    this.inputTarget.value = cientifico
    this.hideAutocomplete()
    this.search()
  }
  
  search() {
    const query = this.inputTarget.value
    
    if (query.length < 2) {
      this.resultsTarget.innerHTML = ""
      return
    }
    
    fetch(`/search?q=${encodeURIComponent(query)}`, {
      headers: { "Accept": "application/json" }
    })
    .then(response => response.text())
    .then(html => {
      this.resultsTarget.innerHTML = html
    })
  }
  
  showAutocomplete() {
    clearTimeout(this.hideTimeout)
    this.autocompleteTarget.classList.remove('hidden')
  }
  
  hideAutocomplete() {
    this.hideTimeout = setTimeout(() => {
      this.autocompleteTarget.classList.add('hidden')
    }, 200)
  }
}