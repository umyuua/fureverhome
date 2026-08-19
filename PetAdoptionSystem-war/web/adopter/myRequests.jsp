<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Requests | FurEver Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .accordion-item { border: none; border-radius: 15px !important; margin-bottom: 15px; overflow: hidden; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .accordion-button { font-weight: 700; color: #333; padding: 20px; }
        .accordion-button:not(.collapsed) { background-color: #fffaf5; color: #ff9f43; }
        .badge-status { padding: 6px 12px; border-radius: 50px; font-size: 0.8rem; }
        .img-fluid { border-radius: 15px; height: 180px; width: 100%; object-fit: cover; }
        .btn-cancel { border-radius: 50px; padding: 8px 20px; font-weight: 600; }
    </style>
</head>
<body>

<jsp:include page="/navbar.jsp" />

<div class="container py-5">
    <h2 class="fw-bold mb-4"><i class="fa-solid fa-list-check me-2" style="color: #ff9f43;"></i>My Adoption Requests</h2>

    <c:if test="${empty requests}">
        <div class="text-center py-5">
            <i class="fa-solid fa-paw fa-3x text-muted mb-3"></i>
            <p class="text-muted">You haven't made any requests yet. Find a friend to start!</p>
            <a href="home" class="btn btn-outline-success">Browse Pets</a>
        </div>
    </c:if>

    <div class="accordion" id="requestAccordion">
        <c:forEach var="req" items="${requests}">
            <div class="accordion-item">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#r${req.requestId}">
                        <div class="d-flex w-100 justify-content-between align-items-center me-3">
                            <span>${req.petId.petName}</span>
                            <span class="badge badge-status 
                                <c:choose>
                                    <c:when test='${req.status == "Approved"}'>bg-success</c:when>
                                    <c:when test='${req.status == "Pending"}'>bg-warning text-dark</c:when>
                                    <c:otherwise>bg-secondary</c:otherwise>
                                </c:choose>">
                                ${req.status}
                            </span>
                        </div>
                    </button>
                </h2>
                <div id="r${req.requestId}" class="accordion-collapse collapse" data-bs-parent="#requestAccordion">
                    <div class="accordion-body">
                        <div class="row align-items-center">
                            <div class="col-md-3">
                                <img src="${pageContext.request.contextPath}/images/${req.petId.imagePath}" class="img-fluid">
                            </div>
                            <div class="col-md-9">
                                <div class="row mb-3">
                                    <div class="col-md-4"><b>Breed:</b><br>${req.petId.breed}</div>
                                    <div class="col-md-4"><b>Age:</b><br>${req.petId.age}</div>
                                    <div class="col-md-4"><b>Species:</b><br>${req.petId.species}</div>
                                </div>
                                <div class="bg-light p-3 rounded mb-3">
                                    <b>Request Date:</b> <fmt:formatDate value="${req.requestDate}" pattern="dd MMM yyyy" /><br>
                                    <b>Remarks:</b> ${not empty req.remarks ? req.remarks : "No additional remarks."}
                                </div>
                                <a href="cancelRequest?id=${req.requestId}" class="btn btn-outline-danger btn-cancel" onclick="return confirm('Cancel this request?')">
                                    <i class="fa-solid fa-trash-can me-1"></i> Cancel Request
                                </a>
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