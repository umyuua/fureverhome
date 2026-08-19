<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Appointments | FurEver Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .table-container { background: white; border-radius: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); overflow: hidden; }
        .table thead { background-color: #fffaf5; color: #333; }
        .status-badge { padding: 5px 12px; border-radius: 50px; font-size: 0.85rem; font-weight: 600; }
        .pet-avatar { width: 45px; height: 45px; object-fit: cover; border-radius: 50%; margin-right: 15px; }
    </style>
</head>
<body>

<jsp:include page="/navbar.jsp" />

<div class="container py-5">
    <div class="mb-4">
        <h2 class="fw-bold">My Appointments</h2>
        <p class="text-muted">Manage your shelter visits below.</p>
    </div>

    <div class="table-container p-3">
        <table class="table table-hover align-middle mb-0">
            <thead>
                <tr>
                    <th>Pet</th>
                    <th>Purpose</th>
                    <th>Date & Time</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="a" items="${appointments}">
                    <tr>
                        <td>
                            <div class="d-flex align-items-center">
                                <img src="${pageContext.request.contextPath}/images/${a.requestId.petId.imagePath}" class="pet-avatar">
                                <span class="fw-bold">${a.requestId.petId.petName}</span>
                            </div>
                        </td>
                        <td>${a.purpose}</td>
                        <td>
                            <div class="text-dark fw-semibold">
                                <fmt:formatDate value="${a.appointmentDate}" pattern="dd MMM yyyy" />
                            </div>
                            <small class="text-muted">
                                <fmt:formatDate value="${a.appointmentDate}" pattern="hh:mm a" />
                            </small>
                        </td>
                        <td>
                            <span class="badge status-badge 
                                <c:choose>
                                    <c:when test='${a.status == "COMPLETED"}'>bg-success-subtle text-success border border-success-subtle</c:when>
                                    <c:when test='${a.status == "PENDING"}'>bg-warning-subtle text-warning-emphasis border border-warning-subtle</c:when>
                                    <c:when test='${a.status == "CANCELLED"}'>bg-danger-subtle text-danger border border-danger-subtle</c:when>
                                    <c:otherwise>bg-secondary-subtle text-secondary</c:otherwise>
                                </c:choose>">
                                ${a.status}
                            </span>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>