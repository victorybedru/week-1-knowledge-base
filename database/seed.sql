
-- 1. Insert users
INSERT INTO users (full_name, email, password_hash) VALUES
('Alice Johnson', 'alice@example.com', 'hash_alice'),
('Bob Smith', 'bob@example.com', 'hash_bob'),
('Carol Davis', 'carol@example.com', 'hash_carol'),
('David Wilson', 'david@example.com', 'hash_david'),
('Emma Brown', 'emma@example.com', 'hash_emma');

-- 2. Insert categories
INSERT INTO categories (name, description) VALUES
('Getting Started', 'Introduction and setup guides'),
('Technical Support', 'Technical troubleshooting articles'),
('Account Management', 'User account and profile guides'),
('Billing', 'Payment and subscription information'),
('FAQs', 'Frequently asked questions');

-- 3. Insert tags
INSERT INTO tags (name) VALUES
('beginner'),
('setup'),
('troubleshooting'),
('account'),
('password'),
('payment'),
('security'),
('tutorial'),
('advanced'),
('popular');

-- 4. Insert documents
INSERT INTO documents (title, content, user_id, category_id, status) VALUES
('Welcome to the Knowledge Base', 'An introduction to our support platform.', (SELECT id FROM users WHERE email = 'alice@example.com'), (SELECT id FROM categories WHERE name = 'Getting Started'), 'published'),

('How to Create an Account', 'Follow these steps to register a new account.', (SELECT id FROM users WHERE email = 'bob@example.com'), (SELECT id FROM categories WHERE name = 'Account Management'), 'published'),

('How to Reset Your Password', 'Instructions for resetting a forgotten password.', (SELECT id FROM users WHERE email = 'carol@example.com'), (SELECT id FROM categories WHERE name = 'Account Management'), 'published'),

('Installing the Application', 'A guide to installing the application.', (SELECT id FROM users WHERE email = 'david@example.com'), (SELECT id FROM categories WHERE name = 'Getting Started'), 'published'),

('Troubleshooting Login Problems', 'Solutions for common login issues.', (SELECT id FROM users WHERE email = 'emma@example.com'), (SELECT id FROM categories WHERE name = 'Technical Support'), 'published'),

('Understanding Your Dashboard', 'Learn how to navigate the dashboard.', (SELECT id FROM users WHERE email = 'alice@example.com'), (SELECT id FROM categories WHERE name = 'Getting Started'), 'published'),

('Updating Account Details', 'How to update your personal account information.', (SELECT id FROM users WHERE email = 'bob@example.com'), (SELECT id FROM categories WHERE name = 'Account Management'), 'published'),

('Payment Methods Explained', 'An overview of accepted payment methods.', (SELECT id FROM users WHERE email = 'carol@example.com'), (SELECT id FROM categories WHERE name = 'Billing'), 'published'),

('Managing Your Subscription', 'How to manage your subscription settings.', (SELECT id FROM users WHERE email = 'david@example.com'), (SELECT id FROM categories WHERE name = 'Billing'), 'published'),

('Frequently Asked Questions', 'Answers to common user questions.', (SELECT id FROM users WHERE email = 'emma@example.com'), (SELECT id FROM categories WHERE name = 'FAQs'), 'published'),

('Enabling Two-Factor Authentication', 'Improve account security with two-factor authentication.', (SELECT id FROM users WHERE email = 'alice@example.com'), (SELECT id FROM categories WHERE name = 'Account Management'), 'published'),

('Fixing Connection Errors', 'Steps to resolve common connection problems.', (SELECT id FROM users WHERE email = 'bob@example.com'), (SELECT id FROM categories WHERE name = 'Technical Support'), 'published'),

('Application Setup Guide', 'Configure the application for first-time use.', (SELECT id FROM users WHERE email = 'carol@example.com'), (SELECT id FROM categories WHERE name = 'Getting Started'), 'published'),

('Understanding Invoices', 'Learn how to view and understand invoices.', (SELECT id FROM users WHERE email = 'david@example.com'), (SELECT id FROM categories WHERE name = 'Billing'), 'published'),

('Recovering Your Account', 'Steps to recover access to your account.', (SELECT id FROM users WHERE email = 'emma@example.com'), (SELECT id FROM categories WHERE name = 'Account Management'), 'published'),

('Common Browser Issues', 'Troubleshooting problems related to browsers.', (SELECT id FROM users WHERE email = 'alice@example.com'), (SELECT id FROM categories WHERE name = 'Technical Support'), 'draft'),

('Advanced Configuration', 'Advanced settings for experienced users.', (SELECT id FROM users WHERE email = 'bob@example.com'), (SELECT id FROM categories WHERE name = 'Getting Started'), 'draft'),

('Payment Security Tips', 'Tips for keeping payment information secure.', (SELECT id FROM users WHERE email = 'carol@example.com'), (SELECT id FROM categories WHERE name = 'Billing'), 'published'),

('Popular Support Questions', 'A collection of frequently discussed support topics.', (SELECT id FROM users WHERE email = 'david@example.com'), (SELECT id FROM categories WHERE name = 'FAQs'), 'published'),

('Account Security Guide', 'Best practices for protecting your account.', (SELECT id FROM users WHERE email = 'emma@example.com'), (SELECT id FROM categories WHERE name = 'Account Management'), 'published');

-- 5. Connect documents with tags
INSERT INTO document_tags (document_id, tag_id)
SELECT d.id, t.id
FROM (VALUES
    ('Welcome to the Knowledge Base', 'beginner'),
    ('Welcome to the Knowledge Base', 'tutorial'),
    ('How to Create an Account', 'beginner'),
    ('How to Create an Account', 'account'),
    ('How to Reset Your Password', 'password'),
    ('How to Reset Your Password', 'security'),
    ('Installing the Application', 'setup'),
    ('Installing the Application', 'beginner'),
    ('Troubleshooting Login Problems', 'troubleshooting'),
    ('Troubleshooting Login Problems', 'account'),
    ('Understanding Your Dashboard', 'tutorial'),
    ('Updating Account Details', 'account'),
    ('Payment Methods Explained', 'payment'),
    ('Managing Your Subscription', 'payment'),
    ('Frequently Asked Questions', 'popular'),
    ('Enabling Two-Factor Authentication', 'security'),
    ('Fixing Connection Errors', 'troubleshooting'),
    ('Application Setup Guide', 'setup'),
    ('Understanding Invoices', 'payment'),
    ('Recovering Your Account', 'password'),
    ('Common Browser Issues', 'troubleshooting'),
    ('Advanced Configuration', 'advanced'),
    ('Payment Security Tips', 'security'),
    ('Popular Support Questions', 'popular'),
    ('Account Security Guide', 'security')
) AS mapping(document_title, tag_name)
JOIN documents d ON d.title = mapping.document_title
JOIN tags t ON t.name = mapping.tag_name;
