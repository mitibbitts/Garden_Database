# Email Sort Project Outline
# Matthew Tibbitts
# September 9, 2026

# Project Goal:
# The goal of this project is to create an app that can sort emails into a priority order based on content and sender.
# The app will use a trained ML model to analyze emails and determine the importance of each email, returning each email with a flag indicating its priority level, as well
# as a score indicating the rank of priority within the level.
# The app will provide a UI for users to view and manage (reply, archive, delete, unsubscribe) their emails based on the priority level and score.
# Two options for the UI are a web-based localhost application and a desktop application.

# Task 1: Import of the model from the model training project (From CSC461 and CSC581)
# Task 2: Email Download from user's email account (Gmail, Outlook, etc.), using Authentification and API access to the email provider. (For this project focusing on Gmail)
# Task 3: Email Analysis using imported model to determine priority level and score for each email.
# Task 4: UI for users to tweak the model and view the emails sorted into sections by priority level and score
#             With options to reply, archive, delete, and unsubscribe (from junk mail) for each email. (Possible lock unsub option behind the junk flag)
# Task 5: Testing (How currently IDK)
# Task 6: Get user current date and time and use in the model to determine whether emails are time sensitive, updating based on user time and timestamp of the email recieved.
# Task 7: User set priority levels...
# Task 8: Feedback and improvement based on Task 4 and 6, retraining the model locally based on user feedback and time sensitivity of the emails.

# Project Deliverabels:
# 1. A trained ML model that can analyze emails and determine their priority level and score. (Based on the model from CSC461 and CSC581 as well as User date/time and email timestamp)
# 2. An app that can download emails from a user's email account, analyze using the model, and display the emails sorted into sections by priority level and score
#    With options to reply, archive, delete, and unsubscribe for each mail.
# 3. A UI for users to view and manage their emails based on the priority level and score, with options to tweak the model and provide feedback for improvement.
