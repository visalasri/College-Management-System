-- Sample faculty records for the CSE, ECE, and IT departments.
-- Existing records are kept when the application starts again.

INSERT INTO cse_fac (id, name, branch) VALUES
    (1, 'Ananya Sharma', 'CSE'),
    (2, 'Rahul Mehta', 'CSE'),
    (3, 'Priya Nair', 'CSE')
ON CONFLICT (id) DO NOTHING;

INSERT INTO ece_fac (id, name, branch) VALUES
    (1, 'Arjun Rao', 'ECE'),
    (2, 'Sneha Kapoor', 'ECE'),
    (3, 'Kiran Patel', 'ECE')
ON CONFLICT (id) DO NOTHING;

INSERT INTO it_fac (id, name, branch) VALUES
    (1, 'Neha Verma', 'IT'),
    (2, 'Aditya Singh', 'IT'),
    (3, 'Divya Reddy', 'IT')
ON CONFLICT (id) DO NOTHING;
