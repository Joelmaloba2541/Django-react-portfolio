# 🎨 Professional Portfolio – Complete Guide

## 📋 Overview
This project is a modern professional portfolio built with **Django REST Framework** for the backend and **React + Vite** for the frontend.  
It includes project management, a blog, JWT authentication, and a full admin dashboard.

## 🚀 Features

### ✨ Frontend (React)
- **Modern UI** with Tailwind CSS
- **Smooth animations** with Framer Motion
- **SEO optimized** using React Helmet
- **Responsive design** for all screen sizes
- **Lazy loading** for better performance
- **State management** with Context API
- **Notifications** via React Hot Toast

### 🔧 Backend (Django)
- **REST API** with Django REST Framework
- **Secure JWT authentication**
- **Image upload and optimization**
- **Django admin panel**
- **Automatic pagination**
- **Permission management**
- **PostgreSQL support**

### 📱 Core Features
- **Project portfolio** with images and details
- **Blog** with comments and categories
- **Full authentication system**
- **Customizable user profile**
- **View counter** for projects and blog posts
- **Tags and categories** for organization
- **Automatic SEO meta tags**

## 🛠️ Tech Stack

### Backend
- **Python 3.9+**
- **Django 5.0**
- **Django REST Framework 3.14**
- **SimpleJWT** for authentication
- **PostgreSQL** for the database
- **Pillow** for image processing

### Frontend
- **React 18**
- **Vite** as the bundler
- **Tailwind CSS** for styling
- **Axios** for HTTP requests
- **React Router** for navigation
- **Framer Motion** for animations
- **React Helmet** for SEO

## 📦 Installation

### Requirements
- Python 3.9+
- Node.js 18+
- PostgreSQL
- Git

### 1. Clone the project
```bash
git clone <your-repo>
cd portfolio-project
```

### 2. Backend setup
```bash
cd backend
python -m venv venv
source venv/bin/activate   # Linux/Mac
# venv\Scripts\activate    # Windows

pip install -r requirements.txt
cp .env.example .env   # configure environment variables

python manage.py makemigrations
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

### 3. Frontend setup
```bash
cd ../frontend
npm install
cp .env.example .env   # configure environment variables
npm run dev
```

## 🌐 URLs and Endpoints

### Backend API (http://localhost:8000/api/)
#### Authentication
- `POST /auth/register/` – Register
- `POST /auth/login/` – Login
- `POST /auth/token/refresh/` – Refresh token
- `GET /auth/profile/` – Get profile
- `PUT /auth/profile/` – Update profile

#### Portfolio
- CRUD endpoints for projects (`/portfolio/projects/`)
- Categories and technologies endpoints

#### Blog
- CRUD endpoints for posts (`/blog/posts/`)
- Comments, categories, and tags

### Frontend Routes (http://localhost:5173/)
- `/` – Home
- `/about` – About
- `/projects` – Projects list
- `/projects/:slug` – Project details
- `/blog` – Blog list
- `/blog/:slug` – Blog post
- `/contact` – Contact page

## 🔧 Configuration
Backend `.env` → secret key, database, email, frontend URL  
Frontend `.env` → API URL, media URL, app details  

## 🎨 Customization
- Colors → `tailwind.config.js`
- Logo → replace in `frontend/public/favicon.ico`
- Content → edit `About.jsx`, `Home.jsx`, `Footer.jsx`

## 📊 Administration
- Access Django admin at `http://localhost:8000/admin/`
- Manage users, projects, blog posts, categories, tags, comments
- Uploaded media stored in `backend/media/`

## 🚀 Deployment
- **Backend**: set `DEBUG=False`, collect static files, run with Gunicorn
- **Frontend**: `npm run build` → deploy `dist/`
- Recommended hosting: Railway, Heroku, DigitalOcean, AWS, Vercel, Netlify

## 🔒 Security
- JWT auth with refresh tokens
- CORS protection
- Image sanitization
- HTTPS required in production
- Suggestions: rate limiting, monitoring, DB backups, SSL/TLS

## 🎯 SEO & Performance
- SEO: meta tags, slugs, sitemap
- Performance: lazy loading, image optimization, bundle splitting, caching

## 🤝 Contribution
- Commit style: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`
- Process: fork → feature branch → commit → push → PR

## 📚 Resources
- Docs: Django REST Framework, React, Tailwind CSS, Framer Motion
- Tutorials: advanced React hooks, DRF, responsive Tailwind, performance optimization

## 🐛 Troubleshooting
- Migration issues → use `--fake-initial`
- Dependency issues → reinstall requirements
- Frontend cache/build issues → remove `node_modules` or `dist`

## 📞 Support
- Check this doc, GitHub issues, or create a new issue with details

## 📝 License
MIT License – see LICENSE file

---
**Developed with ❤️ and lots of coffee ☕**
