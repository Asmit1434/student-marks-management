<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Marks - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand"><div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div><div class="sidebar-brand-text"><h3>SMS</h3><span>Student Portal</span></div></div>
            <div class="sidebar-nav">
                <div class="sidebar-section"><div class="sidebar-section-title">Main</div><ul><li class="nav-item"><a href="${pageContext.request.contextPath}/student/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li></ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Academics</div><ul>
                    <li class="nav-item active"><a href="${pageContext.request.contextPath}/student/marks/list"><i class="bi bi-pencil-square"></i><span>My Marks</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/student/feedback/list"><i class="bi bi-chat-heart"></i><span>My Feedback</span></a></li>
                </ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Account</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/student/password"><i class="bi bi-key-fill"></i><span>Change Password</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/logout" style="color:#ef4444;"><i class="bi bi-box-arrow-left"></i><span>Logout</span></a></li>
                </ul></div>
            </div>
            <div class="sidebar-footer"><div class="sidebar-user"><div class="sidebar-avatar student">S</div><div class="sidebar-user-info"><div class="sidebar-user-name">${sessionScope.name}</div><div class="sidebar-user-role">Student</div></div></div></div>
        </nav>

        <main class="main-content">
            <div class="top-bar"><div class="top-bar-left"><button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button><h1>My Marks</h1></div><div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div></div>

            <div class="content-area">
                <div class="stats-grid animate-slide-up" style="grid-template-columns:repeat(auto-fit,minmax(150px,1fr));margin-bottom:24px;">
                    <div class="stat-card students" style="padding:16px;"><div class="stat-card-icon students" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-pencil-square"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;">${marks.size()}</div><div class="stat-card-label">Total Marks</div></div></div>
                    <div class="stat-card average" style="padding:16px;"><div class="stat-card-icon average" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-percent"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;"><fmt:formatNumber value="${averageMarks}" maxFractionDigits="1"/>%</div><div class="stat-card-label">Average</div></div></div>
                    <div class="stat-card highest" style="padding:16px;"><div class="stat-card-icon highest" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-trophy"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;"><fmt:formatNumber value="${highestMark}" maxFractionDigits="1"/>%</div><div class="stat-card-label">Highest</div></div></div>
                </div>

                <h2 class="section-title animate-slide-up"><i class="bi bi-graph-up" style="color:var(--primary);margin-right:8px;"></i>Performance Chart</h2>
                <div class="grid-2 animate-slide-up" style="margin-bottom:24px;">
                    <div class="card" style="padding:0;overflow:hidden;">
                        <div class="card-header"><div class="card-header-icon"><i class="bi bi-bar-chart"></i></div><div class="card-header-text"><h3>Marks by Subject</h3><span>Your scores per subject</span></div></div>
                        <div class="card-body"><canvas id="subjectChart" height="220"></canvas></div>
                    </div>
                    <div class="card" style="padding:0;overflow:hidden;">
                        <div class="card-header"><div class="card-header-icon"><i class="bi bi-pie-chart"></i></div><div class="card-header-text"><h3>Grade Distribution</h3><span>Breakdown of your grades</span></div></div>
                        <div class="card-body"><canvas id="gradeChart" height="220"></canvas></div>
                    </div>
                </div>

                <div class="table-wrapper animate-slide-up">
                    <div class="table-toolbar">
                        <div class="table-search"><i class="bi bi-search"></i><input type="text" id="searchMark" placeholder="Search marks..."></div>
                        <div class="table-actions"><a href="${pageContext.request.contextPath}/student/marks/export" class="btn btn-ghost btn-sm"><i class="bi bi-download"></i>Export CSV</a></div>
                    </div>
                    <table class="data-table">
                        <thead><tr><th>Subject</th><th>Marks</th><th>Max</th><th>%</th><th>Grade</th><th>Exam</th><th>Date</th></tr></thead>
                        <tbody>
                            <c:forEach var="m" items="${marks}">
                                <tr>
                                    <td><span class="badge badge-info">${m.subjectName}</span></td>
                                    <td style="font-weight:700;">${m.marksObtained}</td>
                                    <td>${m.maxMarks}</td>
                                    <td>
                                        <div style="display:flex;align-items:center;gap:8px;">
                                            <div class="progress" style="width:60px;height:6px;"><div class="progress-bar ${m.percentage>=70?'green':m.percentage>=50?'blue':'red'}" style="width:${m.percentage}%;"></div></div>
                                            <span style="font-size:12px;font-weight:600;"><fmt:formatNumber value="${m.percentage}" maxFractionDigits="0"/>%</span>
                                        </div>
                                    </td>
                                    <td><span class="grade-badge grade-${m.grade}">${m.grade}</span></td>
                                    <td><span class="badge badge-primary">${m.examType}</span></td>
                                    <td style="font-size:13px;color:var(--text-secondary);"><fmt:formatDate value="${m.examDate}" pattern="dd MMM yy"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        var labels=[],data=[];
        <c:forEach var="m" items="${marks}">labels.push('${m.subjectName}');data.push(${m.percentage});</c:forEach>
        var colors=['#3b82f6','#10b981','#f59e0b','#ef4444','#8b5cf6','#ec4899'];
        new Chart(document.getElementById('subjectChart'),{type:'bar',data:{labels:labels,datasets:[{label:'Score %',data:data,backgroundColor:colors.slice(0,data.length),borderRadius:8,borderSkipped:false}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true,max:100,grid:{color:'rgba(0,0,0,0.05)'}},x:{grid:{display:false}}}}});
        var gradeCounts={};labels.forEach(function(l,i){var g=data[i]>=90?'A+':data[i]>=80?'A':data[i]>=70?'B+':data[i]>=60?'B':data[i]>=50?'C':data[i]>=40?'D':'F';gradeCounts[g]=(gradeCounts[g]||0)+1});
        var gLabels=Object.keys(gradeCounts),gData=gLabels.map(function(g){return gradeCounts[g]});
        var gColors=gLabels.map(function(g){return g.startsWith('A')?'#10b981':g.startsWith('B')?'#3b82f6':g==='C'?'#f59e0b':'#ef4444'});
        new Chart(document.getElementById('gradeChart'),{type:'doughnut',data:{labels:gLabels,datasets:[{data:gData,backgroundColor:gColors,borderWidth:3,borderColor:'var(--card-bg)',hoverOffset:6}]},options:{responsive:true,plugins:{legend:{position:'bottom',labels:{padding:16,usePointStyle:true,pointStyle:'circle'}}}}});
    </script>
</body>
</html>
