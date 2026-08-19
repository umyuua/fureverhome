<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Find Your Best Friend</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .hero-section { background: white; padding: 40px; border-radius: 20px; border: 1px solid #eee; margin-bottom: 30px; }
        
        /* Modern Pet Card */
        .pet-card { border: none; border-radius: 24px; transition: 0.3s; overflow: hidden; background: white; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .pet-card:hover { transform: translateY(-10px); box-shadow: 0 15px 30px rgba(255, 159, 67, 0.2); }
        .pet-card img { height: 240px; object-fit: cover; }
        
        /* Filter Button Style */
        .filter-btn { border-radius: 50px; padding: 8px 25px; transition: 0.3s; border: 1px solid #ff9f43; color: #ff9f43; font-weight: 600; }
        .filter-btn.active { background-color: #ff9f43; color: white; }
        .filter-btn:hover { background-color: #ff9f43; color: white; }
    </style>
</head>
<body>

<jsp:include page="/navbar.jsp" />

<div class="container">
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show shadow-sm rounded-pill mb-4" role="alert">
            <i class="fa-solid fa-circle-exclamation me-2"></i> ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    <div class="hero-section shadow-sm d-flex justify-content-between align-items-center">
        <div>
            <h2 class="fw-bold text-dark">Welcome back, ${sessionScope.user.fullName}! 👋</h2>
            <p class="text-muted mb-0">Discover your new companion waiting for a home.</p>
        </div>
        <i class="fa-solid fa-heart fa-3x" style="color: #ff9f43; opacity: 0.2;"></i>
    </div>

    <div class="mb-5 d-flex flex-wrap gap-2">
        <a href="home" class="filter-btn text-decoration-none ${empty selectedSpecies ? 'active' : ''}">All Pets</a>
        <c:forEach var="species" items="${speciesList}">
            <a href="home?species=${species}" class="filter-btn text-decoration-none ${selectedSpecies == species ? 'active' : ''}">${species}</a>
        </c:forEach>
    </div>

    <div class="row g-4 mb-5">
        <c:forEach var="pet" items="${pets}">
            <div class="col-lg-4 col-md-6">
                <div class="card pet-card h-100">
                    <img src="${pageContext.request.contextPath}/images/${pet.imagePath}" class="card-img-top">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <h4 class="fw-bold m-0">${pet.petName}</h4>
                            <span class="badge" style="background: #fff3e0; color: #ff9f43;">Available</span>
                        </div>
                        <p class="text-muted mb-3"><i class="fa-solid fa-paw me-2"></i>${pet.breed}</p>
                        <hr>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="text-dark fw-bold"><i class="fa-solid fa-cake-candles me-2"></i>${pet.age} years</span>
                            <a href="pet/details?id=${pet.petId}" class="btn btn-sm text-white rounded-pill px-3" style="background-color: #ff9f43;">View Details</a>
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