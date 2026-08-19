<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Appointments | FurEver Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .card { border: none; border-radius: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .card-header { background: #ff9f43 !important; color: white; border-radius: 20px 20px 0 0 !important; padding: 15px 20px; font-weight: 700; }
        .btn-brand { background: #ff9f43; color: white; border-radius: 50px; font-weight: 600; border: none; }
        .btn-brand:hover { background: #e67e22; color: white; }
        .table thead { background: #f8f9fa; }
        .badge { padding: 8px 12px; border-radius: 50px; font-weight: 600; }
    </style>
</head>
<body>

<jsp:include page="/adminNavbar.jsp" />

<div class="container py-5">
    <div class="mb-4">
        <h2 class="fw-bold"><i class="fa-solid fa-calendar-check me-2" style="color: #ff9f43;"></i>Manage Appointments</h2>
        <p class="text-muted">Coordinate meet-ups for approved adoption request.</p>
    </div>

    <div class="card mb-4">
        <div class="card-header"><i class="fa-solid fa-pen-to-square me-2"></i> ${not empty editAppointment ? 'Edit Appointment' : 'New Appointment'}</div>
        <div class="card-body">
            <form method="POST" action="appointments">
                <input type="hidden" name="appointmentId" value="${editAppointment.appointmentId}" />
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="fw-bold mb-1">Approved Request</label>
                        <select name="requestId" class="form-select" required>
                            <c:forEach items="${approvedRequests}" var="r">
                                <option value="${r.requestId}" ${editAppointment.requestId.requestId == r.requestId ? 'selected' : ''}>
                                    ${r.petId.petName} (${r.petId.breed}) — Adopter: ${r.userId.fullName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="fw-bold mb-1">Date & Time</label>
                        <fmt:formatDate value="${editAppointment.appointmentDate}" pattern="yyyy-MM-dd'T'HH:mm" var="formattedDate"/>
                        <input type="datetime-local" name="appointmentDate" class="form-control" value="${formattedDate}" required />
                    </div>
                    <div class="col-md-4">
                        <label class="fw-bold mb-1">Purpose</label>
                        <input type="text" name="purpose" class="form-control" value="${editAppointment.purpose}" placeholder="e.g. Meet & Greet" />
                    </div>
                    <div class="col-md-4">
                        <label class="fw-bold mb-1">Status</label>
                        <select name="status" class="form-select">
                            <option value="SCHEDULED" ${editAppointment.status eq 'SCHEDULED' ? 'selected' : ''}>SCHEDULED</option>
                            <option value="COMPLETED" ${editAppointment.status eq 'COMPLETED' ? 'selected' : ''}>COMPLETED</option>
                            <option value="CANCELLED" ${editAppointment.status eq 'CANCELLED' ? 'selected' : ''}>CANCELLED</option>
                        </select>
                    </div>
                    <div class="col-12 d-grid d-md-block mt-3">
                        <button class="btn btn-brand px-4">${not empty editAppointment ? 'Update' : 'Schedule Appointment'}</button>
                        <a href="appointments" class="btn btn-outline-secondary rounded-pill px-4">Clear</a>
                    </div>
                </div>
            </form>
        </div>
    </div>

    <div class="card p-3 shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="text-uppercase small text-muted">
                    <tr>
                        <th>ID</th>
                        <th>Pet</th>
                        <th>Adopter</th>
                        <th>Date</th>
                        <th>Purpose</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${appointments}" var="a">
                        <tr>
                            <td>#${a.appointmentId}</td>
                            <td><i class="fa-solid fa-paw text-muted me-1"></i> ${a.requestId.petId.petName}</td>
                            <td><i class="fa-solid fa-user text-muted me-1"></i> ${a.requestId.userId.fullName}</td>
                            <td><i class="fa-solid fa-clock text-muted me-1"></i> <fmt:formatDate value="${a.appointmentDate}" pattern="dd MMM yyyy, HH:mm"/></td>
                            <td>${a.purpose}</td>
                            <td>
                                <span class="badge ${a.status == 'SCHEDULED' ? 'bg-primary-subtle text-primary' : a.status == 'COMPLETED' ? 'bg-success-subtle text-success' : 'bg-danger-subtle text-danger'}">
                                    ${a.status}
                                </span>
                            </td>
                            <td>
                                <a href="appointments?action=edit&id=${a.appointmentId}" class="btn btn-sm btn-outline-warning"><i class="fa-solid fa-edit"></i></a>
                                <a href="appointments?action=delete&id=${a.appointmentId}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Delete this appointment?')"><i class="fa-solid fa-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>