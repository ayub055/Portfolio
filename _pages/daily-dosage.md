---
layout: page
title: Daily Dosage
permalink: /daily-dosage/
description: Personal accountability and daily progress tracker.
nav: true
nav_order: 6
---

# Write on Wall - Daily Thoughts & Quotes

<div class="wall-container">

<!-- Wall Header -->
<div class="wall-header">
  <h2>My Daily Wall</h2>
  <p>Share your thoughts, quotes, and daily reflections</p>
</div>

<!-- Add New Entry -->
<div class="add-entry-section">
  <div class="entry-input-container">
    <textarea id="new-entry" placeholder="What's on your mind today? Share a quote, feeling, or thought..." rows="4" maxlength="500"></textarea>
    <div class="entry-controls">
      <span id="char-count">0/500</span>
      <button id="post-entry" class="post-btn">Post to Wall</button>
    </div>
  </div>
</div>

<!-- Wall Entries -->
<div id="wall-entries" class="wall-entries">
  <!-- Entries will be displayed here -->
</div>

<!-- Empty State -->
<div id="empty-state" class="empty-state">
  <div class="empty-icon">📝</div>
  <h3>No entries yet</h3>
  <p>Start writing your first daily thought above!</p>
</div>

</div>

<style>
.wall-container {
  max-width: 700px;
  margin: 0 auto;
  padding: 20px;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

.wall-header {
  text-align: center;
  margin-bottom: 30px;
}

.wall-header h2 {
  color: #333;
  font-size: 2rem;
  font-weight: 600;
  margin-bottom: 8px;
}

.wall-header p {
  color: #666;
  font-size: 1rem;
  margin: 0;
}

.add-entry-section {
  margin-bottom: 40px;
}

.entry-input-container {
  background: #f8f9fa;
  border: 1px solid #e9ecef;
  border-radius: 12px;
  padding: 20px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.entry-input-container textarea {
  width: 100%;
  border: 1px solid #ddd;
  border-radius: 8px;
  padding: 12px;
  font-size: 16px;
  font-family: inherit;
  resize: vertical;
  margin-bottom: 12px;
  transition: border-color 0.3s ease;
}

.entry-input-container textarea:focus {
  outline: none;
  border-color: #007bff;
}

.entry-controls {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

#char-count {
  font-size: 0.9rem;
  color: #666;
}

.post-btn {
  background: #007bff;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 6px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  transition: background 0.3s ease;
}

.post-btn:hover {
  background: #0056b3;
}

.post-btn:disabled {
  background: #ccc;
  cursor: not-allowed;
}

.wall-entries {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.wall-entry {
  background: white;
  border: 1px solid #e9ecef;
  border-radius: 8px;
  padding: 20px;
  box-shadow: 0 1px 3px rgba(0,0,0,0.1);
  transition: box-shadow 0.3s ease;
}

.wall-entry:hover {
  box-shadow: 0 2px 8px rgba(0,0,0,0.15);
}

.entry-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
  padding-bottom: 8px;
  border-bottom: 1px solid #f0f0f0;
}

.entry-date {
  font-size: 0.9rem;
  color: #666;
  font-weight: 500;
}

.entry-content {
  font-size: 1rem;
  line-height: 1.6;
  color: #333;
  white-space: pre-wrap;
  margin: 0;
}

.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #666;
}

.empty-icon {
  font-size: 3rem;
  margin-bottom: 20px;
}

.empty-state h3 {
  font-size: 1.5rem;
  margin-bottom: 10px;
  color: #333;
}

.empty-state p {
  font-size: 1rem;
  margin: 0;
}

@media (max-width: 768px) {
  .wall-container {
    padding: 15px;
  }

  .wall-header h2 {
    font-size: 1.6rem;
  }

  .entry-input-container {
    padding: 15px;
  }

  .entry-controls {
    flex-direction: column;
    gap: 10px;
    align-items: stretch;
  }

  .post-btn {
    align-self: flex-end;
    width: auto;
  }

  .wall-entry {
    padding: 15px;
  }

  .entry-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }
}

