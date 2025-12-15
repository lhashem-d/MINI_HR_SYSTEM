class Attendance < ApplicationRecord
  belongs_to :employee

  validates :date, presence: true
  validates :date, uniqueness: { scope: :employee_id, message: "already checked in for this day" }
  validate :check_out_after_check_in
  validates :check_in, presence: true
  validates :check_out, presence: true

 def working_hours
  return nil if check_in.blank? || check_out.blank? || check_out < check_in

  ((check_out - check_in) / 3600).round(2)
end



 
def check_out_after_check_in
  return if check_in.blank? || check_out.blank?
  return unless check_out < check_in

  errors.add(:check_out, "must be after check-in time")
end


end
