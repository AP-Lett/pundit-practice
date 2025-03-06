module Api
  module V1
    class UsersController < ApplicationController
      before_action :authorize_request, only: [:change_role]

      def create
        user = User.new(
          name: params[:name],
          email: params[:email],
          password: params[:password],
          password_confirmation: params[:password_confirmation],
          role: params[:role]
        )
        if user.save
          render json: { message: 'User created successfully' }, status: :created
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def change_role
        user = User.find_by(email: params[:email])
        authorize user
        user.update!(role: params[:role])
        render json: { message: 'User role has been updated successfully.', user: user }
      end
    end
  end
end
