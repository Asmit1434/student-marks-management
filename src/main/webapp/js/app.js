// =============================================
// Student Marks Management System - Shared App JS
// =============================================

// Sidebar Toggle
function toggleSidebar() {
    document.getElementById('sidebar').classList.toggle('open');
}

// Theme Toggle
function toggleTheme() {
    var html = document.documentElement;
    var icon = document.getElementById('themeIcon');
    if (!icon) return;
    if (html.getAttribute('data-theme') === 'dark') {
        html.setAttribute('data-theme', 'light');
        icon.className = 'bi bi-moon-fill';
        localStorage.setItem('theme', 'light');
    } else {
        html.setAttribute('data-theme', 'dark');
        icon.className = 'bi bi-sun-fill';
        localStorage.setItem('theme', 'dark');
    }
}

// Theme Initialization
(function() {
    var saved = localStorage.getItem('theme');
    if (saved === 'dark') {
        document.documentElement.setAttribute('data-theme', 'dark');
        var icon = document.getElementById('themeIcon');
        if (icon) icon.className = 'bi bi-sun-fill';
    }
})();

// Modal Functions
function openModal(id) {
    var el = document.getElementById(id);
    if (el) el.classList.add('active');
}

function closeModal(id) {
    var el = document.getElementById(id);
    if (el) el.classList.remove('active');
}

// Close modal on overlay click
document.addEventListener('click', function(e) {
    if (e.target.classList.contains('modal-overlay')) {
        e.target.classList.remove('active');
    }
});

// Close modal on Escape key
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
        var active = document.querySelector('.modal-overlay.active');
        if (active) active.classList.remove('active');
    }
});

// =============================================
// Table Sorting (Client-Side)
// =============================================
var TableSort = {
    init: function(tableId) {
        var table = document.getElementById(tableId);
        if (!table) return;
        var headers = table.querySelectorAll('thead th[data-sort]');
        headers.forEach(function(th, index) {
            th.style.cursor = 'pointer';
            th.setAttribute('title', 'Click to sort');
            th.innerHTML += ' <i class="bi bi-arrow-down-up" style="font-size:10px;opacity:0.4;margin-left:4px;"></i>';
            th.addEventListener('click', function() {
                TableSort.sort(table, index, th);
            });
        });
    },

    sort: function(table, colIndex, th) {
        var tbody = table.querySelector('tbody');
        var rows = Array.from(tbody.querySelectorAll('tr'));
        var isAsc = th.classList.contains('sort-asc');

        // Remove all sort indicators
        table.querySelectorAll('thead th').forEach(function(h) {
            h.classList.remove('sort-asc', 'sort-desc');
            var icon = h.querySelector('i.bi-arrow-down-up, i.bi-arrow-up, i.bi-arrow-down');
            if (icon) {
                icon.className = 'bi bi-arrow-down-up';
                icon.style.opacity = '0.4';
            }
        });

        // Sort rows
        rows.sort(function(a, b) {
            var aVal = a.cells[colIndex] ? a.cells[colIndex].textContent.trim() : '';
            var bVal = b.cells[colIndex] ? b.cells[colIndex].textContent.trim() : '';

            // Try numeric sort
            var aNum = parseFloat(aVal.replace(/[^0-9.-]/g, ''));
            var bNum = parseFloat(bVal.replace(/[^0-9.-]/g, ''));

            if (!isNaN(aNum) && !isNaN(bNum)) {
                return isAsc ? bNum - aNum : aNum - bNum;
            }

            // Try date sort
            var aDate = new Date(aVal);
            var bDate = new Date(bVal);
            if (!isNaN(aDate) && !isNaN(bDate)) {
                return isAsc ? bDate - aDate : aDate - bDate;
            }

            // Text sort
            return isAsc ? bVal.localeCompare(aVal) : aVal.localeCompare(bVal);
        });

        // Apply sort direction
        var direction = isAsc ? 'sort-desc' : 'sort-asc';
        th.classList.add(direction);
        var icon = th.querySelector('i');
        if (icon) {
            icon.className = isAsc ? 'bi bi-arrow-down' : 'bi bi-arrow-up';
            icon.style.opacity = '1';
            icon.style.color = 'var(--primary)';
        }

        // Re-render rows
        rows.forEach(function(row) {
            tbody.appendChild(row);
        });
    }
};

// =============================================
// Client-Side Filter
// =============================================
var TableFilter = {
    init: function(inputId, tableId, options) {
        var input = document.getElementById(inputId);
        var table = document.getElementById(tableId);
        if (!input || !table) return;

        options = options || {};
        var debounceTimer;

        input.addEventListener('input', function() {
            var keyword = this.value.toLowerCase().trim();
            clearTimeout(debounceTimer);
            debounceTimer = setTimeout(function() {
                TableFilter.filter(table, keyword, options);
            }, 150);
        });
    },

    filter: function(table, keyword, options) {
        var tbody = table.querySelector('tbody');
        var rows = Array.from(tbody.querySelectorAll('tr'));
        var visibleCount = 0;

        rows.forEach(function(row) {
            var text = row.textContent.toLowerCase();
            var match = !keyword || text.indexOf(keyword) !== -1;
            row.style.display = match ? '' : 'none';
            if (match) visibleCount++;
        });

        // Update footer count if exists
        var footer = table.closest('.table-wrapper')?.querySelector('.table-footer span');
        if (footer) {
            footer.textContent = 'Showing ' + visibleCount + ' of ' + rows.length + ' entries';
        }
    }
};

