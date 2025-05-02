module Users
  class UserForm < BaseForm

    attribute :first_name, String
    attribute :last_name, String
    attribute :email, String

    validates :first_name, presence: { message: "First Name cannot be empty." }
    validates :last_name, presence: { message: "Last Name cannot be empty." }
    validates :email, presence: { message: "Emaill cannot be empty." }

  end
end