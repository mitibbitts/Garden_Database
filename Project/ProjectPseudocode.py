# Email Sort Project Pseudocode
# Matthew Tibbitts
# September 9, 2026

# Presuming model can be imported from the training project, and is ready for use:
# Code Section 1: Import model from CSC461/581

# Code Section 2: Email Download
# 2.1: User logs into their email account (for now Gmail) using authentification and API access to email provider.
# 2.2: Have user select a folder to download emails into on local machine (also have default folder for downloads)
# 2.2.1: Check folder exists, if not create it, if no permissions in folder, ask user to select a different folder
# 2.2.2: If the folder is empty, create Order.csv file to store email timestamp, subject line, and sender for each email downloaded. (If the folder is not empty, check if the Order.csv file exists, if not create it)
# 2.2.3: Check the Order.csv file for the most recent timestamp of the previously downloaded emails, and use that timestamp to only download emails newer than that timestamp. If the Order.csv file is empty, set the timestamp to January 1, 1950 at 00:00:00 (well before the internet)
# 2.3: Download emails from user's email account, storing them locally as .txt files, with each email stored in separate file in the selected folder.
# Email file names will be based on the email timestamp and subject line (without special characters) to ensure unique file names.
# E.g. "2026-09-09_12-30-00_Subject Line.txt"
# 2.4: Store the email timestamp and subject line, as well as the sender, in a separate Order.csv file for easy access in sorting and displaying the emails in the UI later.
# 2.4.1: If an email is already downloaded (based on timestamp and subject line), skip downloading that email and move on to the next one. (Prevent duplicate downloads due to time zone changes or daylight savings)
# 2.5: If an email is deleted from the user's email account, update the corresponding row in the Order.csv file to indicate that the email has been deleted.
# 2.6: Send notification once all emails have been downloaded, and display the number of new emails downloaded.

# Code Section 3: Email Analysis
# 3.1: For each email downloaded, use the imported model to analyze the email and determine its priority level and score.
# 3.2: Store the priority level and score for each email in the Order.csv file, along with the timestamp, subject line, and sender.
# 3.3: If the model is unable to determine the priority level and score for an email, flag the email for manual review by the user in the UI.
# 3.4: Once all emails have been analyzed, send a notification to the user indicating that the analysis is complete, display number of emails analyzed, and number of emails flagged for manual review.
# 3.5: Start Section 4, waiting for the user to confirm there are no more UserSettings changes (UserSettings.csv).
# 3.5.1: If the user has set a priority level for certain senders or keywords, update priority levels and scores accordingly, and store updated priority levels and scores in the Order.csv file.

# Code Section 4: UI
# 4.1: Create a UI for users to view and manage their emails based on the priority level and score.
# 4.2: display emails sorted into sections by priority level and score, with options to reply, archive, delete, and unsubscribe for each email.
# 4.3: Allow users to tweak the model by setting priority levels for certain senders or keywords, and provide feedback for improvement. All stored in a separate UserSettings.csv file for easy access in sorting the emails in the UI later.
# 4.4: Allow users to view the emails flagged for manual review, and provide options to set priority levels and scores for those emails (based on the current score order) 
#      and store updated priority levels and scores in the Order.csv file.
# 4.5: (3.5.1 occurs here via multithreading (maybe)) After the the new priority levels and scores have been set, update the Order.csv file with the new priority levels and scores, and re-sort the emails in the UI based on the updated priority levels and scores.
# 4.6: Allow users to view the emails sorted by priority level and score, with options to reply, archive, delete, and unsubscribe for each email.
# 4.7: Store whether the email has been replied to, archived, deleted, or unsubscribed from, and update the Order.csv file accordingly when the user takes any of those actions in the UI.
# 4.8: Retrain the model locally based on user feedback and time sensitivity of the emails, and update the model used for analysis in Section 3 accordingly (save model locally for future use).
# 4.9: Send notification to the user once the model has been retrained and updated, and display the number of emails that were used for retraining the model (Should be all).

# Code Section 5: Testing
# ... Not sure yet
