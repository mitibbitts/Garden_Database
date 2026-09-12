# Download emails from the user's email account
# Necessary imports
import os
import csv
import datetime
import Project.UI as UI

target_folder:str = "C:\\Program Files\\EmailSort\\EmailDownloads"

def download_emails():
    # Prompt user to log into their email account using auth and API access
    # Figure out what Auth and API and then Implement authentication and API access here

    # Prompt user to select a target folder to download emails into on the local machine (defaults to C:\Program Files\EmailSort\EmailDownloads)
    input:str = UI.prompt_for_target_folder("Please select a target folder for downloading emails into your local machine. (Default: C:\\Program Files\\EmailSort\\EmailDownloads)")
    if input:
        target_folder = input

    # Check if the target folder exists, if not create it, if no permissions in the target folder, prompt user to select a different folder
    if not os.path.exists(target_folder):
        try:
            os.mkdir(target_folder)
        except PermissionError:
            UI.prompt_for_target_folder("EmailSort has insufficient permissions to create the target folder. Please select a different folder.")

    # Check if the target folder is empty, if empty create Order.csv file to store email timestamp, subject line, and sender for each email downloaded
    # If Order.csv already exists, check for the most recent timestamp of previously downloaded emails and store it so that only emails newer than that timestamp are downloaded
    if not os.listdir(target_folder):
        with open(os.path.join(target_folder, "Order.csv"), mode='w', newline='') as order_file:
            order_writer = csv.writer(order_file)
            # January 1, 1950 at 00:00:00 in datetime format is datetime.datetime(1950, 1, 1, 0, 0, 0)
            order_writer.writerow(["Newest Timestamp", datetime.datetime(1950, 1, 1, 0, 0, 0)])
            order_writer.writerow(["Timestamp", "Subject Line", "Sender", "Priority Level", "Score", "Action"])

    # Download emails from user's email account, storing as .txt files in target folder
    # Email file names being timestamp_subjectline.txt (check for special chars and remove)


    # Store email timestamp, subject line, and sender in Order.csv file


    # If an email is already downloaded (based on timestamp and subject line), skip downloading that email and move on to the next one


    # Popup notification once all emails (up to timestamp) have been downloaded, and display number of new emails downloaded


    return target_folder