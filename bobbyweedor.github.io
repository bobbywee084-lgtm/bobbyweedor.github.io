<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- SEO -->
    <title>Bobby Weedor | Professional Portfolio</title>
    <meta name="description" content="Official website of Bobby Weedor. Portfolio, projects, gallery, and contact information.">
    <meta name="keywords" content="Bobby Weedor, Liberia, Portfolio, Professional Website, Projects, Gallery, Contact">
    <meta name="author" content="Bobby Weedor">

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: #f4f6f9;
        }

        header {
            background: #0a66c2;
            color: white;
            padding: 20px;
            text-align: center;
        }

        nav {
            background: #111;
            text-align: center;
            padding: 10px;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin: 0 15px;
        }

        section {
            padding: 40px 20px;
            max-width: 1000px;
            margin: auto;
        }

        h2 {
            color: #0a66c2;
        }

        /* Gallery */
        .gallery {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .gallery img {
            width: 100%;
            border-radius: 8px;
        }

        /* Contact Form */
        form {
            display: flex;
            flex-direction: column;
        }

        input, textarea {
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            padding: 10px;
            background: #0a66c2;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }

        button:hover {
            background: #084c94;
        }

        /* WhatsApp Button */
        .whatsapp {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: #25D366;
            color: white;
            padding: 15px;
            border-radius: 50%;
            text-align: center;
            font-size: 20px;
            text-decoration: none;
        }

        footer {
            background: #111;
            color: white;
            text-align: center;
            padding: 15px;
        }
    </style>
</head>

<body>

<header>
    <h1>Bobby Weedor</h1>
    <p>Professional Portfolio Website</p>
</header>

<nav>
    <a href="#about">About</a>
    <a href="#gallery">Gallery</a>
    <a href="#contact">Contact</a>
</nav>

<section id="about">
    <h2>About Me</h2>
    <p>Welcome to my professional website. I specialize in web development, project management, and creative solutions in Liberia.</p>
</section>

<section id="gallery">
    <h2>Gallery Upload</h2>
    <input type="file" id="imageUpload" multiple accept="image/*">
    <div class="gallery" id="galleryContainer"></div>
</section>

<section id="contact">
    <h2>Contact Me</h2>
    <form action="mailto:your@email.com" method="POST" enctype="text/plain">
        <input type="text" name="name" placeholder="Your Name" required>
        <input type="email" name="email" placeholder="Your Email" required>
        <textarea name="message" rows="5" placeholder="Your Message" required></textarea>
        <button type="submit">Send Message</button>
    </form>
</section>

<!-- WhatsApp Button (Replace number with yours) -->
<a class="whatsapp" href="https://wa.me/231XXXXXXXXX" target="_blank">💬</a>

<footer>
    <p>Copyright © 2026 Bobby Weedor. All Rights Reserved.</p>
</footer>

<script>
    const imageUpload = document.getElementById('imageUpload');
    const galleryContainer = document.getElementById('galleryContainer');

    imageUpload.addEventListener('change', function() {
        galleryContainer.innerHTML = "";
        const files = imageUpload.files;

        for (let i = 0; i < files.length; i++) {
            const reader = new FileReader();
            reader.onload = function(e) {
                const img = document.createElement('img');
                img.src = e.target.result;
                galleryContainer.appendChild(img);
            }
            reader.readAsDataURL(files[i]);
        }
    });
</script>

</body>
</html>
