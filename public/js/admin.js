



// Dom Elements
const sessionTableDiv = document.getElementById('session-table-div');



// Initialize Document
document.addEventListener('DOMContentLoaded', function(){
    initializeApplication();
    console.log("BBBB");
});

function initializeApplication(){
    loadSessionsFromDatabase();
    console.log("AAA");
}


function loadSessionsFromDatabase() {
    console.log("CCC");
    fetch(BASE_URL + '/api/admin/loadSessions', {
        method: 'GET',
        headers: {
            'X-Requested-With': 'XMLHttpRequest'
        }
    })
    .then(response => response.json())
    .then(data => {
        if (data.sessions) {
            console.log(data.sessions);
            // 1. Kick off the table generation
            loadSessionsIntoTable(data.sessions);
        }
    })
    .catch(error => console.error('Load error:', error));
}

function loadSessionsIntoTable(sessions) {
    // 2. Map every session object into an HTML string row
    // .join('') merges the array of string rows into one single massive string
    const rowsHTML = sessions.map(session => createSessionRow(session)).join('');

    // 3. Assemble the full table structure
    const tableHTML = `
        <table class="table is-striped is-fullwidth">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Year</th>
                    <th>Quarter</th>
                    <th>Office ID</th>
                    <th>Auditors</th>
                    <th>Observers</th>
                    <th>Status</th>
                    <th>Started At</th>
                    <th>Completed At</th>
                </tr>
            </thead>
            <tbody>
                ${rowsHTML}
            </tbody>
        </table>
    `;

    // 4. Target your container div on your dashboard and inject the HTML
    sessionTableDiv.innerHTML = tableHTML;
}

// 5. This component is solely responsible for turning ONE session object into ONE row
function createSessionRow(session) {
    return `
        <tr>
            <td>${session.id}</td>
            <td>${session.year}</td>
            <td>Q${session.quarter}</td>
            <td>${session.office_id}</td>
            <td>${session.auditors || 'None'}</td>
            <td>${session.observers || 'None'}</td>
            <td>
                <span class="tag ${session.status === 'completed' ? 'is-success' : 'is-warning'}">
                    ${session.status}
                </span>
            </td>
            <td>${session.started_at}</td>
            <td>${session.completed_at || 'In Progress'}</td>
        </tr>
    `;
}


function AddNewSession(){

}



// Add Session Modal Functions
// 1. Add a new auditor field row
function addSessionAddField() {
    const container = document.getElementById('add-session-inputs-container');
    
    const row = document.createElement('div');
    row.className = 'input-row';
    row.style = 'display: flex; margin-bottom: 8px;';
    
    row.innerHTML = `
        <input type="text" class="input string-input form-control" placeholder="Enter auditor name" required>
        <button type="button" class="button is-danger remove-btn" onclick="addSessionRemoveField(this)" style="margin-left: 8px;">×</button>
    `;
    
    container.appendChild(row);
}

// 2. Remove an auditor field row (ensuring at least one remains)
function addSessionRemoveField(button) {
    const container = document.getElementById('add-session-inputs-container');
    const rows = container.querySelectorAll('.input-row');
    
    if (rows.length > 1) {
        button.parentElement.remove();
    } else {
        alert("You must assign at least one auditor to this session.");
    }
}

// 3. Handle Form Submission via Fetch
document.getElementById('assignSessionForm').addEventListener('submit', function(e) {
    e.preventDefault(); // Stop standard page navigation redirect

    // Grab single values
    const year = document.getElementById('addSessionAuditYear').value;
    const quarter = document.getElementById('auditQuarter').value;

    // Gather dynamic inputs and map them into a clean string array
    const auditorElements = document.querySelectorAll('#add-session-inputs-container .string-input');
    const auditorsArray = Array.from(auditorElements)
                               .map(input => input.value.trim())
                               .filter(val => val !== "");

    // Structure the comprehensive payload
    const payload = {
        year: year,
        quarter: quarter,
        office: office,
        auditors: auditorsArray
    };

    console.log("Sending entire session data:", payload);

    // Send data to CodeIgniter destination action URL
    fetch(this.action, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'X-Requested-With': 'XMLHttpRequest'
        },
        body: JSON.stringify(payload)
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            // Close your modal here if applicable, e.g., bootstrapModal.hide();
            alert('Session created successfully!');
            
            // Re-fetch database records to update dashboard table automatically!
            if (typeof loadSessionsFromDatabase === "function") {
                loadSessionsFromDatabase();
            }
        } else {
            alert('Failed to save session: ' + (data.message || 'Unknown error'));
        }
    })
    .catch(error => console.error('Submission Error:', error));
});


function reloadSessionsTable(){
    console.log("Reloading Table");
    loadSessionsFromDatabase();
}