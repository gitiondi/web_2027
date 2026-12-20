from datetime import datetime, timedelta

def get_week_dates(date_string):
    # Parse the input date string
    input_date = datetime.strptime(date_string, "%d.%m.%y")
    
    # Generate the list of dates
    dates = [input_date + timedelta(days=i*7) for i in range(6)]
    
    return dates

# Get user input
date_input = input("Enter a date (DD.MM.YY): ")

# Process the input and print the result
week_dates = get_week_dates(date_input)

for i, date in enumerate(week_dates):
    print(f"{i+1}. {date.strftime('%d.%m.%Y')}")

