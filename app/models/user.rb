class User < ApplicationRecord
  rolify

  include Discard::Model
  include Deactivatable

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :timeoutable

  validates_presence_of :email
  validates_uniqueness_of :email

  after_create :assign_default_role

  def assign_default_role
    self.add_role(:new_user) if self.roles.blank?
  end

  def name
    "#{self.first_name} #{self.last_name}"
  end
end
