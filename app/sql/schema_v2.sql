CREATE TABLE ai_skills (
    skill_id INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL
);

-- 1. AI Services
CREATE TABLE ai_services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255) NOT NULL
);

-- 2. Freelancer Skills
CREATE TABLE freelancer_skills (
    freelancer_id INT NOT NULL,
    skill_id INT NOT NULL,
    proficiency ENUM('beginner', 'intermediate', 'expert')
        DEFAULT 'intermediate',
    PRIMARY KEY (freelancer_id, skill_id),
    FOREIGN KEY (freelancer_id) REFERENCES users(user_id),
    FOREIGN KEY (skill_id) REFERENCES ai_skills(skill_id)
);

-- 3. Project Skills
CREATE TABLE project_skills (
    project_id INT NOT NULL,
    skill_id INT NOT NULL,
    PRIMARY KEY (project_id, skill_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (skill_id) REFERENCES ai_skills(skill_id)
);

-- 4. Freelancer Services
CREATE TABLE freelancer_services (
    freelancer_id INT NOT NULL,
    service_id INT NOT NULL,
    rate DECIMAL(10,2) NOT NULL CHECK (rate > 0),
    PRIMARY KEY (freelancer_id, service_id),
    FOREIGN KEY (freelancer_id) REFERENCES users(user_id),
    FOREIGN KEY (service_id) REFERENCES ai_services(service_id)
);

-- 5. Assignments
CREATE TABLE assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL UNIQUE,
    freelancer_id INT NOT NULL,
    proposal_id INT NOT NULL,
    agreed_amount DECIMAL(10,2) NOT NULL CHECK (agreed_amount > 0),
    start_date DATE NOT NULL,
    end_date DATE,
    status ENUM('in_progress', 'completed', 'cancelled')
        DEFAULT 'in_progress',
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (freelancer_id) REFERENCES users(user_id),
    FOREIGN KEY (proposal_id) REFERENCES proposals(proposal_id)
);

-- 6. Reviews
CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    assignment_id INT NOT NULL,
    reviewer_id INT NOT NULL,
    reviewee_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (assignment_id) REFERENCES assignments(assignment_id),
    FOREIGN KEY (reviewer_id) REFERENCES users(user_id),
    FOREIGN KEY (reviewee_id) REFERENCES users(user_id),
    UNIQUE (assignment_id, reviewer_id, reviewee_id)
);

-- 7. Add Assignment ID to Payments
ALTER TABLE payments
ADD COLUMN assignment_id INT NULL;

ALTER TABLE payments
ADD CONSTRAINT fk_payment_assignment
FOREIGN KEY (assignment_id)
REFERENCES assignments(assignment_id);