// =============================================
// Date Range Filter
// =============================================
var DateRangeFilter = {
    init: function(tableId, dateColumnIndex) {
        var table = document.getElementById(tableId);
        if (!table) return;

        var toolbar = table.closest('.table-wrapper')?.querySelector('.table-toolbar');
        if (!toolbar) return;

        var filterDiv = document.createElement('div');
        filterDiv.className = 'table-filters';
        filterDiv.innerHTML =
            '<div class="filter-group">' +
            '<label class="filter-label">From</label>' +
            '<input type="date" id="dateFrom" class="form-control form-control-sm">' +
            '</div>' +
            '<div class="filter-group">' +
            '<label class="filter-label">To</label>' +
            '<input type="date" id="dateTo" class="form-control form-control-sm">' +
            '</div>' +
            '<button class="btn btn-ghost btn-sm" onclick="DateRangeFilter.clear(\'' + tableId + '\')"><i class="bi bi-x-lg"></i>Clear</button>';

        toolbar.appendChild(filterDiv);

        var dateFrom = document.getElementById('dateFrom');
        var dateTo = document.getElementById('dateTo');

        dateFrom.addEventListener('change', function() { DateRangeFilter.apply(tableId, dateColumnIndex); });
        dateTo.addEventListener('change', function() { DateRangeFilter.apply(tableId, dateColumnIndex); });
    },

    apply: function(tableId, dateColumnIndex) {
        var table = document.getElementById(tableId);
        var from = document.getElementById('dateFrom')?.value;
        var to = document.getElementById('dateTo')?.value;
        var rows = Array.from(table.querySelectorAll('tbody tr'));

        rows.forEach(function(row) {
            var dateText = row.cells[dateColumnIndex]?.textContent.trim();
            if (!dateText) { row.style.display = ''; return; }

            var rowDate = new Date(dateText);
            var show = true;
            if (from && rowDate < new Date(from)) show = false;
            if (to && rowDate > new Date(to)) show = false;
            row.style.display = show ? '' : 'none';
        });
    },

    clear: function(tableId) {
        var from = document.getElementById('dateFrom');
        var to = document.getElementById('dateTo');
        if (from) from.value = '';
        if (to) to.value = '';
        var table = document.getElementById(tableId);
        var rows = Array.from(table.querySelectorAll('tbody tr'));
        rows.forEach(function(row) { row.style.display = ''; });
    }
};

// =============================================
// Exam Type Filter
// =============================================
var ExamTypeFilter = {
    init: function(inputId, tableId) {
        var input = document.getElementById(inputId);
        var table = document.getElementById(tableId);
        if (!input || !table) return;

        input.addEventListener('change', function() {
            var selected = this.value.toLowerCase();
            var rows = Array.from(table.querySelectorAll('tbody tr'));

            rows.forEach(function(row) {
                if (!selected) {
                    row.style.display = '';
                    return;
                }
                // Find exam type badge in the row
                var badges = row.querySelectorAll('.badge');
                var match = false;
                badges.forEach(function(badge) {
                    if (badge.textContent.trim().toLowerCase() === selected) {
                        match = true;
                    }
                });
                row.style.display = match ? '' : 'none';
            });
        });
    }
};

// Toast Notification System
var Toast = {
    show: function(message, type, duration) {
        type = type || 'info';
        duration = duration || 4000;
        var container = document.getElementById('toastContainer');
        if (!container) {
            container = document.createElement('div');
            container.id = 'toastContainer';
            container.className = 'toast-container';
            document.body.appendChild(container);
        }
        var icons = {
            success: 'bi-check-circle-fill',
            error: 'bi-exclamation-circle-fill',
            warning: 'bi-exclamation-triangle-fill',
            info: 'bi-info-circle-fill'
        };
        var toast = document.createElement('div');
        toast.className = 'toast ' + type;
        toast.innerHTML = '<i class="bi ' + (icons[type] || icons.info) + ' toast-icon"></i>'
            + '<span>' + message + '</span>'
            + '<button class="toast-close" onclick="this.parentElement.remove()"><i class="bi bi-x"></i></button>';
        container.appendChild(toast);
        setTimeout(function() {
            toast.style.animation = 'toastOut 0.3s ease forwards';
            setTimeout(function() { toast.remove(); }, 300);
        }, duration);
    },
    success: function(msg) { this.show(msg, 'success'); },
    error: function(msg) { this.show(msg, 'error'); },
    warning: function(msg) { this.show(msg, 'warning'); },
    info: function(msg) { this.show(msg, 'info'); }
};

// Animated Counter for stat cards
function animateCounters() {
    var counters = document.querySelectorAll('[data-count]');
    counters.forEach(function(el) {
        var target = parseInt(el.getAttribute('data-count'));
        var current = 0;
        var increment = Math.ceil(target / 40);
        var timer = setInterval(function() {
            current += increment;
            if (current >= target) {
                current = target;
                clearInterval(timer);
            }
            el.textContent = current;
        }, 30);
    });
}

// Initialize counters on page load
document.addEventListener('DOMContentLoaded', function() {
    animateCounters();

    // Top bar scroll shadow
    var topBar = document.querySelector('.top-bar');
    if (topBar) {
        window.addEventListener('scroll', function() {
            if (window.scrollY > 10) {
                topBar.classList.add('scrolled');
            } else {
                topBar.classList.remove('scrolled');
            }
        });
    }
});
