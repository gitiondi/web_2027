import os
import re # Regular expressions
from bs4 import BeautifulSoup

def list_html_files(directory):
    html_files = [f for f in os.listdir(directory) if f.endswith('.html')]
    return sorted(html_files)

def select_file(files):
    for idx, file in enumerate(files):
        print(f"{idx + 1}: {file}")
    choice = int(input("Select a file by entering the corresponding number: "))
    if 1 <= choice <= len(files):
        return files[choice - 1]
    else:
        print("Invalid choice.")
        return None
    
def extract_appointments(div_id: str, html_content: str) -> list[str]:
    """
    Extract appointments from an HTML div containing a table.
    
    Args:
        div_id (str): The ID of the div element containing the table
        html_content (str): The HTML content as a string
    
    Returns:
        list[str]: List of extracted appointments in format "Date Time"
    """
    # Parse the HTML content
    soup = BeautifulSoup(html_content, 'html.parser')
    
    # Find the div and then the table within it
    div = soup.find('div', id=div_id)
    if div is None:
        return []
        
    table = div.find('table')
    if table is None:
        return []
    
    # Only process tbody section
    tbody = table.find('tbody')
    if tbody is None:
        return []
    
    # Extract all rows from tbody
    appointments = []
    for row in tbody.find_all('tr'):
        cells = row.find_all(['td'])  # Changed from ['th', 'td'] to ['td']
        if len(cells) >= 3:  # Check if row has enough columns
            date = cells[0].text.strip()
            time = cells[1].text.strip()
            appointments.append(f"{date} {time}")
    
    return appointments

# def extract_appointments(div_id: str, html_content: str) -> list[str]:
#     """
#     Extract appointments from an HTML div containing a table.
    
#     Args:
#         div_id (str): The ID of the div element containing the table
#         html_content (str): The HTML content as a string
    
#     Returns:
#         list[str]: List of extracted appointments in format "Date Time"
#     """
#     # Parse the HTML content
#     soup = BeautifulSoup(html_content, 'html.parser')
    
#     # Find the div and then the table within it
#     div = soup.find('div', id=div_id)
#     if div is None:
#         return []
        
#     table = div.find('table')
#     if table is None:
#         return []
    
#     # Extract all table rows
#     appointments = []
#     for row in table.find_all('tr'):
#         cells = row.find_all(['th', 'td'])
#         if len(cells) >= 3:  # Check if row has enough columns
#             date = cells[0].text.strip()
#             time = cells[1].text.strip()
#             appointments.append(f"{date} {time}")
    
#     return appointments    

def print_appointments(courseId, appointments):
    print(f"Termine für Kurs {courseId}:")
    for appointment in appointments:
        print(appointment)

if __name__ == "__main__":
    directory = os.path.dirname(os.path.abspath(__file__))
    html_files = list_html_files(directory)
    if html_files:
        selected_file = select_file(html_files)
        if selected_file:
            print(f"You selected: {selected_file}")

            with open(os.path.join(directory, selected_file), 'r', encoding='utf-8') as file:
                content = file.read()

            matches = re.findall(r'<div class="accordion" id="(\w{2,3}-(\d{8}))">', content)
            for match in matches:
                course_code = match[0]
                course_date = match[1]
                course_date = f"{course_date[:2]}.{course_date[2:4]}.{course_date[4:]}"
                print(f"Group 1: {course_code}, Group 2: {course_date}")

                if matches:
                    for idx, match in enumerate(matches):
                        course_code = match[0]
                        course_date = match[1]
                        course_date = f"{course_date[:2]}.{course_date[2:4]}.{course_date[4:]}"
                        print(f"{idx + 1}: Course ID: {course_code}, Date: {course_date}")

                    group_choice = int(input("Select a group by entering the corresponding number: "))
                    if 1 <= group_choice <= len(matches):
                        selected_group = matches[group_choice - 1]
                        # print(f"You selected: Group 1: {selected_group[0]}, Group 2: {selected_group[1][:2]}.{selected_group[1][2:4]}.{selected_group[1][4:]}")
                        selectedCourseId = selected_group[0]
                        print(f"You selected: Course ID: {selectedCourseId}")

                        appointments = extract_appointments(selectedCourseId, content)
                        # for appointment in appointments:
                        #     print(appointment)
                        print_appointments(selectedCourseId, appointments)
                        
                    else:
                        print("Invalid choice.")
                    break
                else:
                    print("No groups found in the selected file.")
                

    else:
        print("No HTML files found in the directory.")