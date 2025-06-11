require "csv"

class ContactsController < ApplicationController
  before_action :require_login

  def index
    @contacts = current_user.contacts.order(created_at: :desc)
  end

  def new; end

  def create
    if params[:csv_file].nil?
      redirect_to new_contact_path, alert: "Please upload a CSV file"
      return
    end

    file = params[:csv_file]
    failed = 0
    total = 0

    CSV.foreach(file.path, headers: true) do |row|
      total += 1
      contact = current_user.contacts.new(
        name: row["Name"],
        date_of_birth: parse_date(row["Date of Birth"]),
        phone: row["Phone"],
        address: row["Address"],
        credit_card_number: encrypt_card(row["Credit Card Number"]),
        credit_card_network: detect_network(row["Credit Card Number"]),
        email: row["Email"]
      )
      unless contact.save
        ImportLog.create(error_message: contact.errors.full_messages.join(", "))
        failed += 1
      end
    end

    if failed == total
      flash[:alert] = "All contacts failed to import"
    else
      flash[:notice] = "Contacts imported! (Failed: #{failed})"
    end
    redirect_to contacts_path
  end

  private

  def require_login
    redirect_to login_path unless session[:user_id]
  end

  def current_user
    @current_user ||= User.find(session[:user_id])
  end

  def parse_date(date)
    Date.strptime(date, "%Y%m%d") rescue Date.strptime(date, "%Y-%m-%d") rescue nil
  end

  def encrypt_card(card_number)
    "**** **** **** #{card_number[-4..-1]}"
  end

  def detect_network(card_number)
    case card_number
    when /^4[0-9]{12}(?:[0-9]{3})?$/ then "Visa"
    when /^5[1-5][0-9]{14}$/ then "MasterCard"
    when /^3[47][0-9]{13}$/ then "American Express"
    when /^3(?:0[0-5]|[68][0-9])[0-9]{11}$/ then "Diners Club"
    when /^6(?:011|5[0-9]{2})[0-9]{12}$/ then "Discover"
    when /^(?:2131|1800|35\d{3})\d{11}$/ then "JCB"
    else "Unknown"
    end
  end
end
