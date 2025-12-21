---
layout: page
title: my wall
permalink: /my-wall/
# description: Personal accountability and daily progress tracker.
nav: true
nav_order: 6
---

<div class="wall-container">

<!-- Wall Header -->
<div class="wall-header">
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
  max-width: 400px;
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
    border-radius: 12px;
    padding: 24px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
    margin-bottom: 16px;
    position: relative;
  }

  .wall-entry:hover {
    box-shadow: 0 4px 16px rgba(0,0,0,0.12);
    transform: translateY(-1px);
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

  .entry-actions {
    position: relative;
    display: flex;
    align-items: center;
  }

  .edit-entry-btn {
    background: #007bff;
    color: white;
    border: none;
    border-radius: 50%;
    width: 28px;
    height: 28px;
    cursor: pointer;
    font-size: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: all 0.2s ease;
    flex-shrink: 0;
  }

  .edit-entry-btn:hover {
    background: #0056b3;
    transform: scale(1.1);
  }

  .action-menu {
    position: absolute;
    top: 35px;
    right: 0;
    background: white;
    border: 1px solid #ddd;
    border-radius: 6px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    z-index: 1000;
    min-width: 100px;
  }

  .action-menu button {
    display: block;
    width: 100%;
    padding: 8px 12px;
    background: none;
    border: none;
    text-align: left;
    cursor: pointer;
    font-size: 14px;
    transition: background 0.2s ease;
  }

  .action-menu button:hover {
    background: #f8f9fa;
  }

  .edit-option:hover {
    color: #007bff;
  }

  .delete-option:hover {
    color: #dc3545;
  }

  /* Edit Modal */
  .edit-modal {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.5);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 2000;
  }

  .edit-modal-content {
    background: white;
    padding: 24px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
    max-width: 500px;
    width: 90%;
  }

  .edit-modal-content h3 {
    margin: 0 0 16px 0;
    color: #333;
    font-size: 1.3rem;
  }

  .edit-textarea {
    width: 100%;
    min-height: 120px;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
    font-family: inherit;
    font-size: 16px;
    resize: vertical;
    margin-bottom: 12px;
  }

  .edit-controls {
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .edit-char-count {
    font-size: 0.9rem;
    color: #666;
  }

  .edit-buttons {
    display: flex;
    gap: 8px;
  }

  .cancel-edit, .save-edit {
    padding: 8px 16px;
    border-radius: 6px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    font-weight: 500;
    transition: background 0.3s ease;
  }

  .cancel-edit {
    background: #6c757d;
    color: white;
  }

  .cancel-edit:hover {
    background: #5a6268;
  }

  .save-edit {
    background: #28a745;
    color: white;
  }

  .save-edit:hover {
    background: #218838;
  }

  .save-edit:disabled {
    background: #ccc;
    cursor: not-allowed;
  }

  /* Approval Modal */
  .approval-modal {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.6);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 3000;
  }

  .approval-modal-content {
    background: white;
    padding: 24px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
    max-width: 500px;
    width: 90%;
    max-height: 80vh;
    overflow-y: auto;
  }

  .approval-modal-content h3 {
    margin: 0 0 12px 0;
    color: #333;
    font-size: 1.4rem;
  }

  .content-preview {
    background: #f8f9fa;
    padding: 16px;
    border-radius: 8px;
    margin: 12px 0;
    border-left: 4px solid #007bff;
    font-style: italic;
    white-space: pre-wrap;
    max-height: 200px;
    overflow-y: auto;
  }

  .approval-actions {
    display: flex;
    gap: 12px;
    justify-content: flex-end;
    margin-top: 20px;
  }

  .reject-btn, .approve-btn {
    padding: 10px 20px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.3s ease;
  }

  .reject-btn {
    background: #dc3545;
    color: white;
  }

  .reject-btn:hover {
    background: #c82333;
  }

  .approve-btn {
    background: #28a745;
    color: white;
  }

  .approve-btn:hover {
    background: #218838;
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

  .edit-entry-btn {
    width: 24px;
    height: 24px;
    font-size: 12px;
  }

  .action-menu {
    min-width: 80px;
  }

  .wall-entry {
    padding: 18px;
  }

  .edit-modal-content, .approval-modal-content {
    padding: 20px;
    max-width: 95vw;
  }

  .edit-textarea, .content-preview {
    font-size: 14px;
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
// Wall functionality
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
          <div class="entry-actions">
            <button class="edit-entry-btn" data-index="${index}" title="Edit/Delete entry">⋯</button>
            <div class="action-menu" id="menu-${index}" style="display: none;">
              <button class="edit-option" data-index="${index}">Edit</button>
              <button class="delete-option" data-index="${index}">Delete</button>
            </div>
          </div>
        </div>
        <div class="entry-content">${entry.content}</div>
      `;

      wallEntries.appendChild(entryElement);

      // Add event listener to edit button
      const editBtn = entryElement.querySelector('.edit-entry-btn');
      const actionMenu = entryElement.querySelector('.action-menu');

      editBtn.addEventListener('click', function(e) {
        e.stopPropagation();

        // Close other menus
        document.querySelectorAll('.action-menu').forEach(menu => {
          if (menu !== actionMenu) menu.style.display = 'none';
        });

        // Toggle this menu
        actionMenu.style.display = actionMenu.style.display === 'none' ? 'block' : 'none';
      });

      // Add event listeners to menu options
      const editOption = entryElement.querySelector('.edit-option');
      const deleteOption = entryElement.querySelector('.delete-option');

      editOption.addEventListener('click', function() {
        const entryIndex = parseInt(this.getAttribute('data-index'));
        const entry = entries[entryIndex];
        showEditForm(entryIndex, entry.content);
        actionMenu.style.display = 'none';
      });

      deleteOption.addEventListener('click', function() {
        const entryIndex = parseInt(this.getAttribute('data-index'));
        entries.splice(entryIndex, 1);
        saveEntries();
        renderEntries();

        // Show empty state if no entries left
        if (entries.length === 0) {
          emptyState.style.display = 'block';
        }
        actionMenu.style.display = 'none';
      });

      // Close menu when clicking outside
      document.addEventListener('click', function(e) {
        if (!entryElement.contains(e.target)) {
          actionMenu.style.display = 'none';
        }
      });
    });
  }

  // Event listeners
  newEntryTextarea.addEventListener('input', updateCharCount);

  postBtn.addEventListener('click', function() {
    const content = newEntryTextarea.value.trim();
    if (content) {
      showApprovalDialog(content);
    }
  });

  newEntryTextarea.addEventListener('keypress', function(e) {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      const content = newEntryTextarea.value.trim();
      if (content && !postBtn.disabled) {
        showApprovalDialog(content);
      }
    }
  });

  // Edit form functionality
  function showEditForm(entryIndex, currentContent) {
    // Create edit modal/form
    const editModal = document.createElement('div');
    editModal.className = 'edit-modal';
    editModal.innerHTML = `
      <div class="edit-modal-content">
        <h3>Edit Entry</h3>
        <textarea class="edit-textarea" maxlength="500">${currentContent}</textarea>
        <div class="edit-controls">
          <span class="edit-char-count">0/500</span>
          <div class="edit-buttons">
            <button class="cancel-edit">Cancel</button>
            <button class="save-edit">Save Changes</button>
          </div>
        </div>
      </div>
    `;

    document.body.appendChild(editModal);

    const textarea = editModal.querySelector('.edit-textarea');
    const charCount = editModal.querySelector('.edit-char-count');
    const cancelBtn = editModal.querySelector('.cancel-edit');
    const saveBtn = editModal.querySelector('.save-edit');

    // Update character count
    function updateEditCharCount() {
      const currentLength = textarea.value.length;
      charCount.textContent = `${currentLength}/500`;
      saveBtn.disabled = currentLength === 0 || currentLength > 500;
    }

    textarea.addEventListener('input', updateEditCharCount);
    updateEditCharCount();

    // Cancel edit
    cancelBtn.addEventListener('click', function() {
      document.body.removeChild(editModal);
    });

    // Save edit
    saveBtn.addEventListener('click', function() {
      const newContent = textarea.value.trim();
      if (newContent) {
        entries[entryIndex].content = newContent;
        saveEntries();
        renderEntries();
      }
      document.body.removeChild(editModal);
    });

    // Close on escape key
    document.addEventListener('keydown', function(e) {
      if (e.key === 'Escape') {
        document.body.removeChild(editModal);
      }
    });
  }

  // Approval dialog for new entries
  function showApprovalDialog(content) {
    const approvalModal = document.createElement('div');
    approvalModal.className = 'approval-modal';
    approvalModal.innerHTML = `
      <div class="approval-modal-content">
        <h3>📧 Content Review</h3>
        <p><strong>This would normally be sent to your email for approval.</strong></p>
        <p>Preview of content to be posted:</p>
        <div class="content-preview">${content.replace(/\n/g, '<br>')}</div>
        <div class="approval-actions">
          <button class="reject-btn">❌ Reject</button>
          <button class="approve-btn">✅ Approve & Post</button>
        </div>
      </div>
    `;

    document.body.appendChild(approvalModal);

    const rejectBtn = approvalModal.querySelector('.reject-btn');
    const approveBtn = approvalModal.querySelector('.approve-btn');

    rejectBtn.addEventListener('click', function() {
      document.body.removeChild(approvalModal);
      // Could show a message that content was rejected
    });

    approveBtn.addEventListener('click', function() {
      document.body.removeChild(approvalModal);
      addEntry(content);
    });

    // Close on escape
    document.addEventListener('keydown', function(e) {
      if (e.key === 'Escape') {
        document.body.removeChild(approvalModal);
      }
    });
  }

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
