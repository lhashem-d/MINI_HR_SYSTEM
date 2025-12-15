class DashboardController < ApplicationController
  before_action :require_login

  def index
    @total_employees = Employee.count
    @latest_employees = Employee.order(created_at: :desc).limit(5)

    @total_departments = Department.count
    @departments_overview = Department
                              .left_outer_joins(:employees)
                              .select("departments.*, COUNT(employees.id) AS emp_count")
                              .group("departments.id")

    today = Date.today
    @attendance_today_count = Attendance.where(date: today).count

    @first_checkin = Attendance.where(date: today).order(:check_in).first
    @last_checkout = Attendance.where(date: today).where.not(check_out: nil).order(check_out: :desc).first
  end

end
