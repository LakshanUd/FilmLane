<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>About Us | FilmLane</title>
    <style>
        body {
            background-color: #121619;
            color: #fff;
        }

        .about-container {
            max-width: 1000px;
            margin: 80px auto;
            background-color: #181a1f;
            padding: 40px 80px;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0,0,0,0.6);
        }

        .about-container h1 {
            color: #f5c518;
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
        }
        
        .about-container h3 {
            margin-bottom: 30px;
            font-weight: bold;
        }

        .about-container p,
        .about-container li {
            font-size: 1.05rem;
		    line-height: 1.8;
		    color: #e0e0e0;
		    margin-bottom: 18px;
		    letter-spacing: 0.3px;
        }

        .about-container ul {
            padding-left: 20px;
        }

        .about-container .team {
            margin-top: 30px;
        }

        .about-container .team p {
            margin-bottom: 5px;
        }

        .about-container .disclaimer {
        	border-left: 3px solid #f5c518;
        	padding-left: 15px;
        	padding-right: 10px;
            font-size: 0.9rem;
            color: #ccc;
            margin-top: 30px;
            font-style: italic;
            background-color: #212429;
            border-top-right-radius: 6px;
            border-bottom-right-radius: 6px;
        }
    </style>
</head>
<body>

<div class="container about-container">
    <h1>About Us</h1>
    <h3>
        Welcome to FilmLane
    </h3>
    <p>
        FilmLane is an academic web application developed to simulate a complete entertainment platform where users can browse, 
        watch, and manage a wide variety of Movies, TV Series, and Web Series. The system was designed and implemented as part
         of the coursework for the Software Engineering and Object-Oriented Programming module at the Sri Lanka Institute of
          Information Technology (SLIIT), by students of the 2nd Year, 1st Semester <strong>SE/OOP/2025/S1/MATARA/WD/09</strong> batch.
    </p>
    <p>
        The platform is structured to accommodate multiple user roles, each with specific access and responsibilities.
         Regular users can register and log in to their accounts, manage personal watchlists, view available subscription plans,
          and securely add or remove bank cards for payment-related functions. Moderators are provided with permissions to add,
           edit, or remove movies and manage user-submitted reviews to ensure content quality. Administrators have the highest
            level of access and are responsible for managing genres, overseeing member accounts, and maintaining the integrity
             of the system.
    </p>
    <p>
        To ensure smooth user experience and system security, validations have been implemented across the platform.
         The registration and login processes validate user inputs for completeness and correctness, preventing incomplete
          or invalid data from entering the system. Role-based access controls have been applied, restricting access to certain
           features and pages based on the user's role. For example, only administrators can access member or genre management pages,
            and moderators alone have access to the content review sections. Unauthorized access attempts are properly handled
             and redirected to appropriate messages or login prompts.
    </p>
    <p>
        FilmLane is built using a combination of front-end and back-end technologies. The user interface was developed using HTML
         and CSS to ensure structure and design consistency, while JavaScript handles client-side interactions and dynamic behaviors.
          The back-end logic is implemented in Java, with proper handling of data operations, role-based access control, and form
           validation. Together, these technologies provide a responsive and functional experience across different devices and
            browsers.
    </p>
    <p>
        As part of this academic project, all content including posters and trailers is sourced from public internet platforms
         such as YouTube and IMDb. We acknowledge that all copyrights and intellectual property belong to the original creators
          and rights holders. This website is solely intended for educational demonstration purposes, and no commercial use is
           intended or permitted.
    </p>
    <p>
        FilmLane represents the practical application of theoretical knowledge in web development, object-oriented programming,
         and software design, reflecting the collaborative effort of students to deliver a structured, secure, and user-friendly
          media platform.
    </p>

    <div class="team">
        <h5 class="text-warning">Project Team</h5>
        <pre>
			IT23756250    - Samararathne L U       - it23756250@my.sliit.lk
			IT23704084    - Ransara A G K S        - it23704084@my.sliit.lk
			IT23646674    - Shehara G J            - it23646674@my.sliit.lk
			IT23693272    - Yasuththara B G P      - it23693272@my.sliit.lk
			IT23700888    - Piyumika P G R         - it23700888@my.sliit.lk
		</pre>
    </div>

    <p class="disclaimer">
        All media content including movie posters and trailers are sourced from the internet. We do not claim ownership of any copyrighted material. All rights belong to their respective creators and owners. This website is created for educational and demonstration purposes only.
    </p>
    
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
