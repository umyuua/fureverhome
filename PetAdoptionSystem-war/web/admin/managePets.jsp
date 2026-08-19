<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Pets | FurEver Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .card { border: none; border-radius: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .card-header { background: #ff9f43 !important; color: white; border-radius: 20px 20px 0 0 !important; padding: 15px 20px; font-weight: 700; }
        .btn-brand { background: #ff9f43; color: white; border-radius: 50px; font-weight: 600; border: none; }
        .btn-brand:hover { background: #e67e22; color: white; }
        .pet-image { height: 250px; object-fit: cover; border-radius: 15px 15px 0 0; }
        .pet-card { transition: 0.3s; }
        .pet-card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(255, 159, 67, 0.2); }
        .icon-box { width: 25px; display: inline-block; color: #ff9f43; }
    </style>
</head>
<body>

<jsp:include page="/adminNavbar.jsp" />

<div class="container-fluid py-4">
    <!-- PAGE HEADER -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-0"><i class="fa-solid fa-paw me-2" style="color: #ff9f43;"></i>Manage Pets</h2>
            <small class="text-muted">Add, update and manage pets</small>
        </div>
    </div>

    <div class="row">
        <!-- LEFT SIDE FORM -->
        <div class="col-lg-4">
            <div class="card shadow-sm sticky-top" style="top: 20px;">
                <div class="card-header">
                    <i class="fa-solid fa-pen-to-square me-2"></i>
                    <c:choose>
                        <c:when test="${not empty petEdit}">Edit Pet</c:when>
                        <c:otherwise>Add New Pet</c:otherwise>
                    </c:choose>
                </div>
                <div class="card-body">
                    <form method="POST" action="${pageContext.request.contextPath}/admin/pets" enctype="multipart/form-data">
                        <!-- Hidden field to maintain ID and current Image Path -->
                        <input type="hidden" name="petId" value="${petEdit.petId}">
                        <input type="hidden" name="currentImagePath" value="${petEdit.imagePath}">

                        <div class="mb-3">
                            <label class="form-label fw-bold">Pet Name</label>
                            <input type="text" name="petName" value="${petEdit.petName}" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Species</label>
                            <select name="species" class="form-select">
                                <option value="Dog" ${petEdit.species == 'Dog' ? 'selected' : ''}>Dog</option>
                                <option value="Cat" ${petEdit.species == 'Cat' ? 'selected' : ''}>Cat</option>
                                <option value="Rabbit" ${petEdit.species == 'Rabbit' ? 'selected' : ''}>Rabbit</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Breed</label>
                            <input type="text" name="breed" value="${petEdit.breed}" class="form-control">
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Gender</label>
                                <select name="gender" class="form-select">
                                    <option value="Male" ${petEdit.gender eq 'Male' ? 'selected' : ''}>Male</option>
                                    <option value="Female" ${petEdit.gender eq 'Female' ? 'selected' : ''}>Female</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Age</label>
                                <input type="number" name="age" value="${petEdit.age}" min="0" class="form-control">
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Color</label>
                            <input type="text" name="color" value="${petEdit.color}" class="form-control">
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Adoption Status</label>
                            <select name="adoptionStatus" class="form-select">
                                <option value="AVAILABLE" ${petEdit.adoptionStatus eq 'AVAILABLE' ? 'selected' : ''}>AVAILABLE</option>
                                <option value="PENDING" ${petEdit.adoptionStatus eq 'PENDING' ? 'selected' : ''}>PENDING</option>
                                <option value="ADOPTED" ${petEdit.adoptionStatus eq 'ADOPTED' ? 'selected' : ''}>ADOPTED</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Arrival Date</label>
                            <input type="date" name="arrivalDate" value="<fmt:formatDate value='${petEdit.arrivalDate}' pattern='yyyy-MM-dd'/>" class="form-control">
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Pet Image</label>
                            <input type="file" name="imageFile" accept="image/*" class="form-control" ${empty petEdit ? 'required' : ''}>
                            <c:if test="${not empty petEdit.imagePath}">
                                <small class="text-muted d-block mt-1">Current: ${petEdit.imagePath}</small>
                            </c:if>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Description</label>
                            <textarea name="description" rows="4" class="form-control">${petEdit.description}</textarea>
                        </div>
                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-brand">
                                <c:choose>
                                    <c:when test="${not empty petEdit}">Update Pet</c:when>
                                    <c:otherwise>Add Pet</c:otherwise>
                                </c:choose>
                            </button>
                            <a href="pets" class="btn btn-outline-secondary">Clear Form</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- RIGHT SIDE LIST -->
        <div class="col-lg-8">
            <div class="card shadow-sm mb-4">
                <div class="card-body">
                    <form method="GET" action="pets" class="input-group">
                        <input type="text" name="keyword" class="form-control" placeholder="Search pet by name...">
                        <button class="btn btn-brand"><i class="fa-solid fa-search"></i> Search</button>
                        <a href="pets" class="btn btn-outline-secondary">Reset</a>
                    </form>
                </div>
            </div>

            <div class="row">
                <c:forEach items="${pets}" var="p">
                    <div class="col-md-6 col-xl-4 mb-4">
                        <div class="card shadow-sm pet-card h-100">
                            <img src="${pageContext.request.contextPath}/images/${p.imagePath}" class="card-img-top pet-image">
                            <div class="card-body">
                                <h5 class="card-title fw-bold">${p.petName}</h5>
                                <c:if test="${not empty p.adoptionRequestsList}">
                                    <span class="badge bg-warning text-dark mb-2"><i class="fa-solid fa-file-lines"></i> Has Requests</span>
                                </c:if>
                                <p class="text-muted small mb-2"><i class="fa-solid fa-dog icon-box"></i> ${p.species} • ${p.breed}</p>
                                <div class="small">
                                    <p class="mb-1"><b>Gender:</b> ${p.gender}</p>
                                    <p class="mb-1"><b>Age:</b> ${p.age}</p>
                                    <p class="mb-1"><b>Color:</b> ${p.color}</p>
                                    <p class="mb-1"><b>Arrival:</b> <fmt:formatDate value="${p.arrivalDate}" pattern="dd MMM yyyy"/></p>
                                </div>
                                <div class="mt-2">
                                    <span class="badge ${p.adoptionStatus == 'AVAILABLE' ? 'bg-success' : p.adoptionStatus == 'PENDING' ? 'bg-warning text-dark' : 'bg-secondary'}">
                                        ${p.adoptionStatus}
                                    </span>
                                </div>
                            </div>
                            <div class="card-footer bg-white border-0 pt-0 pb-3">
                                <div class="d-flex justify-content-between">
                                    <a href="pets?action=edit&id=${p.petId}" class="btn btn-outline-warning btn-sm"><i class="fa-solid fa-edit"></i> Edit</a>
                                    <a href="pets?action=delete&id=${p.petId}" class="btn btn-outline-danger btn-sm" onclick="return confirm('Delete this pet?')"><i class="fa-solid fa-trash"></i> Delete</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>