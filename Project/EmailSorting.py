# Main file for the Project, assembly of the other files and running the program.
# Using EmailAnalysis.py, EmailDownload.py, and UI.py (Model is in this program) to create the complete program.

import Project.EmailAnalysis as EmailAnalysis
import Project.EmailDownload as EmailDownload
import Project.UI as UI

# Note Order.csv format:
# Newest Timestamp, YYYY-MM-DD HH:MM:SS
# Timestamp, Subject Line, Sender, Priority Level, Score, Action

def main():
    # Import model from Model.py (from CSC461/581)
    # model = Model.load_model() # Or something

    # Display UI
        # UI will call 
        # then wait until Download sends a prompt for a target folder to download emails into, and then Download will download the emails and update Order.csv
        # then wait until Analysis is partially complete, and will have user update UserSettings.csv and then unpause EmailAnalysis thread to finish analysis and update Order.csv
    UI.display_ui()

    # Download emails
    folder = EmailDownload.download_emails()

    # Analyze emails
        # Analysis will wait on the thread in EmailAnalysis.py to for user inputs from UI.py (UserSettings.csv) to update priority levels and scores before fully completing
    EmailAnalysis.analyze_emails(folder)

    # Wait for user to end program in UI, then exit program
    UI.wait_for_exit()

    return 0