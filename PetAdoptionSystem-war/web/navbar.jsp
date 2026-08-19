<!-- navbar.jsp -->
<nav class="navbar navbar-expand-lg navbar-dark shadow-sm py-3 mb-4 sticky-top" style="background-color: #ff9f43;">
    <div class="container">
        <a class="navbar-brand fw-bold text-white" href="${pageContext.request.contextPath}/home">
            <i class="fa-solid fa-paw me-2"></i>FurEver Home
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item"><a class="nav-link px-3 text-white" href="${pageContext.request.contextPath}/home">Browse Pets</a></li>
                <li class="nav-item"><a class="nav-link px-3 text-white" href="${pageContext.request.contextPath}/myRequests">My Requests</a></li>
                <li class="nav-item"><a class="nav-link px-3 text-white" href="${pageContext.request.contextPath}/adopter/myAppointments">Appointments</a></li>
                <li class="nav-item ps-lg-3">
                    <a class="btn btn-sm px-4 rounded-pill text-white" 
                       style="background-color: rgba(255,255,255,0.2); border: 1px solid white;" 
                       onclick="confirmLogout('${pageContext.request.contextPath}/logout')">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>
<script>
    function confirmLogout(logoutUrl) {
        if (confirm("Are you sure you want to log out?")) {
            window.location.href = logoutUrl;
        }
    }
</script>