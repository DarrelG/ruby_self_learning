class ViewController < ApplicationController
    # Root controller
    def home
        current_user ? '' : redirect_to('/login')
        @transaction = Transaction.new
        @transactions = Transaction.where(user_id: current_user.id)
        param = params[:param]
        month = params[:month]
        if month.present?
            @transactions = @transactions.where("strftime('%m', transaction_date) = ?", month.to_i.to_s.rjust(2, '0')) 
        else
            @transactions = @transactions.where(transaction_date: Date.current.beginning_of_month..Date.current.end_of_month)
        end
        @balance = @transactions.where(transaction_type: "balance").sum(:amount) - @transactions.where(transaction_type: "expense").sum(:amount) if @transactions
        @expensePercentage = @transactions.where(transaction_type: "expense").sum(:amount) / @transactions.where(transaction_type: "balance").sum(:amount) * 100 if @transactions && @transactions.where(transaction_type: "balance").sum(:amount) > 0
        if param == "showBalance"
            @transactions = @transactions.where(transaction_type: "balance", user_id: current_user.id)
        elsif param == "showExpense"
            @transactions = @transactions.where(transaction_type: "expense", user_id: current_user.id)
        end
        render "layouts/homepage"
    end

    # Authentication controller
    def login
        @user = User.new
        render "authentication/login"
    end

    def signup
        @user = User.new
        render "authentication/signup"
    end

    def logout
        session[:user_id] = nil
        redirect_to '/login', notice: "Logged out successfully"
    end
end
