class TransactionController < ApplicationController
    def add_balance
        current_user ? '' : return

        @transaction = Transaction.new(transaction_params)
        @transaction.update({
            transaction_type: "balance",
            user_id: current_user.id,
        })
        @transaction.save
        redirect_to root_path
    end

    def add_expense
        current_user ? '' : return

        @transaction = Transaction.new(transaction_params)
        @transaction.update({
            transaction_type: "expense",
            user_id: current_user.id,
        })
        @transaction.save
        redirect_to root_path
    end

    private

    def transaction_params
        params.require(:transaction).permit(:transaction_name, :amount, :transaction_date, :description)
    end
end
