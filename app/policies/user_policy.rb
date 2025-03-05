class UserPolicy < ApplicationPolicy

  attr_reader :user, :target_user

  def initialize(user, target_user)
    @user = user
    @target_user = target_user #user we want to change
  end

  def change_role?
    user.admin?
  end

  class Scope < ApplicationPolicy::Scope
  end
end
