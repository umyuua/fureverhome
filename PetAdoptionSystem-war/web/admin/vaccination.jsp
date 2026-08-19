<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Vaccinations | FurEver Home</title>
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
        .icon-box { color: #ff9f43; margin-right: 8px; }
    </style>
</head>
<body>

<jsp:include page="/adminNavbar.jsp" />

<div class="container py-5">
    <div class="mb-4">
        <h2 class="fw-bold"><i class="fa-solid fa-syringe me-2" style="color: #ff9f43;"></i>Vaccination Records</h2>
        <p class="text-muted">Manage immunization history for our furry residents.</p>
    </div>

    <div class="card mb-5">
        <div class="card-header"><i class="fa-solid fa-pen-to-square me-2"></i> ${not empty vacEdit ? 'Edit Record' : 'New Vaccination Record'}</div>
        <div class="card-body p-4">
            <form action="vaccinations" method="POST">
                <input type="hidden" name="vaccinationId" value="${vacEdit.vaccinationId}" />
                
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="fw-bold mb-1">Select Pet</label>
                        <select name="petId" class="form-select border-0 bg-light" required>
                            <c:forEach items="${pets}" var="p">
                                <option value="${p.petId}" ${vacEdit.petId.petId == p.petId ? 'selected' : ''}>${p.petName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="fw-bold mb-1">Vaccine Type</label>
                        <select name="vaccineName" class="form-select border-0 bg-light" required>
                            <c:forEach items="${['RABIES','DISTEMPER','PARVOVIRUS','BORDETELLA','LEPTOSPIROSIS']}" var="v">
                                <option value="${v}" ${vacEdit.vaccineName == v ? 'selected' : ''}>${v}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="fw-bold mb-1">Veterinarian</label>
                        <input type="text" name="veterinarianName" value="${vacEdit.veterinarianName}" class="form-control bg-light border-0" placeholder="Dr. Name" />
                    </div>
                    <div class="col-md-4">
                        <label class="fw-bold mb-1">Vaccination Date</label>
                        <input type="date" name="vaccinationDate" value="${vacEdit.vaccinationDate}" class="form-control bg-light border-0" />
                    </div>
                    <div class="col-md-4">
                        <label class="fw-bold mb-1">Next Due Date</label>
                        <input type="date" name="nextDueDate" value="${vacEdit.nextDueDate}" class="form-control bg-light border-0" />
                    </div>
                    <div class="col-12 mt-3">
                        <button class="btn btn-brand px-4"><i class="fa-solid fa-save me-1"></i> Save Record</button>
                        <a href="vaccinations" class="btn btn-outline-secondary rounded-pill px-4">Clear</a>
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
                        <th>Pet</th>
                        <th>Vaccine</th>
                        <th>Vet</th>
                        <th>Vaccination Date</th>
                        <th>Next Due</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${vaccinations}" var="v">
                        <tr>
                            <td>
                                <c:if test="${lastPetId != v.petId.petId}">
                                    <span class="fw-bold"><i class="fa-solid fa-paw icon-box"></i> ${v.petId.petName}</span>
                                    <c:set var="lastPetId" value="${v.petId.petId}" />
                                </c:if>
                            </td>
                            <td><i class="fa-solid fa-shield-virus icon-box"></i> ${v.vaccineName}</td>
                            <td><i class="fa-solid fa-user-md icon-box"></i> ${v.veterinarianName}</td>
                            <td><i class="fa-solid fa-calendar-alt icon-box"></i> <fmt:formatDate value="${v.vaccinationDate}" pattern="dd MMM yyyy"/></td>
                            <td><i class="fa-solid fa-bell icon-box text-warning"></i> <fmt:formatDate value="${v.nextDueDate}" pattern="dd MMM yyyy"/></td>
                            <td>
                                <a href="vaccinations?action=edit&id=${v.vaccinationId}" class="btn btn-sm btn-outline-warning"><i class="fa-solid fa-edit"></i></a>
                                <a href="vaccinations?action=delete&id=${v.vaccinationId}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Delete record?')"><i class="fa-solid fa-trash"></i></a>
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