/* Back Button & Edit Toggle */
.back-section {
  margin-bottom: 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.back-btn {
  background: #6c757d;
  color: white;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  font-size: 14px;
  transition: background 0.3s;
}

.back-btn:hover {
  background: #5a6268;
}

/* Edit Toggle Switch */
.edit-toggle {
  display: flex;
  align-items: center;
}

.toggle-label {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  color: #555;
}

.toggle-label input[type="checkbox"] {
  display: none;
}

.toggle-slider {
  position: relative;
  width: 44px;
  height: 24px;
  background: #ccc;
  border-radius: 24px;
  transition: background 0.3s;
}

.toggle-slider::before {
  content: '';
  position: absolute;
  top: 2px;
  left: 2px;
  width: 20px;
  height: 20px;
  background: white;
  border-radius: 50%;
  transition: transform 0.3s;
}

.toggle-label input[type="checkbox"]:checked + .toggle-slider {
  background: #28a745;
}

.toggle-label input[type="checkbox"]:checked + .toggle-slider::before {
  transform: translateX(20px);
}

/* Main Content Animation */
.main-content {
  animation: fadeInUp 0.6s ease-out;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* Top Row Layout */
.top-row {
  display: flex;
  gap: 20px;
  margin-bottom: 30px;
}

.todo-section {
  flex: 2;
  background: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  height: fit-content;
}

.score-section {
  flex: 1;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 20px;
  border-radius: 8px;
  text-align: center;
  box-shadow: 0 4px 6px rgba(0,0,0,0.1);
  display: flex;
  flex-direction: column;
  justify-content: center;
  height: fit-content;
  min-height: 120px;
}

.score-section p {
  margin: 8px 0;
  font-size: 16px;
  font-weight: bold;
}

.add-task-section {
  display: flex;
  gap: 10px;
  margin-bottom: 15px;
}

.task-input {
  flex: 1;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 6px;
  font-size: 14px;
  font-family: inherit;
}

.add-btn {
  background: #28a745;
  color: white;
  border: none;
  padding: 10px 16px;
  border-radius: 6px;
  cursor: pointer;
  font-size: 14px;
  transition: background 0.3s;
  white-space: nowrap;
}

.add-btn:hover {
  background: #218838;
}

.todo-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
  max-height: 300px;
  overflow-y: auto;
}

.todo-item {
  display: flex;
  align-items: center;
  padding: 12px;
  background: white;
  border: 1px solid #ddd;
  border-radius: 6px;
  box-shadow: 0 1px 3px rgba(0,0,0,0.1);
  transition: all 0.3s ease;
}

.todo-item:hover {
  box-shadow: 0 2px 6px rgba(0,0,0,0.15);
}

.todo-checkbox {
  margin-right: 12px;
  transform: scale(1.1);
  cursor: pointer;
}

.todo-label {
  flex: 1;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
}

.todo-item.completed {
  background: #f8fff8;
  border-color: #28a745;
}

.todo-item.completed .todo-label {
  text-decoration: line-through;
  color: #28a745;
  font-weight: normal;
}

.todo-item.completed .todo-checkbox {
  cursor: not-allowed;
  opacity: 0.6;
}

.remove-task-btn {
  background: #dc3545;
  color: white;
  border: none;
  border-radius: 50%;
  width: 24px;
  height: 24px;
  cursor: pointer;
  font-size: 16px;
  font-weight: bold;
  line-height: 1;
  padding: 0;
  margin-left: auto;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s ease;
  flex-shrink: 0;
}

.remove-task-btn:hover {
  background: #c82333;
  transform: scale(1.1);
}

.read-only-mode .remove-task-btn {
  display: none !important;
}

/* Summary Section - Full Width */
.summary-section {
  background: #f8f9fa;
  padding: 25px;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

/* Read-only mode styles */
.read-only-mode .add-task-section,
.read-only-mode .summary-section .input-section {
  display: none !important;
}

.read-only-mode .todo-checkbox {
  pointer-events: none;
  opacity: 0.6;
}

.read-only-mode .summary-section {
  padding: 20px;
}

.summary-section textarea {
  width: 100%;
  padding: 15px;
  border: 1px solid #ddd;
  border-radius: 6px;
  resize: vertical;
  font-family: inherit;
  font-size: 16px;
  margin-bottom: 15px;
  line-height: 1.5;
}

.save-btn {
  background: #007bff;
  color: white;
  border: none;
  padding: 12px 24px;
  border-radius: 6px;
  cursor: pointer;
  font-size: 16px;
  transition: background 0.3s;
}

.save-btn:hover {
  background: #0056b3;
}

.summary-display {
  margin-top: 20px;
  padding: 20px;
  background: #f0f8ff;
  border: 1px solid #cce7ff;
  border-radius: 6px;
}

.summary-display h4 {
  margin: 0 0 15px 0;
  color: #333;
  font-size: 18px;
}

@media (max-width: 768px) {
  .daily-dosage-container {
    padding: 15px;
    max-width: 100%;
  }

  .date-landing {
    min-height: 30vh;
  }

  .daily-entry {
    padding: 18px 20px;
    max-width: 400px;
  }

  .current-date {
    font-size: 1.1rem;
  }

  .day-summary-preview {
    font-size: 0.9rem;
  }

  .back-section {
    margin-bottom: 15px;
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }

  .back-btn {
    font-size: 12px;
    padding: 6px 12px;
    align-self: flex-start;
  }

  .edit-toggle {
    align-self: flex-start;
  }

  .toggle-label {
    font-size: 12px;
  }

  /* Stack top row vertically on mobile */
  .top-row {
    flex-direction: column;
    gap: 15px;
  }

  .todo-section {
    flex: none;
    padding: 15px;
  }

  .score-section {
    flex: none;
    padding: 15px;
    min-height: auto;
  }

  .score-section p {
    font-size: 14px;
  }

  .add-task-section {
    flex-direction: column;
    gap: 8px;
  }

  .add-btn {
    width: 100%;
    padding: 10px;
    font-size: 14px;
  }

  .task-input {
    font-size: 14px;
    padding: 10px;
  }

  .todo-list {
    max-height: 250px;
  }

  .todo-item {
    padding: 10px;
  }

  .todo-label {
    font-size: 14px;
  }

  .remove-task-btn {
    width: 20px;
    height: 20px;
    font-size: 14px;
  }

  .summary-section {
    padding: 20px;
  }

  .summary-section textarea {
    font-size: 14px;
  }

  .save-btn {
    padding: 10px 20px;
    font-size: 14px;
  }
}
</style>

<script>
<script>
document.addEventListener('DOMContentLoaded', function() {
  // Elements
  const newEntryTextarea = document.getElementById('new-entry');
  const postBtn = document.getElementById('post-entry');
  const charCount = document.getElementById('char-count');
  const wallEntries = document.getElementById('wall-entries');
  const emptyState = document.getElementById('empty-state');

  let entries = loadEntries();

  // Load entries from localStorage
  function loadEntries() {
    const savedEntries = localStorage.getItem('wall-entries');
    return savedEntries ? JSON.parse(savedEntries) : [];
  }

  // Save entries to localStorage
  function saveEntries() {
    localStorage.setItem('wall-entries', JSON.stringify(entries));
  }

  // Update character count
  function updateCharCount() {
    const currentLength = newEntryTextarea.value.length;
    charCount.textContent = `${currentLength}/500`;

    // Enable/disable post button
    postBtn.disabled = currentLength === 0 || currentLength > 500;
  }

  // Add new entry
  function addEntry(content) {
    if (content.trim()) {
      const entry = {
        content: content.trim(),
        timestamp: new Date().toISOString(),
        date: new Date().toLocaleDateString('en-US', {
          weekday: 'long',
          year: 'numeric',
          month: 'long',
          day: 'numeric'
        })
      };

      entries.unshift(entry); // Add to beginning (newest first)
      saveEntries();
      renderEntries();
      newEntryTextarea.value = '';
      updateCharCount();

      // Hide empty state if this is the first entry
      if (entries.length === 1) {
        emptyState.style.display = 'none';
      }
    }
  }

  // Render all entries
  function renderEntries() {
    wallEntries.innerHTML = '';

    entries.forEach((entry, index) => {
      const entryElement = document.createElement('div');
      entryElement.className = 'wall-entry';

      // Format timestamp for display
      const entryDate = new Date(entry.timestamp);
      const timeString = entryDate.toLocaleTimeString('en-US', {
        hour: 'numeric',
        minute: '2-digit',
        hour12: true
      });

      entryElement.innerHTML = `
        <div class="entry-header">
          <div class="entry-date">${entry.date} at ${timeString}</div>
        </div>
        <div class="entry-content">${entry.content}</div>
      `;

      wallEntries.appendChild(entryElement);
    });
  }

  // Event listeners
  newEntryTextarea.addEventListener('input', updateCharCount);

  postBtn.addEventListener('click', function() {
    addEntry(newEntryTextarea.value);
  });

  newEntryTextarea.addEventListener('keypress', function(e) {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      if (!postBtn.disabled) {
        addEntry(newEntryTextarea.value);
      }
    }
  });

  // Initialize
  updateCharCount();
  renderEntries();

  // Show/hide empty state
  if (entries.length === 0) {
    emptyState.style.display = 'block';
  } else {
    emptyState.style.display = 'none';
  }
});
</script>
  // Initialize date display and summary preview
  function initializeDateDisplay() {
    const currentDateElement = document.getElementById('current-date');
    const summaryPreviewElement = document.getElementById('day-summary-preview');

    const now = new Date();
    const dateString = now.toLocaleDateString('en-US', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
    currentDateElement.textContent = dateString;

    // Generate summary preview
    const summaryText = generateSummaryPreview();
    summaryPreviewElement.textContent = summaryText;
  }

  // Generate a brief summary for the landing page
  function generateSummaryPreview() {
    const tasks = JSON.parse(localStorage.getItem('dailyDosage-tasks') || '[]');
    const savedSummary = localStorage.getItem('dailyDosage-summary');

    const totalTasks = tasks.length;
    const completedTasks = tasks.filter(task => task.completed).length;

    // If no tasks and no summary, show simple message
    if (totalTasks === 0 && !savedSummary) {
      return 'Ready to start your day';
    }

    let summaryText = '';

    // Add task progress
    if (totalTasks > 0) {
      if (completedTasks === totalTasks && completedTasks > 0) {
        summaryText += `${totalTasks} tasks completed`;
      } else if (completedTasks > 0) {
        summaryText += `${completedTasks} of ${totalTasks} tasks done`;
      } else {
        summaryText += `${totalTasks} tasks to complete`;
      }
    }

    // Add summary indicator - more descriptive
    if (savedSummary && savedSummary.trim()) {
      if (summaryText) {
        summaryText += ' • ';
      }
      summaryText += 'Reflected on day';
    }

    return summaryText || 'Tracking in progress';
  }

  // Handle landing page click
  document.getElementById('date-landing').addEventListener('click', function() {
    const landingSection = document.getElementById('date-landing');
    const mainContent = document.getElementById('main-content');

    // Hide landing section with animation
    landingSection.style.transition = 'all 0.4s ease';
    landingSection.style.opacity = '0';
    landingSection.style.transform = 'scale(0.95)';

    setTimeout(() => {
      landingSection.style.display = 'none';
      mainContent.style.display = 'block';
      initializeMainContent();
    }, 400);
  });

  // Handle back button click
  function setupBackButton() {
    const backBtn = document.getElementById('back-btn');
    if (backBtn) {
      backBtn.addEventListener('click', function() {
        const landingSection = document.getElementById('date-landing');
        const mainContent = document.getElementById('main-content');

        // Hide main content with animation
        mainContent.style.transition = 'all 0.4s ease';
        mainContent.style.opacity = '0';
        mainContent.style.transform = 'scale(0.95)';

        setTimeout(() => {
          mainContent.style.display = 'none';
          landingSection.style.display = 'flex';
          landingSection.style.opacity = '1';
          landingSection.style.transform = 'scale(1)';
        }, 400);
      });
    }
  }

  // Setup edit mode toggle
  function setupEditMode() {
    const editToggle = document.getElementById('edit-mode-toggle');
    const mainContent = document.getElementById('main-content');

    // Load edit mode preference from localStorage
    const isEditMode = localStorage.getItem('dailyDosage-editMode') === 'true';
    editToggle.checked = isEditMode;

    // Apply initial mode
    updateEditMode(isEditMode);

    // Handle toggle change
    editToggle.addEventListener('change', function() {
      const newEditMode = this.checked;
      localStorage.setItem('dailyDosage-editMode', newEditMode);
      updateEditMode(newEditMode);
    });

    function updateEditMode(isEditMode) {
      const summaryDisplay = document.getElementById('summary-display');
      const savedSummary = localStorage.getItem('dailyDosage-summary');

      if (isEditMode) {
        mainContent.classList.remove('read-only-mode');
        // In edit mode, always show input section
      } else {
        mainContent.classList.add('read-only-mode');
        // In read-only mode, only show summary if it exists
        if (savedSummary && savedSummary.trim()) {
          summaryDisplay.style.display = 'block';
        } else {
          summaryDisplay.style.display = 'none';
        }
      }
    }
  }

  // Initialize main content functionality
  function initializeMainContent() {
    setupBackButton();
    setupEditMode();
    const todoList = document.getElementById('todo-list');
    const newTaskInput = document.getElementById('new-task-input');
    const addTaskBtn = document.getElementById('add-task-btn');
    const completionScore = document.getElementById('completion-score');
    const completionPercentage = document.getElementById('completion-percentage');

    let tasks = loadTasks();

    // Load tasks from localStorage
    function loadTasks() {
      const savedTasks = localStorage.getItem('dailyDosage-tasks');
      return savedTasks ? JSON.parse(savedTasks) : [];
    }

    // Save tasks to localStorage
    function saveTasks() {
      localStorage.setItem('dailyDosage-tasks', JSON.stringify(tasks));
    }

    // Update score display
    function updateScore() {
      const completedTasks = tasks.filter(task => task.completed).length;
      const totalTasks = tasks.length;

      completionScore.textContent = `${completedTasks}/${totalTasks}`;
      completionPercentage.textContent = totalTasks > 0 ? `${Math.round((completedTasks / totalTasks) * 100)}%` : '0%';
    }

    // Render all tasks
    function renderTasks() {
      todoList.innerHTML = '';

      tasks.forEach((task, index) => {
        const todoItem = document.createElement('div');
        todoItem.className = `todo-item ${task.completed ? 'completed' : ''}`;

        todoItem.innerHTML = `
          <input type="checkbox" class="todo-checkbox" data-index="${index}" ${task.completed ? 'checked disabled' : ''}>
          <label class="todo-label" for="task-${index}">${task.text}</label>
          <button class="remove-task-btn" data-index="${index}" title="Remove task">×</button>
        `;

        // Add event listener to checkbox
        const checkbox = todoItem.querySelector('.todo-checkbox');
        checkbox.addEventListener('change', function() {
          if (!task.completed && this.checked) {
            task.completed = true;
            task.completedAt = new Date().toISOString();
            saveTasks();
            renderTasks();
            updateScore();
            updateSummaryPreview();
          }
        });

        // Add event listener to remove button
        const removeBtn = todoItem.querySelector('.remove-task-btn');
        removeBtn.addEventListener('click', function() {
          const taskIndex = parseInt(this.getAttribute('data-index'));
          tasks.splice(taskIndex, 1);
          saveTasks();
          renderTasks();
          updateScore();
          updateSummaryPreview();
        });

        todoList.appendChild(todoItem);
      });

      updateScore();
    }

    // Add new task
    function addTask(text) {
      if (text.trim()) {
        tasks.push({
          text: text.trim(),
          completed: false,
          createdAt: new Date().toISOString()
        });
        saveTasks();
        renderTasks();
        updateSummaryPreview();
        newTaskInput.value = '';
      }
    }

    // Event listeners
    addTaskBtn.addEventListener('click', function() {
      addTask(newTaskInput.value);
    });

    newTaskInput.addEventListener('keypress', function(e) {
      if (e.key === 'Enter') {
        addTask(newTaskInput.value);
      }
    });

    // Load saved summary from localStorage
    const savedSummary = localStorage.getItem('dailyDosage-summary');
    const savedDate = localStorage.getItem('dailyDosage-date');
    const isEditMode = localStorage.getItem('dailyDosage-editMode') === 'true';

    if (savedSummary) {
      document.getElementById('saved-summary').textContent = savedSummary;
      document.getElementById('save-date').textContent = savedDate || 'Unknown date';

      // Show summary based on mode
      if (isEditMode) {
        // In edit mode, always show summary if it exists
        document.getElementById('summary-display').style.display = 'block';
      } else {
        // In read-only mode, only show if there's content
        document.getElementById('summary-display').style.display = savedSummary.trim() ? 'block' : 'none';
      }
    } else {
      document.getElementById('summary-display').style.display = 'none';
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

        // Update the landing page summary preview
        updateSummaryPreview();

        // Auto-switch to read-only mode after saving
        const editToggle = document.getElementById('edit-mode-toggle');
        editToggle.checked = false;
        localStorage.setItem('dailyDosage-editMode', 'false');
        updateEditMode(false);
      }
    });

    // Update summary preview function
    function updateSummaryPreview() {
      const summaryPreviewElement = document.getElementById('day-summary-preview');
      const summaryText = generateSummaryPreview();
      summaryPreviewElement.textContent = summaryText;
    }

    // Initial render
    renderTasks();
  }

  // Initialize date display on page load
  initializeDateDisplay();
});
</script>
