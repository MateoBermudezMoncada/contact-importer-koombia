# Contact Importer

Contact Importer is a Ruby on Rails 7 application that allows users to register, authenticate, and import contacts from CSV files. The system validates each field, provides clear feedback on failed imports, and presents a clean, responsive user interface with Bootstrap 5.

## Features

- User registration and authentication (email and password)
- Import contacts via CSV file upload
- Flexible mapping and validation of CSV columns (Name, Date of Birth, Phone, Address, Credit Card, Email)
- Displays all successfully imported contacts in a paginated list
- Shows errors and feedback for each failed import
- Responsive, modern interface styled with Bootstrap 5

## Requirements

- Ruby 3.1 or higher
- Rails 7.x
- Node.js and Yarn
- SQLite3 (default for development)

## Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/MateoBermudezMoncada/contact-importer-koombia.git
   cd contact-importer-koombia

2. **Install dependencies**

    bundle install

3. **Set up the database**

    rails db:setup
    # Or, if the database already exists
    rails db:migrate

4. **Start the Rails server**

    rails server

5. **Access the application**

    Open your browser and go to http://localhost:3000


**Usage**
Register: Click "Sign Up" in the navigation bar and fill in your email and password.

Log In: Enter your credentials on the login page.

Import Contacts: After logging in, go to "Import Contacts" and upload your CSV file.

View Contacts: See all your imported contacts on the "My Contacts" page. Failed imports and validation errors will also be displayed.


**CSV File Format**
Your CSV file should have the following columns (order does not matter):

Name

Date of Birth

Phone

Address

Credit Card Number

Email

**Example**: Name,Date of Birth,Phone,Address,Credit Card Number,Email
Jane Doe,1985-01-04,(+57) 320 432 05 09,Street 123,4111111111111111,jane.doe@email.com

**Validation Rules**
Name: Only letters and dashes allowed

Date of Birth: Accepted formats: YYYYMMDD or YYYY-MM-DD

Phone: Formats: (+00) 000 000 00 00 00 or (+00) 000-000-00-00

Address: Cannot be empty

Credit Card Number: Must match network format, will be stored encrypted

Email: Must be unique per user and valid format