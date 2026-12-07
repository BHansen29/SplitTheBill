import { Controller } from "@hotwired/stimulus"

export default class extends Controller {

  static values = { data: Array }

  connect() {
    if (document.documentElement.hasAttribute("data-turbo-preview")) return
    
    this.renderChart()
  }

  disconnect() {
    if (this.chart) {
      this.chart.destroy()
    }
  }

  renderChart() {
    const ctx = this.element.getContext('2d')
    
    if (!ctx) return

    const labels = this.dataValue.map(item => item.user.email)
    const values = this.dataValue.map(item => item.total_spent)

    if (this.chart) { this.chart.destroy() }

    this.chart = new Chart(ctx, {
      type: 'bar',
      data: {
        labels: labels,
        datasets: [{
          label: 'Total Spent ($)',
          data: values,
          backgroundColor: '#BB0000',
          borderColor: '#000000',
          borderWidth: 1
        }]
      },
      options: {
        responsive: true,
        scales: {
          y: { 
            beginAtZero: true,
            ticks: {
              callback: function(value) { return '$' + value }
            }
          }
        }
      }
    })
  }
}