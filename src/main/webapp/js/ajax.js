// AJAX Utility Functions for Student Marks Management System

var AJAX = {
    // Generic AJAX request function
    request: function(url, method, data, callback) {
        var xhr = new XMLHttpRequest();
        xhr.open(method, url, true);
        xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    if (callback) {
                        callback(null, xhr.responseText);
                    }
                } else {
                    if (callback) {
                        callback(new Error('Request failed with status: ' + xhr.status));
                    }
                }
            }
        };

        xhr.onerror = function() {
            if (callback) {
                callback(new Error('Network error occurred'));
            }
        };

        if (data && method === 'POST') {
            xhr.send(data);
        } else {
            xhr.send();
        }
    },

    // GET request
    get: function(url, callback) {
        this.request(url, 'GET', null, callback);
    },

    // POST request
    post: function(url, data, callback) {
        this.request(url, 'POST', data, callback);
    },

    // Parse JSON response
    parseJSON: function(response) {
        try {
            return JSON.parse(response);
        } catch (e) {
            console.error('Error parsing JSON:', e);
            return null;
        }
    }
};

// Student Search Functionality
var StudentSearch = {
    init: function(inputId, tableId) {
        var input = document.getElementById(inputId);
        var table = document.getElementById(tableId);

        if (input && table) {
            input.addEventListener('keyup', function() {
                var keyword = this.value.trim();
                if (keyword.length >= 2 || keyword.length === 0) {
                    this.search(keyword, table);
                }
            }.bind(this));
        }
    },

    search: function(keyword, table) {
        var url = '/admin/students/search?keyword=' + encodeURIComponent(keyword);
        AJAX.get(url, function(err, response) {
            if (!err) {
                var students = AJAX.parseJSON(response);
                if (students) {
                    this.updateTable(students, table);
                }
            }
        }.bind(this));
    },

    updateTable: function(students, table) {
        var tbody = table.querySelector('tbody');
        if (!tbody) return;

        tbody.innerHTML = '';

        if (students.length === 0) {
            var row = document.createElement('tr');
            row.innerHTML = '<td colspan="6" style="text-align: center;">No students found</td>';
            tbody.appendChild(row);
            return;
        }

        students.forEach(function(student) {
            var row = document.createElement('tr');
            row.innerHTML =
                '<td>' + student.enrollmentNo + '</td>' +
                '<td>' + student.name + '</td>' +
                '<td>' + (student.email || '') + '</td>' +
                '<td>' + (student.phone || '') + '</td>' +
                '<td>' + (student.enrollmentDate || '') + '</td>' +
                '<td>' +
                '<button class="btn btn-small btn-edit" onclick="editStudent(' + student.studentId + ', \'' + student.enrollmentNo + '\', \'' + student.name + '\', \'' + (student.email || '') + '\', \'' + (student.phone || '') + '\')">Edit</button> ' +
                '<form action="/admin/students/delete" method="post" style="display:inline;">' +
                '<input type="hidden" name="studentId" value="' + student.studentId + '">' +
                '<button type="submit" class="btn btn-small btn-delete" onclick="return confirm(\'Are you sure?\')">Delete</button>' +
                '</form>' +
                '</td>';
            tbody.appendChild(row);
        });
    }
};

// Subject Dropdown Loader
var SubjectLoader = {
    loadSubjects: function(courseId, subjectSelectId, callback) {
        var subjectSelect = document.getElementById(subjectSelectId);
        if (!subjectSelect) return;

        if (!courseId) {
            subjectSelect.innerHTML = '<option value="">Select Course First</option>';
            return;
        }

        var url = '/admin/marks/getSubjects?courseId=' + courseId;
        AJAX.get(url, function(err, response) {
            if (!err) {
                var subjects = AJAX.parseJSON(response);
                if (subjects) {
                    subjectSelect.innerHTML = '<option value="">Select Subject</option>';
                    subjects.forEach(function(subject) {
                        var option = document.createElement('option');
                        option.value = subject.subjectId;
                        option.textContent = subject.subjectName;
                        subjectSelect.appendChild(option);
                    });
                    if (callback) callback(subjects);
                }
            }
        });
    }
};

// Grade Calculator
var GradeCalculator = {
    calculate: function(marks, maxMarks) {
        if (maxMarks === 0) return { percentage: 0, grade: '--' };

        var percentage = (marks / maxMarks) * 100;
        var grade = '--';

        if (percentage >= 90) grade = 'A+';
        else if (percentage >= 80) grade = 'A';
        else if (percentage >= 70) grade = 'B+';
        else if (percentage >= 60) grade = 'B';
        else if (percentage >= 50) grade = 'C';
        else if (percentage >= 40) grade = 'D';
        else if (percentage > 0) grade = 'F';

        return {
            percentage: percentage.toFixed(2),
            grade: grade
        };
    },

    updatePreview: function(marksId, maxMarksId, previewId) {
        var marks = parseFloat(document.getElementById(marksId).value) || 0;
        var maxMarks = parseFloat(document.getElementById(maxMarksId).value) || 100;
        var preview = document.getElementById(previewId);

        if (preview) {
            var result = this.calculate(marks, maxMarks);
            preview.textContent = result.grade + ' (' + result.percentage + '%)';
        }
    }
};

// Form Validation
var FormValidator = {
    validate: function(form) {
        var inputs = form.querySelectorAll('input[required], select[required], textarea[required]');
        var isValid = true;

        inputs.forEach(function(input) {
            if (!input.value.trim()) {
                isValid = false;
                input.classList.add('error');
            } else {
                input.classList.remove('error');
            }
        });

        return isValid;
    }
};

// Modal Functions
function openModal(modalId) {
    var modal = document.getElementById(modalId);
    if (modal) {
        modal.style.display = 'block';
    }
}

function closeModal(modalId) {
    var modal = document.getElementById(modalId);
    if (modal) {
        modal.style.display = 'none';
    }
}

// Close modal when clicking outside
window.onclick = function(event) {
    if (event.target.classList.contains('modal')) {
        event.target.style.display = 'none';
    }
};

// Initialize AJAX functionality on page load
document.addEventListener('DOMContentLoaded', function() {
    // Initialize student search if table exists
    var studentTable = document.getElementById('studentsTable');
    if (studentTable) {
        StudentSearch.init('searchStudent', 'studentsTable');
    }
});
