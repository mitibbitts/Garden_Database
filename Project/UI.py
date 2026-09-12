#All the UI
#Necessary imports
import os
import csv
import datetime

# Need to figure out how to do UI
# Want it to be a GUI, with buttons and text boxes and folders.
def display_ui():

    return 0

def prompt_for_target_folder(message: str):
    # Prompt user to select a target folder to download emails into on the local machine
    target_folder:str = input()
    # Return the selected folder path as a string
    return target_folder

def wait_for_exit():
    # Wait for user to end the program in UI, then exit the program
    print("Click the 'Exit' button in the UI to end the program.")

    return 0