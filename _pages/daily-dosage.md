---
layout: page
title: Daily Dosage
permalink: /daily-dosage/
description: Personal accountability and daily progress tracker.
---

# Daily Dosage - Personal Accountability

<div class="daily-dosage-container">

## 📝 Today's TODO List

<div class="todo-section">
  <div class="todo-item">
    <input type="checkbox" id="task1" class="todo-checkbox">
    <label for="task1" class="todo-label">Task 1: [Add your task here]</label>
  </div>

  <div class="todo-item">
    <input type="checkbox" id="task2" class="todo-checkbox">
    <label for="task2" class="todo-label">Task 2: [Add your task here]</label>
  </div>

  <div class="todo-item">
    <input type="checkbox" id="task3" class="todo-checkbox">
    <label for="task3" class="todo-label">Task 3: [Add your task here]</label>
  </div>

  <div class="todo-item">
    <input type="checkbox" id="task4" class="todo-checkbox">
    <label for="task4" class="todo-label">Task 4: [Add your task here]</label>
  </div>

  <div class="todo-item">
    <input type="checkbox" id="task5" class="todo-checkbox">
    <label for="task5" class="todo-label">Task 5: [Add your task here]</label>
  </div>
</div>

## 📊 Daily Score

<div class="score-section">
  <div class="score-display">
    <div class="score-circle">
      <span id="completion-score">0/5</span>
      <div class="score-label">Completed</div>
    </div>
    <div class="score-percentage">
      <span id="completion-percentage">0%</span>
      <div class="percentage-label">Success Rate</div>
    </div>
  </div>
</div>

## 🌄 Day Summary - Landscape View

<div class="summary-section">
  <div class="summary-landscape">
    <div class="summary-input">
      <h3>How was your day?</h3>
      <textarea id="day-summary" placeholder="Describe your day in a few sentences... What went well? What challenges did you face? What did you learn?" rows="6"></textarea>
      <button id="save-summary" class="btn btn-primary">Save Summary</button>
    </div>

    <div class="summary-display" id="summary-display" style="display: none;">
      <h4>Today's Landscape:</h4>
      <div id="saved-summary" class="landscape-text"></div>
      <small class="text-muted">Saved on <span id="save-date"></span></small>
    </div>
  </div>
</div>

</div>

<style>
.daily-dosage-container {
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
}

.todo-section {
  background: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
  margin-bottom: 30px;
}

.todo-item {
  display: flex;
  align-items: center;
  margin-bottom: 15px;
  padding: 10px;
  background: white;
  border-radius: 6px;
  box-shadow: 0 1px 3px rgba(0,0,0,0.1);
}

.todo-checkbox {
  margin-right: 15px;
  transform: scale(1.2);
}

.todo-label {
  flex: 1;
  cursor: pointer;
  font-size: 16px;
}

.todo-item.completed .todo-label {
  text-decoration: line-through;
  color: #6c757d;
}

.score-section {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 30px;
  border-radius: 8px;
  margin-bottom: 30px;
  text-align: center;
}

.score-display {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 40px;
}

.score-circle {
  display: flex;
  flex-direction: column;
  align-items: center;
}

#completion-score {
  font-size: 2.5rem;
  font-weight: bold;
  margin-bottom: 5px;
}

.score-label {
  font-size: 0.9rem;
  opacity: 0.9;
}

.score-percentage {
  display: flex;
  flex-direction: column;
  align-items: center;
}

#completion-percentage {
  font-size: 2rem;
  font-weight: bold;
  margin-bottom: 5px;
}

.percentage-label {
  font-size: 0.9rem;
  opacity: 0.9;
}

.summary-section {
  background: #f8f9fa;
  padding: 30px;
  border-radius: 8px;
}

.summary-landscape {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  color: white;
  padding: 30px;
  border-radius: 12px;
  text-align: center;
}

.summary-input h3 {
  margin-bottom: 20px;
  color: white;
}

#day-summary {
  width: 100%;
  padding: 15px;
  border: none;
  border-radius: 8px;
  resize: vertical;
  font-family: inherit;
  margin-bottom: 15px;
}

.btn {
  background: rgba(255,255,255,0.2);
  color: white;
  border: 1px solid rgba(255,255,255,0.3);
  padding: 10px 20px;
  border-radius: 6px;
  cursor: pointer;
  transition: background 0.3s;
}

.btn:hover {
  background: rgba(255,255,255,0.3);
}

.landscape-text {
  background: rgba(255,255,255,0.1);
  padding: 20px;
  border-radius: 8px;
  margin: 15px 0;
  white-space: pre-wrap;
  text-align: left;
}

@media (max-width: 768px) {
  .score-display {
    flex-direction: column;
    gap: 20px;
  }

  .daily-dosage-container {
    padding: 10px;
  }
}
</style>

<script>
document.addEventListener('DOMContentLoaded', function() {
  const checkboxes = document.querySelectorAll('.todo-checkbox');
  const completionScore = document.getElementById('completion-score');
  const completionPercentage = document.getElementById('completion-percentage');

  function updateScore() {
    const checkedBoxes = document.querySelectorAll('.todo-checkbox:checked').length;
    const totalBoxes = checkboxes.length;

    completionScore.textContent = `${checkedBoxes}/${totalBoxes}`;
    completionPercentage.textContent = `${Math.round((checkedBoxes / totalBoxes) * 100)}%`;

    // Update visual styling
    checkboxes.forEach((checkbox, index) => {
      const todoItem = checkbox.closest('.todo-item');
      if (checkbox.checked) {
        todoItem.classList.add('completed');
      } else {
        todoItem.classList.remove('completed');
      }
    });
  }

  // Add event listeners to checkboxes
  checkboxes.forEach(checkbox => {
    checkbox.addEventListener('change', updateScore);
  });

  // Load saved data from localStorage
  const savedSummary = localStorage.getItem('dailyDosage-summary');
  const savedDate = localStorage.getItem('dailyDosage-date');

  if (savedSummary) {
    document.getElementById('summary-display').style.display = 'block';
    document.getElementById('saved-summary').textContent = savedSummary;
    document.getElementById('save-date').textContent = savedDate || 'Unknown date';
    document.getElementById('summary-input').style.display = 'none';
  }

  // Save summary functionality
  document.getElementById('save-summary').addEventListener('click', function() {
    const summary = document.getElementById('day-summary').value.trim();
    if (summary) {
      const now = new Date();
      const dateString = now.toLocaleDateString() + ' at ' + now.toLocaleTimeString();

      localStorage.setItem('dailyDosage-summary', summary);
      localStorage.setItem('dailyDosage-date', dateString);

      document.getElementById('summary-display').style.display = 'block';
      document.getElementById('saved-summary').textContent = summary;
      document.getElementById('save-date').textContent = dateString;
      document.getElementById('summary-input').style.display = 'none';
    }
  });

  // Initialize score
  updateScore();
});
</script>
