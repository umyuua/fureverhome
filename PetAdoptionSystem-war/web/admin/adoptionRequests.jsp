<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Adoption Requests | FurEver Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .card { border: none; border-radius: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .btn-brand { background: #ff9f43; color: white; font-weight: 600; border-radius: 50px; }
        .btn-brand:hover { background: #e67e22; color: white; }
        .accordion-item { border: none; margin-bottom: 15px; border-radius: 15px !important; overflow: hidden; box-shadow: 0 5px 10px rgba(0,0,0,0.03); }
        .accordion-button:not(.collapsed) { background-color: #fffaf5; color: #ff9f43; box-shadow: inset 0 -1px 0 rgba(255,159,67,0.1); }
        .badge { padding: 8px 12px; border-radius: 50px; font-weight: 600; }
        .icon-box { width: 30px; color: #ff9f43; }
    </style>
</head>
<body>

<jsp:include page="/adminNavbar.jsp" />

<div class="container py-5">
    <div class="mb-4">
        <h2 class="fw-bold"><i class="fa-solid fa-file-signature me-2" style="color: #ff9f43;"></i>Adoption Requests</h2>
        <p class="text-muted">Review and process incoming adoption applications.</p>
    </div>

    <div class="card mb-4 p-3">
        <form method="GET" action="${pageContext.request.contextPath}/admin/adoptionRequests" class="row g-2 align-items-center">
            <div class="col-md-4">
                <select name="status" class="form-select border-0 bg-light">
                    <option value="">All Requests</option>
                    <option value="PENDING" ${selectedStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
                    <option value="APPROVED" ${selectedStatus == 'APPROVED' ? 'selected' : ''}>Approved</option>
                    <option value="REJECTED" ${selectedStatus == 'REJECTED' ? 'selected' : ''}>Rejected</option>
                </select>
            </div>
            <div class="col-md-2">
                <button class="btn btn-brand w-100"><i class="fa-solid fa-filter"></i> Filter</button>
            </div>
            <div class="col-md-2">
                <a href="${pageContext.request.contextPath}/admin/adoptionRequests" class="btn btn-outline-secondary w-100 rounded-pill">Reset</a>
            </div>
        </form>
    </div>

    <div class="accordion" id="requestAccordion">
        <c:forEach items="${requests}" var="req">
            <div class="accordion-item shadow-sm">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#r${req.requestId}">
                        <div class="d-flex justify-content-between w-100 me-3 align-items-center">
                            <div><i class="fa-solid fa-paw me-2"></i> <strong>${req.petId.petName}</strong> <span class="text-muted small">#${req.requestId}</span></div>
                            <div class="text-muted"><i class="fa-solid fa-user me-1"></i> ${req.userId.fullName}</div>
                            <div>
                                <span class="badge ${req.status == 'PENDING' ? 'bg-warning-subtle text-warning' : req.status == 'APPROVED' ? 'bg-success-subtle text-success' : 'bg-danger-subtle text-danger'}">
                                    ${req.status}
                                </span>
                            </div>
                        </div>
                    </button>
                </h2>
                <div id="r${req.requestId}" class="accordion-collapse collapse" data-bs-parent="#requestAccordion">
                    <div class="accordion-body bg-white">
                        <div class="row g-4">
                            <div class="col-md-4"><img src="${pageContext.request.contextPath}/images/${req.petId.imagePath}" class="img-fluid rounded-4" style="height: 200px; width: 100%; object-fit: cover;"></div>
                            <div class="col-md-4">
                                <h6 class="fw-bold text-uppercase text-muted small">Pet Details</h6>
                                <p class="mb-1"><span class="icon-box"><i class="fa-solid fa-dog"></i></span> ${req.petId.breed} (${req.petId.species})</p>
                                <p class="mb-1"><span class="icon-box"><i class="fa-solid fa-cake-candles"></i></span> ${req.petId.age} years old</p>
                                <hr>
                                <p class="mb-1"><b>Request Date:</b> <fmt:formatDate value="${req.requestDate}" pattern="dd MMM yyyy"/></p>
                                <p class="mb-1"><b>Remarks:</b> ${req.remarks}</p>
                            </div>
                            <div class="col-md-4">
                            <h6 class="fw-bold text-uppercase text-muted small">Adopter Details</h6>
                            <p class="mb-1"><i class="fa-solid fa-envelope me-2 text-muted"></i> ${req.userId.email}</p>
                            <p class="mb-1"><i class="fa-solid fa-phone me-2 text-muted"></i> ${req.userId.phone}</p>

                            <div class="d-grid gap-2 mt-3">
                                <a href="?action=approve&id=${req.requestId}" class="btn btn-outline-success btn-sm">
                                    <i class="fa-solid fa-check"></i> Approve
                                </a>
                                <a href="?action=reject&id=${req.requestId}" class="btn btn-outline-danger btn-sm">
                                    <i class="fa-solid fa-xmark"></i> Reject
                                </a>

                                <c:if test="${req.status == 'REJECTED'}">
                                    <a href="?action=delete&id=${req.requestId}" 
                                       class="btn btn-outline-secondary btn-sm"
                                       onclick="return confirm('Are you sure you want to permanently delete this rejected request?')">
                                        <i class="fa-solid fa-trash"></i> Delete Request
                                    </a>
                                </c:if>
                            </div>
                        </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>