<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>

<!-- ABOUT US PAGE -->
<div class="about-page">

    <div class="about-hero">
        <h1>About MyStore+</h1>
        <p>Your ultimate online shopping destination in India 🚀</p>
        <img src="<%=request.getContextPath()%>/assets/about-hero.jpg" alt="Shopping" />
    </div>

    <div class="about-section">
        <h2>Our Mission</h2>
        <p>We aim to bring the best products to your doorstep with amazing discounts, fast delivery, and seamless service. Customer satisfaction is our top priority.</p>
    </div>

    <div class="about-section">
        <h2>Our Vision</h2>
        <p>To become India's most loved online shopping platform where everyone finds exactly what they need, anytime, anywhere.</p>
    </div>

    <div class="about-section">
        <h2>Why Choose Us?</h2>
        <ul>
            <li>Wide range of products across categories.</li>
            <li>Fast and secure delivery.</li>
            <li>Exclusive deals and discounts.</li>
            <li>24/7 customer support.</li>
            <li>User-friendly shopping experience.</li>
        </ul>
    </div>

    <div class="about-section about-team">
        <h2>Meet Our Team</h2>
        <div class="team-members">
            <div class="member">
                <img src="<%=request.getContextPath()%>/assets/team1.jpg" alt="Founder">
                <h4>Rohit Sharma</h4>
                <p>Founder & CEO</p>
            </div>
            <div class="member">
                <img src="<%=request.getContextPath()%>/assets/team2.jpg" alt="Marketing">
                <h4>Priya Verma</h4>
                <p>Marketing Head</p>
            </div>
            <div class="member">
                <img src="<%=request.getContextPath()%>/assets/team3.jpg" alt="Tech">
                <h4>Arjun Mehta</h4>
                <p>Technology Lead</p>
            </div>
        </div>
    </div>

</div>

<!-- ABOUT US CSS -->
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f1f5f9;
    margin: 0;
    padding: 0;
}

.about-page {
    width: 90%;
    max-width: 1100px;
    margin: 40px auto;
    padding: 20px;
    background-color: #ffffff;
    border-radius: 16px;
    box-shadow: 0 10px 25px rgba(15, 23, 42, 0.1);
}

.about-hero {
    text-align: center;
    padding: 30px 20px;
}

.about-hero h1 {
    font-size: 36px;
    color: #1e40af;
    margin-bottom: 10px;
}

.about-hero p {
    font-size: 18px;
    color: #475569;
    margin-bottom: 20px;
}

.about-hero img {
    width: 100%;
    max-width: 600px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(15, 23, 42, 0.15);
}

.about-section {
    margin: 40px 0;
}

.about-section h2 {
    font-size: 28px;
    color: #1e40af;
    margin-bottom: 12px;
}

.about-section p {
    font-size: 16px;
    color: #334155;
    line-height: 1.6;
}

.about-section ul {
    list-style-type: disc;
    padding-left: 20px;
    color: #334155;
}

.about-section ul li {
    margin-bottom: 8px;
    font-size: 16px;
}

.about-team .team-members {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    justify-content: center;
}

.about-team .member {
    text-align: center;
    flex: 1 1 200px;
    background: #f8fafc;
    padding: 20px;
    border-radius: 12px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.about-team .member:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 35px rgba(15,23,42,0.2);
}

.about-team .member img {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    object-fit: cover;
    margin-bottom: 12px;
}

.about-team .member h4 {
    margin: 8px 0 4px;
    font-size: 18px;
    color: #1e40af;
}

.about-team .member p {
    font-size: 14px;
    color: #475569;
}
</style>

<%@ include file="include/footer.jsp" %>
