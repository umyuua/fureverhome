<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>${pet.petName} | FurEver Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .details-card { background: white; border-radius: 24px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.05); overflow: hidden; }
        .img-container { height: 400px; }
        .img-container img { width: 100%; height: 100%; object-fit: cover; }
        .info-box { background: #fffdf9; border-left: 4px solid #ff9f43; padding: 20px; border-radius: 8px; margin-bottom: 15px; }
        .desc-box { background: #f8f9fa; padding: 20px; border-radius: 12px; font-style: italic; color: #555; margin-bottom: 25px; }
        .btn-adopt { background-color: #ff9f43; color: white; padding: 12px 30px; border-radius: 50px; font-weight: 700; transition: 0.3s; }
        .btn-adopt:hover { background-color: #e67e22; color: white; transform: scale(1.05); }
    </style>
</head>
<body>

<jsp:include page="/navbar.jsp" />

<div class="container my-5">
    <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary mb-4 rounded-pill">
        <i class="fa-solid fa-arrow-left me-2"></i>Back to Browse
    </a>

    <div class="row details-card g-0">
        <div class="col-md-5 img-container">
            <img src="${pageContext.request.contextPath}/images/${pet.imagePath}" alt="${pet.petName}">
        </div>

        <div class="col-md-7 p-5">
            <h1 class="fw-bold mb-1">${pet.petName}</h1>
            <span class="badge" style="background: #fff3e0; color: #ff9f43; font-size: 0.9rem;">${pet.adoptionStatus}</span>
            
            <div class="row mt-4">
                <div class="col-6 mb-3"><strong>Species:</strong><br>${pet.species}</div>
                <div class="col-6 mb-3"><strong>Breed:</strong><br>${pet.breed}</div>
                <div class="col-6 mb-3"><strong>Gender:</strong><br>${pet.gender}</div>
                <div class="col-6 mb-3"><strong>Age:</strong><br>${pet.age} years</div>
                <div class="col-6 mb-3"><strong>Color:</strong><br>${pet.color}</div>
            </div>

            <!-- New Pet Description Section -->
            <h4 class="mt-3 mb-2">About ${pet.petName}</h4>
            <div class="desc-box">
                ${not empty pet.description ? pet.description : "No description available for this pet."}
            </div>

            <h4 class="mt-4 mb-3">Vaccination History</h4>
            <c:forEach var="v" items="${pet.vaccinationsList}">
                <div class="info-box">
                    <strong>${v.vaccineName}</strong><br>
                    <small class="text-muted">
                        <i class="fa-solid fa-calendar-check me-1"></i> 
                        Vaccinated: <fmt:formatDate value="${v.vaccinationDate}" pattern="dd MMM yyyy" /> | 
                        <i class="fa-solid fa-calendar-plus me-1"></i> 
                        Next Due: <fmt:formatDate value="${v.nextDueDate}" pattern="dd MMM yyyy" />
                    </small>
                </div>
            </c:forEach>

            <div class="mt-5">
                <button onclick="confirmAdoption(${pet.petId})" class="btn btn-adopt w-100">
                    <i class="fa-solid fa-heart me-2"></i> I AM INTERESTED TO ADOPT!
                </button>
            </div>
        </div>
    </div>
</div>

<script>
    function confirmAdoption(petId) {
        if (confirm("Are you sure you want to adopt " + "${pet.petName}" + "?")) {
            window.location.href = "${pageContext.request.contextPath}/adopt?petId=" + petId;
        }
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
