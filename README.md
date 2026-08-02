# 🎓 SCSIT Placement Portal

<div align="center">
A full-stack campus placement management system for SCSIT, Devi Ahilya Vishwavidyalaya, Indore.
</div>

---

## 📌 About the Project
The SCSIT Placement Portal is a web-based placement management system developed as a major academic project for the **School of Computer Science & Information Technology, DAVV Indore**. 

It provides a unified platform for students to manage their placement journey — from profile building and AI-powered resume analysis to mock tests, job search, and placement notices — along with a dedicated admin panel for the placement team to manage all activities.

---

## ✨ Features

### 👨‍🎓 Student Portal
| Module | Description |
| :--- | :--- |
| **🔐 Authentication** | Register, Login, Forgot Password with OTP via Email |
| **👤 Profile** | View and Edit profile with auto-generated avatar |
| **📄 Resume** | Upload and download resume (PDF) |
| **🤖 AI Resume Analysis** | Gemini AI powered resume review — strengths, improvements and ATS score |
| **💼 Job Search** | Live job listings with real-time loading animation |
| **📢 Notice Board** | Placement notices with Google Form apply links |
| **📚 Preparation Hub** | Categorized study resources — DSA, Java, Aptitude, Interview Prep and more |
| **📝 Mock Test** | Subject-wise MCQ tests with instant results and wrong-answer review |
| **📊 Placement Statistics** | Past placed students, recruiter logos, year-wise placement reports |
| **ℹ️ About & FAQs** | SCSIT information, faculty list, and placement FAQs |

### 🛡️ Admin Panel
| Module | Description |
| :--- | :--- |
| **🔐 Secure Login** | Separate admin authentication with restricted access |
| **📊 Dashboard** | Live stats — total students, notices, resume analyses |
| **📢 Manage Notices** | Add, view and delete placement notices |
| **📚 Manage Resources** | Upload preparation resources by category |
| **❓ Manage Mock Tests** | Add subject-wise MCQ questions with correct answers |

---

## 🛠️ Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend** | JSP, HTML5, CSS3 (Custom — no Bootstrap), JavaScript, Font Awesome 6.4.0 |
| **Backend** | Java Servlets, JSP (MVC Architecture) |
| **Database** | MySQL |
| **AI Integration** | Google Gemini API |
| **Job Listings** | RapidAPI JSearch |
| **Email Service** | JavaMail API (Gmail SMTP) |
| **Server** | Apache Tomcat 10 |

---

## 📸 Portal Previews

### 🔑 Authentication & Dashboards
| Login Page | Student Dashboard | Admin Dashboard |
| :---: | :---: | :---: |
| ![Login Page](images/login.png) | ![Dashboard](images/dashboard.png) | ![Admin Dashboard](images/admin-dashboard.png) |

### 📊 Additional Dashboard Views & Features
| Dashboard View 2 | Dashboard View 3 | Dashboard View 4 |
| :---: | :---: | :---: |
| ![Dashboard 2](images/dashboard2.png) | ![Dashboard 3](images/dashboard3.png) | ![Dashboard 4](images/dashboard4.png) |

| Job Search | AI Resume Analysis | Preparation Hub |
| :---: | :---: | :---: |
| ![Job Search](images/jobs.png) | ![Resume Analysis](images/resume-analysis.png) | ![Preparation Hub](images/preparation-hub.png) |

| Mock Test | Notice Board |
| :---: | :---: |
| ![Mock Test](images/mocktest.png) | ![Notice Board](images/notice.png) |

---

## 🏗️ Project Architecture

```text
Student / Admin
      │
      ▼
  JSP Pages  ──►  Servlets (Controllers)
                        │
              ┌─────────┴──────────┐
              ▼                    ▼
           DAO Layer          Service Layer
         (MySQL DB)      (Gemini AI / Job API /
                              Email SMTP)
🔐 Security Highlights
OTP-based password reset via Gmail SMTP

Session-based authentication (separate for student and admin)

SQL injection prevention via PreparedStatement throughout

All API keys and credentials externalized — not hardcoded in source

👨‍💻 Developer
Mohd Zeeshan Khan

MCA — School of Computer Science & Information Technology

Devi Ahilya Vishwavidyalaya (DAVV), Indore

🏫 Institution
School of Computer Science & Information Technology (SCSIT)

Devi Ahilya Vishwavidyalaya, Takshashila Campus

Khandwa Road, Indore (M.P.) — 452001, India

🌐 scs.dauniv.ac.in

© 2026 Mohd Zeeshan Khan · SCSIT, DAVV Indore · All Rights Reserved
