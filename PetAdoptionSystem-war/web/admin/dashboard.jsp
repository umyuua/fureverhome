<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | FurEver Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .hero-section { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); margin-bottom: 30px; }
        .dashboard-card { border: none; border-radius: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); transition: 0.3s; }
        .dashboard-card:hover { transform: translateY(-5px); box-shadow: 0 15px 30px rgba(255, 159, 67, 0.2); }
        .icon-box { font-size: 2rem; color: #ff9f43; margin-bottom: 10px; }
        .stat-badge { font-size: 1.8rem; font-weight: 700; color: #333; }
        .btn-action { background-color: #ff9f43; color: white; border-radius: 50px; padding: 8px 25px; font-weight: 600; border: none; }
        .btn-action:hover { background-color: #e67e22; color: white; }
    </style>
</head>
<body>

<jsp:include page="/adminNavbar.jsp" />

<div class="container py-5">
    <!-- Welcome Header -->
    <div class="hero-section text-center">
        <h2 class="fw-bold">Welcome, Admin</h2>
        <p class="text-muted">You have full control over the FurEver Home management portal.</p>
    </div>

    <div class="row g-4">
        <!-- Manage Pets -->
        <div class="col-md-3">
            <div class="card dashboard-card p-4 text-center h-100">
                <div class="icon-box"><i class="fa-solid fa-dog"></i></div>
                <div class="stat-badge">${totalPets}</div>
                <h5 class="fw-bold my-2">Total Pets</h5>
                <a href="${pageContext.request.contextPath}/admin/pets" class="btn btn-action mt-3">Manage</a>
            </div>
        </div>

        <!-- Adoption Requests -->
        <div class="col-md-3">
            <div class="card dashboard-card p-4 text-center h-100">
                <div class="icon-box"><i class="fa-solid fa-file-signature"></i></div>
                <div class="stat-badge">${pendingRequests}</div>
                <h5 class="fw-bold my-2">Pending Requests</h5>
                <a href="${pageContext.request.contextPath}/admin/adoptionRequests" class="btn btn-action mt-3">Review</a>
            </div>
        </div>

        <!-- Appointments -->
        <div class="col-md-3">
            <div class="card dashboard-card p-4 text-center h-100">
                <div class="icon-box"><i class="fa-solid fa-calendar-check"></i></div>
                <div class="stat-badge">${totalAppointments}</div>
                <h5 class="fw-bold my-2">Appointments</h5>
                <a href="${pageContext.request.contextPath}/admin/appointments" class="btn btn-action mt-3">View</a>
            </div>
        </div>

        <!-- Vaccinations -->
        <div class="col-md-3">
            <div class="card dashboard-card p-4 text-center h-100">
                <div class="icon-box"><i class="fa-solid fa-syringe"></i></div>
                <div class="stat-badge">${totalVaccinations}</div>
                <h5 class="fw-bold my-2">Vaccinations</h5>
                <a href="${pageContext.request.contextPath}/admin/vaccinations" class="btn btn-action mt-3">Update</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
